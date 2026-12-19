[CmdletBinding(SupportsShouldProcess, ConfirmImpact = 'High')]
param(
    [ValidateRange(1, 2147483647)][int]$Index,
    [ValidateSet('zh', 'en', 'both')][string]$Language
)

$ErrorActionPreference = 'Stop'
$data = Join-Path (Split-Path -Parent $PSScriptRoot) 'data'
$previewPath = Join-Path $data 'obsidian_news_preview.json'
$releasePath = Join-Path $data 'news_links.json'
if (-not (Test-Path -LiteralPath $previewPath -PathType Leaf)) {
    throw 'Run Start-ObsidianPreview.ps1 -Once to generate the local news list first.'
}
$preview = Get-Content -Raw -Encoding UTF8 -LiteralPath $previewPath | ConvertFrom-Json
$release = Get-Content -Raw -Encoding UTF8 -LiteralPath $releasePath | ConvertFrom-Json
$items = @{}
foreach ($lang in 'zh', 'en') {
    foreach ($entry in $preview.$lang) {
        if (-not $items.ContainsKey($entry.url)) { $items[$entry.url] = @{} }
        $items[$entry.url][$lang] = $entry
    }
}
$urls = @($items.Keys | Sort-Object)
if (-not $urls.Count) { Write-Output 'No news links in local preview.'; return }
for ($i = 0; $i -lt $urls.Count; $i++) {
    $item = $items[$urls[$i]]
    $entry = if ($item.zh) { $item.zh } else { $item.en }
    Write-Host ('{0}. [{1}] {2}' -f ($i + 1), (($item.Keys | Sort-Object) -join ', '), $entry.title)
}
if (-not $Index) {
    $choice = Read-Host 'Select number (blank to cancel)'
    if (-not $choice) { return }
    if (-not [int]::TryParse($choice, [ref]$Index)) { throw 'Enter a valid item number.' }
}
if ($Index -lt 1 -or $Index -gt $urls.Count) { throw 'Item number is out of range.' }
if (-not $Language) {
    $Language = Read-Host 'Target language: zh, en, or both (blank to cancel)'
    if (-not $Language) { return }
}
if ($Language -notin 'zh', 'en', 'both') { throw 'Choose zh, en, or both.' }
$url = $urls[$Index - 1]
$selected = $items[$url]
$targets = if ($Language -eq 'both') { @('zh', 'en') } else { @($Language.ToLowerInvariant()) }
$newTargets = @($targets | Where-Object { $url -notin @($release.$_.url) })
if (-not $newTargets.Count) { Write-Output 'Already in the release list for the selected language(s). No changes made.'; return }
$uri = $null
if (-not [uri]::TryCreate($url, [UriKind]::Absolute, [ref]$uri) -or $uri.Scheme -notin 'http', 'https' -or $uri.UserInfo) {
    throw 'Expected a public HTTP(S) article URL without credentials.'
}
foreach ($lang in $newTargets) {
    if (-not $selected.ContainsKey($lang)) { throw "The local preview does not include the $lang version. Add its ready tag and sync first." }
    $entry = $selected[$lang]
    $date = [datetime]::MinValue
    if (-not $entry.title -or -not $entry.source -or -not [datetime]::TryParseExact($entry.date, 'yyyy-MM-dd', [Globalization.CultureInfo]::InvariantCulture, [Globalization.DateTimeStyles]::None, [ref]$date)) {
        throw 'The selected link is missing a title, source, or valid date.'
    }
    $release.$lang = @($release.$lang) + [ordered]@{ title = $entry.title; url = $url; source = $entry.source; date = $entry.date }
}
if ($PSCmdlet.ShouldProcess("$url [$($newTargets -join ', ')]", 'Prepare local website release')) {
    $temp = "$releasePath.$([guid]::NewGuid()).tmp"
    try {
        [IO.File]::WriteAllText($temp, ((ConvertTo-Json -Depth 5 -InputObject $release) + [Environment]::NewLine), [Text.UTF8Encoding]::new($false))
        [IO.File]::Move($temp, $releasePath, $true)
    } finally { [IO.File]::Delete($temp) }
    Write-Output "Prepared locally: $releasePath. Nothing committed or pushed."
}
