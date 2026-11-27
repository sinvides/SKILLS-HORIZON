<#
.SYNOPSIS
  Проверка и подкачка обновлений SDK Horizon из GitHub-релизов arismoko/horizon.
.DESCRIPTION
  Действия:
    -Status   — показать текущее состояние (по умолчанию).
    -Fetch    — найти свежий релиз sdk-*, скачать sdk.json/surface.json/api-source.tar.xz,
                проверить SHA-256, распаковать, посчитать структурную дельту и записать
                отчёт в updates/, не трогая установленный SDK.
    -Install  — скопировать скачанный SDK поверх установленного ($SDK) и сохранить
                резервную копию метаданных в updates/backup-*.json.
    -Cleanup  — удалить временную папку загрузки.
  Релиз считается новым только если его commit отличается от локального и не старше локального.
  Старые версии не перепроверяются.
.EXAMPLE
  powershell -File sync-sdk.ps1
  powershell -File sync-sdk.ps1 -Fetch
  powershell -File sync-sdk.ps1 -Install
  powershell -File sync-sdk.ps1 -Cleanup
#>
param(
  [switch]$Status,
  [switch]$Fetch,
  [switch]$Install,
  [switch]$Cleanup,
  [switch]$Force
)

$ErrorActionPreference = 'Stop'
$Base = Split-Path -Parent $MyInvocation.MyCommand.Path
$SDK  = 'C:\Users\novvyim\Documents\farmersdelight\.horizon\sdk'
$TempRoot = 'C:\Temp\opencode\sdk-sync'
$Repo = 'arismoko/horizon'
$StatePath = Join-Path $Base 'sdk-state.json'
$enc = [System.Text.UTF8Encoding]::new($false)

function J([string]$p) { Get-Content $p -Raw | ConvertFrom-Json }
function SaveJson([string]$p, $obj) { [System.IO.File]::WriteAllText($p, ($obj | ConvertTo-Json -Depth 8), $enc) }
function Out($obj) { Write-Output ($obj | ConvertTo-Json -Depth 8 -Compress) }

if (-not (Test-Path $StatePath)) {
  $m = J "$SDK\sdk.json"
  $s = J "$SDK\surface.json"
  SaveJson $StatePath ([ordered]@{
    commit = $m.build.commit; game = $m.build.game; surface_hash = $s.hash
    tag = '(local)'; status = 'baseline'; pending = $false; temp = $null
    delta = $null; fetched_at = $null; installed_at = $null
  })
}
$state = J $StatePath

if ($Cleanup) {
  if ($state.temp -and (Test-Path $state.temp)) {
    Remove-Item $state.temp -Recurse -Force -ErrorAction SilentlyContinue
    $state.temp = $null
  }
  $state.pending = $false
  if ($state.status -eq 'fetched') { $state.status = 'analyzed' }
  SaveJson $StatePath $state
  Out ([ordered]@{ action='cleanup'; ok=$true; commit=$state.commit })
  return
}

if ($Install) {
  if (-not $state.pending -or -not $state.temp -or -not (Test-Path $state.temp)) {
    Out ([ordered]@{ action='install'; ok=$false; reason='no pending fetch' }); return
  }
  $src = $state.temp
  $backupDir = Join-Path $Base 'updates'
  New-Item -ItemType Directory -Force -Path $backupDir | Out-Null
  $old = $state.commit.Substring(0,7)
  Copy-Item "$SDK\sdk.json" (Join-Path $backupDir "backup-sdk-$old.json") -Force
  Copy-Item "$SDK\surface.json" (Join-Path $backupDir "backup-surface-$old.json") -Force
  # sdk.json/surface.json/build лежат в корне временной папки, исходники — в crates/
  foreach ($f in @('sdk.json','surface.json')) {
    if (Test-Path "$src\$f") { Copy-Item "$src\$f" "$SDK\$f" -Force }
  }
  if (Test-Path "$src\build") { Copy-Item "$src\build" "$SDK\build" -Force }
  if (Test-Path "$src\crates") {
    Copy-Item "$src\crates\*" "$SDK\api\crates" -Recurse -Force
  }
  $state.commit = (J "$SDK\sdk.json").build.commit
  $state.surface_hash = (J "$SDK\surface.json").hash
  $state.status = 'installed'
  $state.installed_at = (Get-Date).ToString('o')
  SaveJson $StatePath $state
  Out ([ordered]@{ action='install'; ok=$true; commit=$state.commit; surface_hash=$state.surface_hash })
  return
}

if ($Fetch) {
  $local = J "$SDK\sdk.json"
  $headers = @{ 'User-Agent' = 'opencode-sdk-sync' }
  $releases = Invoke-RestMethod -Uri "https://api.github.com/repos/$Repo/releases?per_page=100" -Headers $headers -TimeoutSec 60
  $sdkReleases = @($releases | Where-Object { $_.tag_name -like 'sdk-*' } | Sort-Object published_at -Descending)
  if ($sdkReleases.Count -eq 0) { Out ([ordered]@{ status='error'; reason='no sdk-* releases' }); return }
  $latest = $sdkReleases[0]

  $dest = Join-Path $TempRoot $latest.tag_name
  New-Item -ItemType Directory -Force -Path $dest | Out-Null

  function Get-Asset([string]$name) {
    $a = $latest.assets | Where-Object { $_.name -eq $name } | Select-Object -First 1
    if (-not $a) { throw "asset not found: $name" }
    $path = Join-Path $dest $name
    Invoke-WebRequest -Uri $a.browser_download_url -OutFile $path -UseBasicParsing -TimeoutSec 180
    if ($a.digest -and $a.digest.StartsWith('sha256:')) {
      $want = $a.digest.Substring(7)
      $got = (Get-FileHash $path -Algorithm SHA256).Hash.ToLowerInvariant()
      if ($got -ne $want) { throw "SHA256 mismatch for ${name}: got $got want $want" }
    }
    return $path
  }

  $newSdkPath = Get-Asset 'sdk.json'
  $new = J $newSdkPath
  $newCommit = $new.build.commit
  $stateAvailable = [ordered]@{
    status='checked'; local_commit=$local.build.commit; available_commit=$newCommit
    tag=$latest.tag_name; published=$latest.published_at
  }
  if ($newCommit -eq $local.build.commit -or $newCommit -eq $state.commit) {
    Remove-Item $dest -Recurse -Force -ErrorAction SilentlyContinue
    $stateAvailable.message = 'already up to date'
    Out $stateAvailable; return
  }
  if (-not $Force -and [string]::Compare($new.build.date, $local.build.date, $true) -lt 0) {
    Remove-Item $dest -Recurse -Force -ErrorAction SilentlyContinue
    $stateAvailable.message = 'latest published SDK release is older than installed SDK; skipped'
    Out $stateAvailable; return
  }

  # Новая версия: качаем остальное и считаем дельту
  $newSurfacePath = Get-Asset 'surface.json'
  $srcArchive = Get-Asset 'api-source.tar.xz'
  $extract = Join-Path $dest 'extract'
  New-Item -ItemType Directory -Force -Path $extract | Out-Null
  & tar.exe -xf $srcArchive -C $extract
  if ($LASTEXITCODE -ne 0) { throw 'tar extraction failed' }

  $oldS = J "$SDK\surface.json"
  $newS = J $newSurfacePath
  $sections = @('hooks','traits','handles','functions','macros','types','parts','capabilities','behaviours')
  $deltaLines = @()
  $counts = [ordered]@{}
  foreach ($sec in $sections) {
    $oldMap = @{}; foreach ($e in $oldS.$sec) { $oldMap[$e.id] = $e }
    $newMap = @{}; foreach ($e in $newS.$sec) { $newMap[$e.id] = $e }
    $added = @($newMap.Keys | Where-Object { -not $oldMap.ContainsKey($_) } | Sort-Object)
    $removed = @($oldMap.Keys | Where-Object { -not $newMap.ContainsKey($_) } | Sort-Object)
    $changed = @($newMap.Keys | Where-Object { $oldMap.ContainsKey($_) -and $oldMap[$_].hash -ne $newMap[$_].hash } | Sort-Object)
    $counts[$sec] = [ordered]@{ added=$added.Count; removed=$removed.Count; changed=$changed.Count }
    $deltaLines += "## $sec — добавлено $($added.Count), удалено $($removed.Count), изменено $($changed.Count)"
    foreach ($id in ($added | Select-Object -First 60)) {
      $doc = ''
      if ($newMap[$id].doc) { $doc = (($newMap[$id].doc -replace '\s+',' ').Trim()); if ($doc.Length -gt 220) { $doc = $doc.Substring(0,220) + '…' } }
      $deltaLines += "- **+ $id** $doc"
    }
    foreach ($id in ($removed | Select-Object -First 40)) { $deltaLines += "- **- $id**" }
    foreach ($id in ($changed | Select-Object -First 60)) { $deltaLines += "- **~ $id**" }
    $deltaLines += ''
  }

  #Дельта исходников
  function Map-Files([string]$root) {
    $m = @{}
    if (-not (Test-Path $root)) { return $m }
    foreach ($f in (Get-ChildItem $root -Recurse -File -ErrorAction SilentlyContinue)) {
      $rel = $f.FullName.Substring($root.Length).TrimStart('\','/').Replace('\','/')
      $m[$rel] = (Get-FileHash $f.FullName -Algorithm SHA256).Hash
    }
    return $m
  }
  $oldSrc = Map-Files "$SDK\api\crates"
  $newSrc = Map-Files "$extract\crates"
  $srcAdded = @($newSrc.Keys | Where-Object { -not $oldSrc.ContainsKey($_) } | Sort-Object)
  $srcRemoved = @($oldSrc.Keys | Where-Object { -not $newSrc.ContainsKey($_) } | Sort-Object)
  $srcChanged = @($newSrc.Keys | Where-Object { $oldSrc.ContainsKey($_) -and $oldSrc[$_] -ne $newSrc[$_] } | Sort-Object)
  $counts['source_files'] = [ordered]@{ added=$srcAdded.Count; removed=$srcRemoved.Count; changed=$srcChanged.Count }
  $deltaLines += "## Исходники — добавлено $($srcAdded.Count), удалено $($srcRemoved.Count), изменено $($srcChanged.Count)"
  foreach ($f in ($srcAdded | Select-Object -First 80)) { $deltaLines += "- **+ $f**" }
  foreach ($f in ($srcRemoved | Select-Object -First 40)) { $deltaLines += "- **- $f**" }
  foreach ($f in ($srcChanged | Select-Object -First 80)) { $deltaLines += "- **~ $f**" }
  $deltaLines += ''
  $deltaLines += '## Changelog sdk.json'
  $deltaLines += "Предыдущий хеш поверхности: $($oldS.hash); новый: $($newS.hash)."
  $deltaLines += "Новые id в релизе: $(@($new.surface.changes).Count)."
  foreach ($c in @($new.surface.changes)) { $deltaLines += "- $c" }

  $updatesDir = Join-Path $Base 'updates'
  New-Item -ItemType Directory -Force -Path $updatesDir | Out-Null
  $short = $newCommit.Substring(0,7)
  $deltaPath = Join-Path $updatesDir "delta-$short-$(Get-Date -Format yyyyMMdd).md"
  $header = @("# Дельта SDK: $($local.build.commit) -> $newCommit",'',"Релиз: $($latest.tag_name), опубликован $($latest.published_at)",'')
  [System.IO.File]::WriteAllText($deltaPath, (($header + $deltaLines) -join "`n"), $enc)

  # Временный набор выглядит как SDK: кладём sdk.json/surface.json в корень, crates/ уже распакован
  $state.commit = $newCommit
  $state.surface_hash = $newS.hash
  $state.tag = $latest.tag_name
  $state.status = 'fetched'
  $state.pending = $true
  $state.temp = $dest
  $state.delta = $deltaPath
  $state.fetched_at = (Get-Date).ToString('o')
  SaveJson $StatePath $state

  $stateAvailable.status = 'new'
  $stateAvailable.message = 'download and delta ready; analyze, update knowledge base, then -Install and -Cleanup'
  $stateAvailable.delta = $deltaPath
  $stateAvailable.temp = $dest
  $stateAvailable.counts = $counts
  Out $stateAvailable
  return
}

# По умолчанию -Status
Out ([ordered]@{
  action='status'; commit=$state.commit; surface_hash=$state.surface_hash; tag=$state.tag
  status=$state.status; pending=$state.pending; delta=$state.delta; temp=$state.temp
})
