$ErrorActionPreference = "Stop"

$Root = Resolve-Path -LiteralPath (Join-Path $PSScriptRoot "..")
$ArticleRoot = Join-Path $Root "01_korpis\atik\koleksyon_5000"
$ReportPath = Join-Path $Root "00_dokimantasyon\kontwol_kalite\RAPO_KALITE_KOLEKSYON_5000.md"

$RequiredSections = @(
    "## Metadone",
    "## Rezime",
    "## Mo kle",
    "## Sou-sijè",
    "## Atik"
)

$ForbiddenPatterns = @(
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
    "\bavec\b",
    "\bles\b",
    "\bdes\b",
    "\bune\b",
    "\best\b",
    "\bsont\b",
    "\bCorpus\b",
    "Haiti Libre",
    "Matin\.ht",
    "Ayisyen\.com",
    "Ã",
    "Â",
    "�"
)

$WordRegex = [regex]"\S+"
$Issues = New-Object System.Collections.Generic.List[object]
$Stats = New-Object System.Collections.Generic.List[object]

if (-not (Test-Path -LiteralPath $ArticleRoot)) {
    throw "Katab atik la pa egziste: $ArticleRoot"
}

foreach ($file in Get-ChildItem -LiteralPath $ArticleRoot -Recurse -Filter "atik_*.md") {
    $text = [System.IO.File]::ReadAllText($file.FullName, [System.Text.Encoding]::UTF8)
    $wordCount = $WordRegex.Matches($text).Count
    $missing = @()

    foreach ($section in $RequiredSections) {
        if ($text -notmatch [regex]::Escape($section)) {
            $missing += $section
        }
    }

    if ($wordCount -lt 700) {
        $Issues.Add([pscustomobject]@{
            Fichye = $file.FullName
            Kalite = "twò kout"
            Detay = "$wordCount mo"
        }) | Out-Null
    }

    if ($missing.Count -gt 0) {
        $Issues.Add([pscustomobject]@{
            Fichye = $file.FullName
            Kalite = "seksyon manke"
            Detay = ($missing -join ", ")
        }) | Out-Null
    }

    foreach ($pattern in $ForbiddenPatterns) {
        $match = [regex]::Match($text, $pattern, [System.Text.RegularExpressions.RegexOptions]::IgnoreCase)
        if ($match.Success) {
            $Issues.Add([pscustomobject]@{
                Fichye = $file.FullName
                Kalite = "mo oswa karaktè ki pa dwe la"
                Detay = $match.Value
            }) | Out-Null
            break
        }
    }

    $Stats.Add([pscustomobject]@{
        Fichye = $file.FullName
        Mo = $wordCount
    }) | Out-Null
}

$total = $Stats.Count
$min = ($Stats | Measure-Object -Property Mo -Minimum).Minimum
$max = ($Stats | Measure-Object -Property Mo -Maximum).Maximum
$avg = [math]::Round(($Stats | Measure-Object -Property Mo -Average).Average, 2)
$issueCount = $Issues.Count

$byDomain = Get-ChildItem -LiteralPath $ArticleRoot -Directory | ForEach-Object {
    [pscustomobject]@{
        Domen = $_.Name
        Atik = (Get-ChildItem -LiteralPath $_.FullName -Filter "atik_*.md").Count
    }
} | Sort-Object Domen

$report = New-Object System.Collections.Generic.List[string]
$report.Add("# Rapò Kalite Pou Koleksyon 5,000 Atik") | Out-Null
$report.Add("") | Out-Null
$report.Add("Rapò sa a fèt otomatikman pou tcheke si atik yo respekte règ fondasyon yo: kreyòl ayisyen, estrikti konplè, kantite mo ase, epi pa gen mo angle/franse komen oswa karaktè kase.") | Out-Null
$report.Add("") | Out-Null
$report.Add("## Rezilta Jeneral") | Out-Null
$report.Add("") | Out-Null
$report.Add("- Kantite atik: $total") | Out-Null
$report.Add("- Pi kout: $min mo") | Out-Null
$report.Add("- Pi long: $max mo") | Out-Null
$report.Add("- Mwayèn: $avg mo") | Out-Null
$report.Add("- Kantite pwoblèm jwenn: $issueCount") | Out-Null
$report.Add("") | Out-Null
$report.Add("## Distribisyon Pa Domèn") | Out-Null
$report.Add("") | Out-Null
foreach ($row in $byDomain) {
    $report.Add("- $($row.Domen): $($row.Atik) atik") | Out-Null
}
$report.Add("") | Out-Null
$report.Add("## Pwoblèm Yo") | Out-Null
$report.Add("") | Out-Null

if ($issueCount -eq 0) {
    $report.Add("Pa gen pwoblèm otomatik jwenn nan tès sa yo.") | Out-Null
} else {
    foreach ($issue in ($Issues | Select-Object -First 100)) {
        $relative = $issue.Fichye.Replace($Root.Path + "\", "")
        $report.Add("- $($issue.Kalite): $relative — $($issue.Detay)") | Out-Null
    }
    if ($issueCount -gt 100) {
        $report.Add("- Gen plis pase 100 pwoblèm; rapò a montre premye 100 yo sèlman.") | Out-Null
    }
}

$report.Add("") | Out-Null
$report.Add("## Nòt Enpòtan") | Out-Null
$report.Add("") | Out-Null
$report.Add("Tès otomatik yo itil, men yo pa ka garanti tout fraz yo san fot. Pou rive pi pre 100% kalite, li bon pou yon moun ki pale kreyòl ayisyen natirèlman relire echantiyon apre chak pakèt.") | Out-Null

Set-Content -LiteralPath $ReportPath -Value ($report -join "`n") -Encoding utf8
Write-Output "Rapò kalite a ekri: $ReportPath"
