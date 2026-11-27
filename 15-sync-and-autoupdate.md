# 15 — Automatic knowledge-base update when a new SDK version is released

A "download → review only what's new → save to memory → delete the download" pipeline is implemented.

## Update source

- Repository: **`arismoko/horizon`** (our commit `f1bb66f…` came from here; verified via the GitHub API).
- Releases with the **`sdk-*`** prefix contain 18 assets: `sdk.json`, `surface.json`, `api-source.tar.xz`, `build-data.tar.xz`, `engine-*`, `runtime-*`, `SHA256SUMS(.sig)`.
- All downloaded files are verified against the SHA-256 in `asset.digest`.
- **Important:** this fork is frozen (README: development slows down and stops, the team moves to Sunrise / PR `horizon-rust/horizon#16941`). The last published `sdk-*` release is 2026-11-15 (`sdk-4dc6455…`), while the installed SDK is dated 2026-11-22 (`f1bb66f…`), so the current check correctly reports "a fresh release is older than the installed one — skipping". If the source moves to another repository, change `$Repo` in `sync-sdk.ps1`.

## Mechanism files

| File | Role |
|---|---|
| `sync-sdk.ps1` | `-Status` (default), `-Fetch`, `-Install`, `-Cleanup`, `-Force` (test pass that bypasses the date check) |
| `update-knowledge.ps1` | Regenerates `13-hooks-full.md` and the metrics; the `-SdkRoot` parameter lets you point at a temporary download |
| `sdk-state.json` | Current commit/hash, tag, status (`baseline`/`fetched`/`installed`/`analyzed`), path to the temp folder and the delta |
| `updates/delta-<short>-<date>.md` | Structural delta: new/removed/changed ids across the 9 sections of `surface.json` + changed source files + changelog |
| `stats-baseline.json` / `stats-current.json` | Baseline and current metric snapshots for drift checking |

Temporary files are downloaded only to `C:\Temp\opencode\sdk-sync\<tag>\` and are removed by `-Cleanup`. The installed SDK in `.horizon\sdk` is never deleted manually.

## How it works

1. `-Fetch` queries the GitHub API `releases?per_page=100` and takes the newest `sdk-*` tag.
2. It downloads its `sdk.json`; if the commit matches the local one — output "already up to date"; if the release date is older than the local one — "older … skipped". **Old releases are not re-checked.**
3. If something new is found: download `surface.json` + `api-source.tar.xz`, verify SHA-256, unpack into `<temp>\extract\crates`, compute the delta, and write the report.
4. The agent reads **only the delta and the new files**, updates the knowledge base (this is "save to memory"), and regenerates the hook list.
5. `-Install` copies the new version over the installed SDK, keeping backups of the old `sdk.json`/`surface.json` in `updates/backup-*.json`.
6. `-Cleanup` deletes the temporary download.

## Automatic scheduling

An automation named **`Horizon SDK auto-update (delta only)`** has been created: cron `0 9 * * *`, timezone Asia/Novosibirsk, active, bound to the current session. Every morning it:

- runs `-Fetch`;
- does nothing if `status != "new"` (saving tokens);
- if `status == "new"`, analyzes only what's new, updates the knowledge base, and runs `-Install` and `-Cleanup`.

Manual run:

```powershell
$KB = 'C:\Users\novvyim\Desktop\skills'
powershell -NoProfile -ExecutionPolicy Bypass -File "$KB\sync-sdk.ps1" -Fetch
powershell -NoProfile -ExecutionPolicy Bypass -File "$KB\update-knowledge.ps1" -CheckOnly
```

## Limitations

- The check relies on `sdk-*` releases. If maintainers stop publishing them, the mechanism will honestly report "no new releases" — the source will need to be reconfigured.
- `-Install` overwrites the installed SDK. Only metadata (`sdk.json`, `surface.json`) is saved beforehand; if needed, the full old set can be restored from the previous release's `api-source.tar.xz`.
- Delta analysis is done by the model (per the instructions in the automation), not by a heuristic parser: the script computes the structural diff, while the agent performs the semantic interpretation.
