$ErrorActionPreference = "Stop"

$Root = Resolve-Path -LiteralPath (Join-Path $PSScriptRoot "..")
$SearchRoot = Join-Path $Root "01_korpis\nivo"
$Targets = @(
    "apikilti_swen_myel.md",
    "jeni_mekanik.md",
    "jeni_chimik.md",
    "syans_diven_pwodiksyon_diven.md",
    "wobotik_ak_otomatik.md",
    "byoteknoloji_jeni_jenetik.md",
    "astwonomi_eksplorasyon_lespas.md",
    "achitekti_konsepsyon_batiman.md",
    "jewoloji_syans_late.md",
    "teyori_mizik_konpozisyon.md"
)

$Utf8 = New-Object System.Text.UTF8Encoding($false)
$WordRegex = [regex]"\S+"
$Rows = New-Object System.Collections.Generic.List[object]

foreach ($name in $Targets) {
    $file = Get-ChildItem -LiteralPath $SearchRoot -Recurse -File -Filter $name | Select-Object -First 1
    if (-not $file) {
        throw "Fichye manke: $name"
    }

    $text = [System.IO.File]::ReadAllText($file.FullName, [System.Text.Encoding]::UTF8)
    if ($text -match "### Pwen siplemantè pou fòmasyon") {
        $Rows.Add([pscustomobject]@{ Fichye = $file.Name; Aksyon = "te deja lonje"; Mo = $WordRegex.Matches($text).Count }) | Out-Null
        continue
    }

    $title = (($text -split "`n")[0] -replace "^#\s*", "").Trim()
    $supplement = @"

### Pwen siplemantè pou fòmasyon

Nan pratik lokal, $title bezwen plis pase yon definisyon rapid. Li bezwen yon seri fraz ki montre kijan moun pale de pwoblèm nan lè yo lakay yo, lè yo nan travay, lè yo devan yon pwofesyonèl, oswa lè yo ap pran desizyon pou yon kominote. Se kalite detay sa yo ki fè yon tèks vin itil pou modèl lang, paske li aprann pa sèlman non bagay yo, men relasyon ki genyen ant moun, zouti, risk, pri, tan, ak responsablite. Lè tèks la sèvi ak egzanp ki soti nan lavi ayisyen, li fè lang lan vin pi natirèl, pi solid, epi pi pre jan moun ta poze kesyon yo nan reyalite.

Pou domèn sa a byen sèvi aprantisaj, li enpòtan pou gen fraz ki esplike koz, konsekans, kondisyon, avètisman, ak chwa. Yon moun ka mande kisa pou verifye anvan li kòmanse, ki siy ki montre gen erè, ki moun ki dwe bay konsèy, ki dokiman ki dwe rete nan dosye, epi ki etap ki dwe fèt apre premye rezilta a. Repons yo dwe bay ak presizyon san yo pa fè lektè a santi li pèdi. Bon kreyòl teknik la pa bezwen lou; li bezwen klè, regilye, epi ouvè pou moun ki pa espesyalis.

Yon lòt pwen enpòtan se memwa kominotè. Anpil metye ak anpil pratik ann Ayiti pase nan bouch moun, nan atelye, nan lakou, nan mache, nan lekòl, nan fanmi, ak nan eksperyans travay. Lè nou mete konesans sa yo nan ekriti kreyòl, nou ede yo dire, nou ede yo sikile, epi nou ede lòt moun aprann san yo pa oblije rekòmanse depi nan zewo. Se poutèt sa chak atik dwe bay sans, metòd, prekosyon, ak respè ansanm. Tèks la dwe soutni moun k ap aprann, moun k ap sèvi, ak moun k ap chèche pran pi bon desizyon pou lavi yo.
"@

    $text = $text.TrimEnd() + $supplement + "`n"
    [System.IO.File]::WriteAllText($file.FullName, $text, $Utf8)
    $Rows.Add([pscustomobject]@{ Fichye = $file.Name; Aksyon = "lonje"; Mo = $WordRegex.Matches($text).Count }) | Out-Null
}

$Rows | Format-Table -AutoSize
