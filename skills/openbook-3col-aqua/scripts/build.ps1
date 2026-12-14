# Windows PowerShell 5.1. Uses the same Typst checks and output schema as build.sh.
$ErrorActionPreference = 'Stop'
$assets = (Resolve-Path -LiteralPath "$PSScriptRoot/../assets").Path
if ($args[0] -eq '--init') {
    if ($args.Count -notin 2,3 -or ($args.Count -eq 3 -and $args[2] -ne 'example')) { throw 'Usage: --init NEW_DIR [example]' }
    $target = (New-Item -ItemType Directory -Path $args[1]).FullName
    Copy-Item -LiteralPath "$assets/sheet.typ" -Destination $target
    if ($args.Count -eq 3) {
        Copy-Item -LiteralPath "$assets/example/main.typ", "$assets/example/figures" -Destination $target -Recurse
    } else { Copy-Item -LiteralPath "$assets/starter.typ" -Destination "$target/main.typ" }
    return
}
if (!$args.Count) { throw 'Usage: build.cmd PROJECT [color|mono ...]' }
$themes = @('color','mono')
if ($args.Count -gt 1) { $themes = @($args[1..($args.Count-1)]) }
if (@($themes | Select-Object -Unique).Count -ne $themes.Count) { throw 'Duplicate theme' }
foreach ($theme in $themes) { if ($theme -cnotin 'color','mono') { throw "Unknown theme $theme" } }
if ($env:OPENBOOK_PNG -and $env:OPENBOOK_PNG -notin '0','1') { throw 'OPENBOOK_PNG must be 0 or 1' }
$exe = if ($env:OPENBOOK_TYPST) { (Get-Item -LiteralPath $env:OPENBOOK_TYPST).FullName } else { (Get-Command typst.exe -CommandType Application).Source }
$utf8 = New-Object System.Text.UTF8Encoding($false)
[Console]::OutputEncoding = $utf8
$report = [IO.File]::ReadAllText("$PSScriptRoot/metrics.typ")
if ($PSVersionTable.PSVersion -lt [version]'7.3') { $report = $report.Replace('"','\"') }
$fonts = @(& $exe fonts)
& $exe --version
$common = @()
foreach ($entry in @(@('cjk',$env:OPENBOOK_CJK,'Songti SC'),@('hei',$env:OPENBOOK_HEI,'Heiti SC'),@('latin',$env:OPENBOOK_LATIN,'Times New Roman'))) {
    $font = if ($entry[1]) { $entry[1] } else { $entry[2] }
    if ($font -notin $fonts) { throw "Missing font $font" }
    $common += @('--input',"$($entry[0])=$font")
}
Set-Location -LiteralPath $args[0]
if (!(Test-Path -LiteralPath main.typ) -or !(Test-Path -LiteralPath sheet.typ)) { throw 'Missing main.typ or sheet.typ' }
if ($PWD.Path -eq (Resolve-Path -LiteralPath "$assets/example").Path) { $common += @('--root','..') }
foreach ($path in @('output','output/color','output/mono')) {
    if ((Test-Path -LiteralPath $path) -and ((Get-Item -LiteralPath $path).Attributes -band [IO.FileAttributes]::ReparsePoint)) { throw "Unexpected link $path" }
}
New-Item -ItemType Directory -Force -Path output | Out-Null
$stage = (New-Item -ItemType Directory -Path .openbook-lock).FullName
$published = @()
$committed = $false
try {
    foreach ($theme in $themes) {
        $out = (New-Item -ItemType Directory -Path "$stage/$theme").FullName
        if (Test-Path -LiteralPath "output/$theme") {
            Get-ChildItem -LiteralPath "output/$theme" -Force | Where-Object { $_.Name -notmatch '^(sheet\.pdf|metrics\.json|layout\.json|page-[0-9]+\.png)$' } | Copy-Item -Destination $out -Recurse
        }
        $options = $common + @('--input',"theme=$theme")
        foreach ($mode in 'metrics','layout') {
            $flag = [int]($mode -eq 'layout')
            $result = & $exe eval $report --in main.typ --input "layout-only=$flag" @options
            if ($LASTEXITCODE -ne 0) { throw 'Typst validation failed' }
            [IO.File]::WriteAllText("$out/$mode.json", [string]$result, $utf8)
        }
        & $exe compile --pdf-standard a-2u main.typ "$out/sheet.pdf" @options 2> "$stage/log"
        if ($LASTEXITCODE -ne 0 -or (Get-Content -LiteralPath "$stage/log")) {
            Get-Content -LiteralPath "$stage/log" | Write-Warning
            throw 'Resolve Typst diagnostics before publishing'
        }
        if ($env:OPENBOOK_PNG -ne '0') {
            & $exe compile main.typ "$out/page-{p}.png" --ppi 180 @options
            if ($LASTEXITCODE -ne 0) { throw 'PNG generation failed' }
        }
    }
    if ($themes.Count -eq 2 -and [IO.File]::ReadAllText("$stage/color/layout.json") -cne [IO.File]::ReadAllText("$stage/mono/layout.json")) { throw 'Theme layouts differ' }
    foreach ($theme in $themes) {
        if (Test-Path -LiteralPath "output/$theme") { Move-Item -LiteralPath "output/$theme" -Destination "$stage/old-$theme" }
        Move-Item -LiteralPath "$stage/$theme" -Destination "output/$theme"
        $published += $theme
    }
    $committed = $true
} finally {
    if (!$committed) {
        foreach ($theme in $themes) {
            if ($theme -in $published) { Move-Item -LiteralPath "output/$theme" -Destination "$stage/$theme" }
            if (Test-Path -LiteralPath "$stage/old-$theme") { Move-Item -LiteralPath "$stage/old-$theme" -Destination "output/$theme" }
        }
    }
    Remove-Item -LiteralPath $stage -Recurse -Force
}
foreach ($theme in $themes) { Write-Output "$PWD/output/$theme/sheet.pdf" }
