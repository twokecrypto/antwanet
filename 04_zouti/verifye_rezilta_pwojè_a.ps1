$ErrorActionPreference = "Stop"

$Root = Resolve-Path -LiteralPath (Join-Path $PSScriptRoot "..")
$Targets = @(
    "01_korpis\nivo",
    "03_metadone_jounal\metadone",
    "01_korpis\leksik",
    "03_metadone_jounal\jounal",
    "01_korpis\liv"
)

$Forbidden = @(
    "\bLLM\b",
    "\bmetadata\b",
    "\bsource\b",
    "\bcontent\b",
    "\bsample\b",
    "\bsynthetic\b",
    "\bthe\b",
    "\band\b",
    "\bwith\b",
    "\bfrom\b",
    "\bfor\b",
    "\bof\b",
    "Haiti Libre",
    "Matin\.ht",
    "Ayisyen\.com",
    "Ã",
    "Â",
    "�"
)

$WordRegex = [regex]"\S+"
$Files = New-Object System.Collections.Generic.List[object]
$Issues = New-Object System.Collections.Generic.List[object]

foreach ($target in $Targets) {
    $path = Join-Path $Root $target
    if (Test-Path -LiteralPath $path) {
        Get-ChildItem -LiteralPath $path -Recurse -Filter "*.md" | ForEach-Object {
            if ($_.Name -eq "README.md") { return }
            if ($_.Name -like "END*.md") { return }
            if ($_.Name -eq "TAB_MATYE.md") { return }
            $Files.Add($_) | Out-Null
        }
    }
}

foreach ($file in $Files) {
    $text = [System.IO.File]::ReadAllText($file.FullName, [System.Text.Encoding]::UTF8)
    $words = $WordRegex.Matches($text).Count
    $relative = $file.FullName.Replace($Root.Path + "\", "")

    if ($relative -like "01_korpis\nivo\*") {
        foreach ($section in @("## Metadone", "## Rezime", "## Mo Kle", "## Sou-sijè", "## Atik")) {
            if ($text -notmatch [regex]::Escape($section)) {
                $Issues.Add([pscustomobject]@{ Fichye = $relative; Kalite = "seksyon manke"; Detay = $section }) | Out-Null
            }
        }
    }

    $minWords = 1500
    $maxWords = 2500
    if ($relative -like "01_korpis\domèn\*" -or $relative -like "01_korpis\domèn\*" -or $relative -like "01_korpis\liv\*") {
        $maxWords = 12000
    }
    if (
        $relative -like "01_korpis\nivo\nivo3_anrichisman\model_lang_avansman_manke\*" -or
        $relative -like "01_korpis\nivo\nivo3_anrichisman\matematik_kwantik_entelijans_atifisyel\*" -or
        $relative -like "01_korpis\nivo\nivo3_anrichisman\konesans_nasyonal_ayiti_apwofondi\*" -or
        $relative -like "01_korpis\nivo\nivo3_anrichisman\dokiman_avanse_manke_gran_korpis\*" -or
        $relative -like "01_korpis\nivo\nivo3_anrichisman\aprantisaj_pale_kreyol_akademi\*" -or
        $relative -like "01_korpis\nivo\nivo3_anrichisman\pwoveb_konvèzasyon\dyalog_prensip\*" -or
        $relative -like "01_korpis\nivo\nivo3_anrichisman\pwoveb_konvezasyon\dyalog_prensip\*" -or
        $relative -like "01_korpis\nivo\nivo3_anrichisman\rezo_sosyal_natirel\*"
    ) {
        $minWords = 3000
        $maxWords = 10000
    }

    if ($words -lt $minWords -or $words -gt $maxWords) {
        $Issues.Add([pscustomobject]@{ Fichye = $relative; Kalite = "kantite mo deyò ranje"; Detay = "$words mo" }) | Out-Null
    }

    foreach ($pattern in $Forbidden) {
        $match = [regex]::Match($text, $pattern, [System.Text.RegularExpressions.RegexOptions]::IgnoreCase)
        if ($match.Success) {
            $Issues.Add([pscustomobject]@{ Fichye = $relative; Kalite = "mo oswa karaktè ki pa dwe la"; Detay = $match.Value }) | Out-Null
            break
        }
    }
}

$stats = $Files | ForEach-Object {
    $text = [System.IO.File]::ReadAllText($_.FullName, [System.Text.Encoding]::UTF8)
    [pscustomobject]@{
        Fichye = $_.FullName.Replace($Root.Path + "\", "")
        Mo = $WordRegex.Matches($text).Count
    }
}

$measure = $stats | Measure-Object -Property Mo -Minimum -Maximum -Average

[pscustomobject]@{
    Fichye = $Files.Count
    Pwoblem = $Issues.Count
    PiKout = $measure.Minimum
    PiLong = $measure.Maximum
    Mwayen = [math]::Round($measure.Average, 2)
}

if ($Issues.Count -gt 0) {
    $Issues | Select-Object -First 50 | Format-Table -AutoSize
}
