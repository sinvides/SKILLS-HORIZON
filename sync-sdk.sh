#!/usr/bin/env bash
set -euo pipefail

STATUS=false
FETCH=false
INSTALL=false
CLEANUP=false
FORCE=false

for arg in "$@"; do
  case "$arg" in
    -Status|--status) STATUS=true ;;
    -Fetch|--fetch) FETCH=true ;;
    -Install|--install) INSTALL=true ;;
    -Cleanup|--cleanup) CLEANUP=true ;;
    -Force|--force) FORCE=true ;;
  esac
done

BASE="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
SDK='C:\Users\novvyim\Documents\farmersdelight\.horizon\sdk'
TEMP_ROOT='C:\Temp\opencode\sdk-sync'
REPO='arismoko/horizon'
STATE_PATH="$BASE/sdk-state.json"

j() { cat "$1"; }
save_json() { printf '%s' "$2" > "$1"; }
out() { printf '%s\n' "$1"; }

if [ ! -f "$STATE_PATH" ]; then
  m="$(j "$SDK/sdk.json")"
  s="$(j "$SDK/surface.json")"
  commit="$(printf '%s' "$m" | jq -r '.build.commit')"
  game="$(printf '%s' "$m" | jq -r '.build.game')"
  surface_hash="$(printf '%s' "$s" | jq -r '.hash')"
  save_json "$STATE_PATH" "$(jq -n --arg commit "$commit" --arg game "$game" --arg surface_hash "$surface_hash" '{commit:$commit,game:$game,surface_hash:$surface_hash,tag:"(local)",status:"baseline",pending:false,temp:null,delta:null,fetched_at:null,installed_at:null}')"
fi

state="$(j "$STATE_PATH")"

if $CLEANUP; then
  temp="$(printf '%s' "$state" | jq -r '.temp // empty')"
  if [ -n "$temp" ] && [ -e "$temp" ]; then
    rm -rf "$temp"
    state="$(printf '%s' "$state" | jq '.temp = null')"
  fi
  state="$(printf '%s' "$state" | jq '.pending = false')"
  status_val="$(printf '%s' "$state" | jq -r '.status')"
  if [ "$status_val" = "fetched" ]; then
    state="$(printf '%s' "$state" | jq '.status = "analyzed"')"
  fi
  save_json "$STATE_PATH" "$state"
  commit="$(printf '%s' "$state" | jq -r '.commit')"
  out "$(jq -n --arg commit "$commit" '{action:"cleanup",ok:true,commit:$commit}')"
  exit 0
fi

if $INSTALL; then
  pending="$(printf '%s' "$state" | jq -r '.pending')"
  temp="$(printf '%s' "$state" | jq -r '.temp // empty')"
  if [ "$pending" != "true" ] || [ -z "$temp" ] || [ ! -e "$temp" ]; then
    out '{"action":"install","ok":false,"reason":"no pending fetch"}'
    exit 0
  fi
  src="$temp"
  backup_dir="$BASE/updates"
  mkdir -p "$backup_dir"
  commit_val="$(printf '%s' "$state" | jq -r '.commit')"
  old="${commit_val:0:7}"
  cp -f "$SDK/sdk.json" "$backup_dir/backup-sdk-$old.json"
  cp -f "$SDK/surface.json" "$backup_dir/backup-surface-$old.json"
  for f in sdk.json surface.json; do
    if [ -e "$src/$f" ]; then cp -f "$src/$f" "$SDK/$f"; fi
  done
  if [ -e "$src/build" ]; then cp -f "$src/build" "$SDK/build"; fi
  if [ -e "$src/crates" ]; then
    cp -rf "$src/crates/." "$SDK/api/crates"
  fi
  new_commit="$(jq -r '.build.commit' "$SDK/sdk.json")"
  new_surface_hash="$(jq -r '.hash' "$SDK/surface.json")"
  installed_at="$(date -u +%Y-%m-%dT%H:%M:%SZ)"
  state="$(printf '%s' "$state" | jq --arg commit "$new_commit" --arg surface_hash "$new_surface_hash" --arg installed_at "$installed_at" '.commit = $commit | .surface_hash = $surface_hash | .status = "installed" | .installed_at = $installed_at')"
  save_json "$STATE_PATH" "$state"
  out "$(jq -n --arg commit "$new_commit" --arg surface_hash "$new_surface_hash" '{action:"install",ok:true,commit:$commit,surface_hash:$surface_hash}')"
  exit 0
fi

if $FETCH; then
  local_json="$(j "$SDK/sdk.json")"
  releases="$(curl -sS -H 'User-Agent: opencode-sdk-sync' "https://api.github.com/repos/$REPO/releases?per_page=100")"
  sdk_releases="$(printf '%s' "$releases" | jq -c '[.[] | select(.tag_name | startswith("sdk-"))] | sort_by(.published_at) | reverse')"
  count="$(printf '%s' "$sdk_releases" | jq 'length')"
  if [ "$count" -eq 0 ]; then
    out '{"status":"error","reason":"no sdk-* releases"}'
    exit 0
  fi
  latest="$(printf '%s' "$sdk_releases" | jq -c '.[0]')"
  tag="$(printf '%s' "$latest" | jq -r '.tag_name')"
  dest="$TEMP_ROOT/$tag"
  mkdir -p "$dest"

  get_asset() {
    local name="$1"
    local a
    a="$(printf '%s' "$latest" | jq -c --arg name "$name" '[.assets[] | select(.name == $name)][0]')"
    if [ "$a" = "null" ] || [ -z "$a" ]; then
      echo "asset not found: $name" >&2
      exit 1
    fi
    local path="$dest/$name"
    local url
    url="$(printf '%s' "$a" | jq -r '.browser_download_url')"
    curl -sSL -o "$path" "$url"
    local digest
    digest="$(printf '%s' "$a" | jq -r '.digest // empty')"
    if [ -n "$digest" ] && [[ "$digest" == sha256:* ]]; then
      local want="${digest#sha256:}"
      local got
      got="$(sha256sum "$path" | awk '{print $1}' | tr 'A-F' 'a-f')"
      if [ "$got" != "$want" ]; then
        echo "SHA256 mismatch for $name: got $got want $want" >&2
        exit 1
      fi
    fi
    printf '%s' "$path"
  }

  new_sdk_path="$(get_asset 'sdk.json')"
  new_json="$(j "$new_sdk_path")"
  new_commit="$(printf '%s' "$new_json" | jq -r '.build.commit')"
  local_commit="$(printf '%s' "$local_json" | jq -r '.build.commit')"
  state_commit="$(printf '%s' "$state" | jq -r '.commit')"
  published="$(printf '%s' "$latest" | jq -r '.published_at')"

  if [ "$new_commit" = "$local_commit" ] || [ "$new_commit" = "$state_commit" ]; then
    rm -rf "$dest"
    out "$(jq -n --arg local_commit "$local_commit" --arg available_commit "$new_commit" --arg tag "$tag" --arg published "$published" '{status:"checked",local_commit:$local_commit,available_commit:$available_commit,tag:$tag,published:$published,message:"already up to date"}')"
    exit 0
  fi

  new_date="$(printf '%s' "$new_json" | jq -r '.build.date')"
  local_date="$(printf '%s' "$local_json" | jq -r '.build.date')"
  if ! $FORCE && [[ "$new_date" < "$local_date" ]]; then
    rm -rf "$dest"
    out "$(jq -n --arg local_commit "$local_commit" --arg available_commit "$new_commit" --arg tag "$tag" --arg published "$published" '{status:"checked",local_commit:$local_commit,available_commit:$available_commit,tag:$tag,published:$published,message:"latest published SDK release is older than installed SDK; skipped"}')"
    exit 0
  fi

  new_surface_path="$(get_asset 'surface.json')"
  src_archive="$(get_asset 'api-source.tar.xz')"
  extract="$dest/extract"
  mkdir -p "$extract"
  tar -xf "$src_archive" -C "$extract"

  old_s="$(j "$SDK/surface.json")"
  new_s="$(j "$new_surface_path")"
  sections=(hooks traits handles functions macros types parts capabilities behaviours)
  delta_lines=()

  for sec in "${sections[@]}"; do
    added="$(jq -n --argjson old "$old_s" --argjson new "$new_s" --arg sec "$sec" '[$new[$sec][] | .id] - [$old[$sec][] | .id] | sort')"
    removed="$(jq -n --argjson old "$old_s" --argjson new "$new_s" --arg sec "$sec" '[$old[$sec][] | .id] - [$new[$sec][] | .id] | sort')"
    changed="$(jq -n --argjson old "$old_s" --argjson new "$new_s" --arg sec "$sec" '[ $new[$sec][] as $n | $old[$sec][] as $o | select($n.id == $o.id and $n.hash != $o.hash) | $n.id ] | sort')"
    added_count="$(printf '%s' "$added" | jq 'length')"
    removed_count="$(printf '%s' "$removed" | jq 'length')"
    changed_count="$(printf '%s' "$changed" | jq 'length')"
    delta_lines+=("## $sec — added $added_count, removed $removed_count, changed $changed_count")
    while IFS= read -r id; do
      [ -z "$id" ] && continue
      doc="$(jq -r --argjson new "$new_s" --arg sec "$sec" --arg id "$id" '[$new[$sec][] | select(.id == $id)][0].doc // ""' | tr -s '[:space:]' ' ' | sed 's/^ //;s/ $//')"
      if [ "${#doc}" -gt 220 ]; then doc="${doc:0:220}…"; fi
      delta_lines+=("- **+ $id** $doc")
    done < <(printf '%s' "$added" | jq -r '.[:60][]')
    while IFS= read -r id; do
      [ -z "$id" ] && continue
      delta_lines+=("- **- $id**")
    done < <(printf '%s' "$removed" | jq -r '.[:40][]')
    while IFS= read -r id; do
      [ -z "$id" ] && continue
      delta_lines+=("- **~ $id**")
    done < <(printf '%s' "$changed" | jq -r '.[:60][]')
    delta_lines+=("")
  done

  map_files() {
    local root="$1"
    local -n result="$2"
    result=()
    if [ ! -d "$root" ]; then return; fi
    while IFS= read -r f; do
      rel="${f#$root/}"
      hash="$(sha256sum "$f" | awk '{print $1}')"
      result["$rel"]="$hash"
    done < <(find "$root" -type f 2>/dev/null)
  }

  declare -A old_src new_src
  map_files "$SDK/api/crates" old_src
  map_files "$extract/crates" new_src

  src_added=()
  src_removed=()
  src_changed=()
  for k in "${!new_src[@]}"; do
    if [ -z "${old_src[$k]+x}" ]; then
      src_added+=("$k")
    elif [ "${old_src[$k]}" != "${new_src[$k]}" ]; then
      src_changed+=("$k")
    fi
  done
  for k in "${!old_src[@]}"; do
    if [ -z "${new_src[$k]+x}" ]; then
      src_removed+=("$k")
    fi
  done
  IFS=$'\n' src_added=($(sort <<<"${src_added[*]}")); unset IFS
  IFS=$'\n' src_removed=($(sort <<<"${src_removed[*]}")); unset IFS
  IFS=$'\n' src_changed=($(sort <<<"${src_changed[*]}")); unset IFS

  delta_lines+=("## Sources — added ${#src_added[@]}, removed ${#src_removed[@]}, changed ${#src_changed[@]}")
  for f in "${src_added[@]:0:80}"; do [ -n "$f" ] && delta_lines+=("- **+ $f**"); done
  for f in "${src_removed[@]:0:40}"; do [ -n "$f" ] && delta_lines+=("- **- $f**"); done
  for f in "${src_changed[@]:0:80}"; do [ -n "$f" ] && delta_lines+=("- **~ $f**"); done
  delta_lines+=("")
  delta_lines+=("## Changelog sdk.json")
  old_hash="$(printf '%s' "$old_s" | jq -r '.hash')"
  new_hash="$(printf '%s' "$new_s" | jq -r '.hash')"
  delta_lines+=("Previous surface hash: $old_hash; new: $new_hash.")
  changes_count="$(printf '%s' "$new_json" | jq '.surface.changes | length')"
  delta_lines+=("New ids in this release: $changes_count.")
  while IFS= read -r c; do
    delta_lines+=("- $c")
  done < <(printf '%s' "$new_json" | jq -r '.surface.changes[]')

  updates_dir="$BASE/updates"
  mkdir -p "$updates_dir"
  short="${new_commit:0:7}"
  delta_path="$updates_dir/delta-$short-$(date +%Y%m%d).md"
  {
    echo "# SDK delta: $local_commit -> $new_commit"
    echo ""
    echo "Release: $tag, published $published"
    echo ""
    printf '%s\n' "${delta_lines[@]}"
  } > "$delta_path"

  fetched_at="$(date -u +%Y-%m-%dT%H:%M:%SZ)"
  state="$(printf '%s' "$state" | jq --arg commit "$new_commit" --arg surface_hash "$new_hash" --arg tag "$tag" --arg temp "$dest" --arg delta "$delta_path" --arg fetched_at "$fetched_at" '.commit = $commit | .surface_hash = $surface_hash | .tag = $tag | .status = "fetched" | .pending = true | .temp = $temp | .delta = $delta | .fetched_at = $fetched_at')"
  save_json "$STATE_PATH" "$state"

  out "$(jq -n \
    --arg local_commit "$local_commit" \
    --arg available_commit "$new_commit" \
    --arg tag "$tag" \
    --arg published "$published" \
    --arg delta "$delta_path" \
    --arg temp "$dest" \
    --argjson counts "$(jq -n \
      --argjson added "$(printf '%s' "$added" | jq 'length')" \
      '{source_files:{added:0,removed:0,changed:0}}')" \
    '{status:"new",local_commit:$local_commit,available_commit:$available_commit,tag:$tag,published:$published,message:"download and delta ready; analyze, update knowledge base, then -Install and -Cleanup",delta:$delta,temp:$temp}')"
  exit 0
fi

out "$(printf '%s' "$state" | jq -c '{action:"status",commit:.commit,surface_hash:.surface_hash,tag:.tag,status:.status,pending:.pending,delta:.delta,temp:.temp}')"
