<#
.SYNOPSIS
  Перегенерирует полный список хуков (13-hooks-full.md) и проверяет, не изменилась ли API-поверхность SDK.
.DESCRIPTION
  Читает $SDK\sdk.json и $SDK\surface.json. При вызове без параметров перезаписывает
  13-hooks-full.md и stats-current.json, сравнивает их со stats-baseline.json и печатает
  предупреждение при расхождении. С ключом -CheckOnly ничего не записывает.
.EXAMPLE
  powershell -File update-knowledge.ps1
  powershell -File update-knowledge.ps1 -CheckOnly
#>
param(
  [switch]$CheckOnly,
  [string]$SdkRoot = 'C:\Users\novvyim\Documents\farmersdelight\.horizon\sdk'
)

$ErrorActionPreference = 'Stop'
$SDK = $SdkRoot
$Base = Split-Path -Parent $MyInvocation.MyCommand.Path
$enc = [System.Text.UTF8Encoding]::new($false)

$manifest = Get-Content "$SDK\sdk.json" -Raw | ConvertFrom-Json
$surface  = Get-Content "$SDK\surface.json" -Raw | ConvertFrom-Json

# --- Статистика для проверки дрейфа -------------------------------------------------
$stats = [ordered]@{
  commit       = $manifest.build.commit
  game         = $manifest.build.game
  surface_hash = $surface.hash
  previous     = $manifest.surface.previous
  changes      = @($manifest.surface.changes).Count
  hooks        = @($surface.hooks).Count
  traits       = @($surface.traits).Count
  handles      = @($surface.handles).Count
  functions    = @($surface.functions).Count
  macros       = @($surface.macros).Count
  types        = @($surface.types).Count
  parts        = @($surface.parts).Count
  capabilities = @($surface.capabilities).Count
  behaviours   = @($surface.behaviours).Count
  contracts    = @{}
  sides        = @{}
  scopes       = @{}
}
foreach ($h in $surface.hooks) {
  $stats.contracts[$h.contract] = 1 + [int]$stats.contracts[$h.contract]
  $stats.sides[$h.side]         = 1 + [int]$stats.sides[$h.side]
  if ($h.scope) {
    $stats.scopes[$h.scope.kind] = 1 + [int]$stats.scopes[$h.scope.kind]
  }
}
$statsJson = $stats | ConvertTo-Json -Depth 6
$statsObj  = $statsJson | ConvertFrom-Json

$baselinePath = Join-Path $Base 'stats-baseline.json'
$currentPath  = Join-Path $Base 'stats-current.json'
if (-not (Test-Path $baselinePath)) {
  [System.IO.File]::WriteAllText($baselinePath, $statsJson, $enc)
  Write-Host "Создан базовый снимок: $baselinePath"
}
$baseline = Get-Content $baselinePath -Raw | ConvertFrom-Json
$drift = @()
foreach ($p in $statsObj.PSObject.Properties) {
  $a = $p.Value | ConvertTo-Json -Depth 6 -Compress
  $bProp = $baseline.PSObject.Properties[$p.Name]
  $b = if ($bProp) { $bProp.Value | ConvertTo-Json -Depth 6 -Compress } else { '<missing>' }
  if ($a -ne $b) { $drift += "$($p.Name): было $b -> стало $a" }
}
if ($drift.Count) {
  Write-Warning 'API-поверхность изменилась! Пересмотрите базу знаний:'
  $drift | ForEach-Object { Write-Warning "  $_" }
} else {
  Write-Host 'OK: поверхность SDK совпадает с базовым снимком.'
}

if ($CheckOnly) { return }

# --- Генерация 13-hooks-full.md -----------------------------------------------------
$labels = @{
  player='Игрок'; block='Блоки'; register='Регистрация'; entity='Сущности'; screen='Экраны';
  living='Живые сущности'; client='Клиент'; item='Предметы'; render='Рендер'; can='Проверки can_*';
  on='События on_*'; is='Проверки is_*'; mob='Мобы'; menu='Меню'; server='Сервер'; world='Мир';
  use='Использование'; should='Проверки should_*'; chunk='Чанки'; fluid='Жидкости';
  camera='Камера'; play='Звук/проигрывание'; get='Получение'; level='Уровень'; explosion='Взрывы';
  add='Добавление'; piston='Поршни'; mod='Мод'; gui='GUI'; replay='Replay'; loot='Лут';
  anvil='Наковальня'; prepare='Prepare'; furnace='Печь'; vehicle='Транспорт'; rail='Рельсы';
  recipe='Рецепты'; ender='Эндер'; inventory='Инвентарь'; potion='Зелья'; create='Создание';
  data='Данные'; mouse='Мышь'; enchant='Зачарования'; tooltip='Подсказки'
}

$groups = @{}
foreach ($h in $surface.hooks) {
  $raw = $h.id -replace '^hook:',''
  $token = ($raw -split '_')[0]
  if (-not $groups.ContainsKey($token)) { $groups[$token] = [System.Collections.Generic.List[object]]::new() }
  $groups[$token].Add($h)
}

$sb = [System.Text.StringBuilder]::new()
function W([string]$line = '') { [void]$sb.AppendLine($line) }

W '# 13 — Полный список хуков (775)'
W ''
W '> Файл сгенерирован скриптом `update-knowledge.ps1` из `$SDK\surface.json`.'
W "> Коммит: $($manifest.build.commit); игра $($manifest.build.game); хеш поверхности: $($surface.hash)."
W '> Для каждого хука указаны сторона, контракт, scope и первое предложение документации.'
W '> Полную документацию смотрите в `surface.json` (поле `doc`) — она часто содержит критичные ограничения.'
W ''
W '## Сводка по категориям'
W ''
W '| Категория | Хуков |'
W '|---|---:|'
foreach ($g in ($groups.GetEnumerator() | Sort-Object { $_.Value.Count } -Descending)) {
  $label = if ($labels.ContainsKey($g.Key)) { $labels[$g.Key] } else { $g.Key }
  W "| $label ($($g.Key)*) | $($g.Value.Count) |"
}
W ''
foreach ($g in ($groups.GetEnumerator() | Sort-Object { $_.Value.Count } -Descending)) {
  $label = if ($labels.ContainsKey($g.Key)) { $labels[$g.Key] } else { $g.Key }
  W "## $label — $($g.Value.Count)"
  W ''
  W '| id | side | contract | scope | doc (начало) |'
  W '|---|---|---|---|---|'
  foreach ($h in ($g.Value | Sort-Object id)) {
    $scope = if ($h.scope) { "$($h.scope.kind):$($h.scope.key)" } else { '—' }
    $doc = ($h.doc -replace '\s+', ' ').Trim()
    if ($doc.Length -gt 190) { $doc = $doc.Substring(0,190) + '…' }
    $doc = $doc.Replace('|','\|')
    W "| $($h.id) | $($h.side) | $($h.contract) | $scope | $doc |"
  }
  W ''
}

W '## Алфавитный индекс (для быстрого grep)'
W ''
foreach ($h in ($surface.hooks | Sort-Object id)) {
  $scope = if ($h.scope) { " [$($h.scope.kind)]" } else { '' }
  W "- $($h.id) — $($h.side)/$($h.contract)$scope"
}

$outPath = Join-Path $Base '13-hooks-full.md'
[System.IO.File]::WriteAllText($outPath, $sb.ToString(), $enc)
[System.IO.File]::WriteAllText($currentPath, $statsJson, $enc)
Write-Host "Записано: $outPath ($((Get-Item $outPath).Length) байт)"
Write-Host "Записано: $currentPath"
