$ErrorActionPreference = "Stop"

$Root = Resolve-Path -LiteralPath (Join-Path $PSScriptRoot "..")
$Parent = Join-Path $Root "01_korpis\nivo\nivo3_anrichisman"
$OldBase = Join-Path $Parent "pwoveb_konvèzasyon"
$NewBase = Join-Path $Parent "pwoveb_konvèzasyon"
$Utf8 = New-Object System.Text.UTF8Encoding($false)

if ((Test-Path -LiteralPath $OldBase) -and -not (Test-Path -LiteralPath $NewBase)) {
    try {
        Rename-Item -LiteralPath $OldBase -NewName "pwoveb_konvèzasyon"
    } catch {
        New-Item -ItemType Directory -Force -Path $NewBase | Out-Null
        Get-ChildItem -LiteralPath $OldBase -Force | ForEach-Object {
            Move-Item -LiteralPath $_.FullName -Destination $NewBase
        }
        if (@(Get-ChildItem -LiteralPath $OldBase -Force).Count -eq 0) {
            Remove-Item -LiteralPath $OldBase
        }
    }
}

if (-not (Test-Path -LiteralPath $NewBase)) {
    throw "Mwen pa jwenn branch pwovèb ak konvèzasyon an."
}

$DirsToRename = @(
    @{ Old = "konvezasyon"; New = "konvèzasyon" },
    @{ Old = "konvèzasyon_faz2"; New = "konvèzasyon_faz2" }
)

foreach ($item in $DirsToRename) {
    $oldPath = Join-Path $NewBase $item.Old
    $newPath = Join-Path $NewBase $item.New
    if ((Test-Path -LiteralPath $oldPath) -and -not (Test-Path -LiteralPath $newPath)) {
        Rename-Item -LiteralPath $oldPath -NewName $item.New
    }
}

$OldIndex = Join-Path $NewBase "ENDÈKS_PWOVEB_KONVÈZASYON.md"
$NewIndex = Join-Path $NewBase "ENDÈKS_PWOVEB_KONVÈZASYON.md"
if ((Test-Path -LiteralPath $OldIndex) -and -not (Test-Path -LiteralPath $NewIndex)) {
    Rename-Item -LiteralPath $OldIndex -NewName "ENDÈKS_PWOVEB_KONVÈZASYON.md"
}

Get-ChildItem -LiteralPath $NewBase -Recurse -File -Filter "*.md" | Sort-Object FullName -Descending | ForEach-Object {
    $newName = $_.Name.
        Replace("KONVEZASYON", "KONVEZASYON").
        Replace("konvezasyon", "konvèzasyon").
        Replace("Konvezasyon", "Konvèzasyon")
    if ($newName -ne $_.Name) {
        $parentPath = if ($_.PSIsContainer) { $_.Parent.FullName } else { $_.DirectoryName }
        if ([string]::IsNullOrWhiteSpace($parentPath)) { return }
        $target = Join-Path $parentPath $newName
        if (-not (Test-Path -LiteralPath $target)) {
            Rename-Item -LiteralPath $_.FullName -NewName $newName
        }
    }
}

$FilesToUpdate = @()
$FilesToUpdate += Get-ChildItem -LiteralPath $NewBase -Recurse -File -Filter "*.md"
$FilesToUpdate += Get-Item -LiteralPath (Join-Path $Root "00_dokimantasyon\plan_ak_pyebwa\PYEBWA.md")
$FilesToUpdate += Get-ChildItem -LiteralPath (Join-Path $Root "scripts") -File -Filter "*.ps1" | Where-Object {
    $_.Name -like "*konvezasyon*" -or $_.Name -like "*pwoveb*" -or $_.Name -like "*konvezasyon*"
}

foreach ($file in $FilesToUpdate) {
    $text = [System.IO.File]::ReadAllText($file.FullName, [System.Text.Encoding]::UTF8)
    $newText = $text.
        Replace("pwoveb_konvèzasyon", "pwoveb_konvèzasyon").
        Replace("pwoveb_konvèzasyon", "pwoveb_konvèzasyon").
        Replace("konvèzasyon_faz2", "konvèzasyon_faz2").
        Replace("konvèzasyon/", "konvèzasyon/").
        Replace("konvèzasyon_faz2", "konvèzasyon_faz2").
        Replace("konvèzasyon/", "konvèzasyon/").
        Replace("ENDÈKS_PWOVEB_KONVÈZASYON", "ENDÈKS_PWOVEB_KONVÈZASYON").
        Replace("ENDÈKS_PWOVEB_KONVÈZASYON", "ENDÈKS_PWOVEB_KONVÈZASYON").
        Replace("Konvèzasyon", "Konvèzasyon").
        Replace("konvèzasyon", "konvèzasyon").
        Replace("Konvezasyon", "Konvezasyon").
        Replace("konvezasyon", "konvezasyon")
    if ($newText -ne $text) {
        [System.IO.File]::WriteAllText($file.FullName, $newText, $Utf8)
    }
}

$AllMarkdown = Get-ChildItem -LiteralPath (Join-Path $Root "ht") -Recurse -File -Filter "*.md"
foreach ($file in $AllMarkdown) {
    $text = [System.IO.File]::ReadAllText($file.FullName, [System.Text.Encoding]::UTF8)
    $newText = $text.
        Replace("Konvèzasyon", "Konvèzasyon").
        Replace("konvèzasyon", "konvèzasyon").
        Replace("Konvezasyon", "Konvèzasyon").
        Replace("konvezasyon", "konvèzasyon").
        Replace("KONVEZASYON", "KONVÈZASYON")
    if ($newText -ne $text) {
        [System.IO.File]::WriteAllText($file.FullName, $newText, $Utf8)
    }
}

$AllScriptFiles = Get-ChildItem -LiteralPath (Join-Path $Root "scripts") -File -Filter "*.ps1"
foreach ($file in $AllScriptFiles) {
    $text = [System.IO.File]::ReadAllText($file.FullName, [System.Text.Encoding]::UTF8)
    $newText = $text.
        Replace("konvèzasyon", "konvèzasyon").
        Replace("Konvèzasyon", "Konvèzasyon").
        Replace("konvezasyon", "konvezasyon").
        Replace("Konvezasyon", "Konvezasyon").
        Replace("KONVEZASYON", "KONVEZASYON")
    if ($newText -ne $text) {
        [System.IO.File]::WriteAllText($file.FullName, $newText, $Utf8)
    }
}

Get-ChildItem -LiteralPath (Join-Path $Root "ht") -Recurse -Force | Sort-Object FullName -Descending | ForEach-Object {
    $newName = $_.Name.
        Replace("Konvèzasyon", "Konvèzasyon").
        Replace("konvèzasyon", "konvèzasyon").
        Replace("Konvezasyon", "Konvèzasyon").
        Replace("konvezasyon", "konvèzasyon").
        Replace("KONVEZASYON", "KONVÈZASYON")
    if ($newName -ne $_.Name) {
        $target = Join-Path $_.DirectoryName $newName
        if (-not (Test-Path -LiteralPath $target)) {
            Rename-Item -LiteralPath $_.FullName -NewName $newName
        }
    }
}

[pscustomobject]@{
    Branch = $NewBase
    Pwoveb = @(Get-ChildItem -LiteralPath (Join-Path $NewBase "pwoveb") -File -Filter "*.md" -ErrorAction SilentlyContinue).Count
    KonvezasyonFaz1 = @(Get-ChildItem -LiteralPath (Join-Path $NewBase "konvèzasyon") -File -Filter "*.md" -ErrorAction SilentlyContinue).Count
    KonvezasyonFaz2 = @(Get-ChildItem -LiteralPath (Join-Path $NewBase "konvèzasyon_faz2") -File -Filter "*.md" -ErrorAction SilentlyContinue).Count
}
