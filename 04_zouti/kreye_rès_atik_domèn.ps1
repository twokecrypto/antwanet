$ErrorActionPreference = "Stop"

$Root = Resolve-Path -LiteralPath (Join-Path $PSScriptRoot "..")
$DomainRoot = Get-ChildItem -LiteralPath (Join-Path $Root "01_korpis\nivo") -Directory |
    Where-Object { $_.Name -like "dom*ansiklopedi" -and $_.Name -notmatch "Ã|Â|�" } |
    Select-Object -First 1

if (-not $DomainRoot) {
    throw "Mwen pa jwenn katab domèn ansiklopedi a."
}

$Base = Join-Path $DomainRoot.FullName "a_kreye"
$PyPath = Join-Path $PSScriptRoot "generate_remaining_domain_articles.py"
$PyText = [System.IO.File]::ReadAllText((Resolve-Path -LiteralPath $PyPath), [System.Text.Encoding]::UTF8)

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

$GenericKeywords = @(
    "konesans",
    "pratik",
    "sekirite",
    "kominote",
    "Ayiti",
    "fòmasyon",
    "prevansyon",
    "responsabilite",
    "kalite",
    "respè",
    "travay",
    "sèvis"
)

function Get-Field {
    param(
        [string]$Body,
        [string]$Name
    )

    $match = [regex]::Match($Body, '"' + [regex]::Escape($Name) + '"\s*:\s*"(?<v>[^"]*)"')
    if (-not $match.Success) {
        throw "Chan manke: $Name"
    }
    return $match.Groups["v"].Value
}

function Clean-Paragraph {
    param([string]$Text)
    return (($Text -replace "\s+", " ").Trim())
}

function New-Bullets {
    param([string[]]$Items)
    return (($Items | ForEach-Object { "- $_" }) -join "`n")
}

function Get-WordCount {
    param([string]$Text)
    return ([regex]::Matches($Text, "\S+")).Count
}

function New-Keywords {
    param([hashtable]$Domain)

    $items = New-Object System.Collections.Generic.List[string]
    foreach ($raw in @($Domain.title, $Domain.things, $Domain.people, $Domain.practice, $Domain.ethic)) {
        foreach ($token in [regex]::Split($raw.ToLowerInvariant(), "[,; ]+")) {
            $word = $token.Trim(" .")
            if ($word.Length -gt 4 -and -not $items.Contains($word)) {
                $items.Add($word) | Out-Null
            }
            if ($items.Count -ge 10) { break }
        }
        if ($items.Count -ge 10) { break }
    }

    foreach ($word in $GenericKeywords) {
        $items.Add($word) | Out-Null
    }

    return $items.ToArray()
}

function New-Article {
    param([hashtable]$Domain)

    $title = $Domain.title
    $lowerTitle = $title.ToLowerInvariant()
    $things = $Domain.things
    $people = $Domain.people
    $practice = $Domain.practice
    $risk = $Domain.risk
    $haiti = $Domain.haiti
    $ethic = $Domain.ethic

    $paragraphs = @(
@"
$title se yon chan konesans ki chita sou lavi reyèl moun, sou bezwen kominote yo, sou teknik ki dwe byen fèt, epi sou pawòl klè ki pèmèt moun konprann sa y ap fè. Lè yon sosyete vle devlope nan lang pa li, li bezwen tèks ki esplike domèn sa a san depann de lòt lang. Sa mande definisyon ki senp, analiz ki fon, egzanp ki soti nan lavi chak jou, epi yon fason pou mare mo teknik yo ak eksperyans moun deja genyen. Nan domèn sa a, $people tout gen wòl yo, paske konesans lan pa rete nan liv sèlman; li pase nan sèvis, nan desizyon, nan travay, nan kay, nan lekòl, nan mache, ak nan enstitisyon ki sèvi piblik la.
"@,
@"
Pou konprann $lowerTitle, fòk nou gade ki objè, ki zouti, ki materyèl, ki espas, ak ki relasyon ki antre ladan. Nou jwenn $things. Chak eleman sa yo gen non pa li, itilite pa li, limit pa li, epi danje pa li si moun sèvi avè l san konprann. Yon bon tèks ansiklopedi pa sèlman ranje lis mo; li montre kijan mo yo konekte. Li esplike sa ki fèt anvan, sa ki fèt pandan travay la, sa ki fèt apre, kiyès ki responsab, ki siy ki montre bagay la mache byen, epi ki siy ki montre gen pwoblèm ki bezwen korije.
"@,
@"
Nwayo pratik domèn nan se $practice. Pratik sa yo mande lòd, atansyon, bon jijman, ak abitid pou verifye sa moun kwè yo konnen. Nan anpil ka, yon erè ki parèt piti ka vin bay gwo konsekans. Se poutèt sa fòmasyon pa dwe rete nan pawòl jeneral. Li dwe antre nan etap yo, nan mezi yo, nan kesyon pou poze, nan fason pou obsève, nan fason pou pran nòt, ak nan fason pou esplike yon desizyon. Lè moun aprann konsa, yo pa sèlman repete yon règ; yo konprann poukisa règ la egziste.
"@,
@"
Kontèks Ayiti bay domèn sa a yon sans espesyal. Travay la fèt $haiti. Reyalite sa yo fè moun bezwen solisyon ki pa twò frajil, ki pa twò chè, ki respekte sa kominote a kapab soutni, epi ki ka kontinye menm lè gen difikilte. Yon teknik ki mache nan yon gwo vil pa toujou mache menm jan nan yon zòn riral. Yon modèl ki mande anpil ekipman pa toujou itil kote kouran, dlo, transpò, oswa sèvis piblik pa estab. Se la kreyativite ak eksperyans lokal vin gen anpil valè.
"@,
@"
Risk yo pa dwe kache. Nan $lowerTitle, moun ka rankontre $risk. Lè yo pa pale de danje sa yo, yo kite moun san zouti pou pwoteje tèt yo. Bon prevansyon kòmanse ak lang ki klè: moun dwe konnen ki siy pou veye, ki abitid pou evite, ki dokiman pou kenbe, ki moun pou rele, epi ki moman pou sispann yon travay. Prevansyon pa vle di pè tout bagay; li vle di gade devan, prepare, epi aji avan pwoblèm nan vin pi chè, pi douloure, oswa pi difisil pou repare.
"@,
@"
Gen yon dimansyon etik ki enpòtan anpil: $ethic. San prensip sa yo, menm bon teknik ka tounen mwayen pou fè abi. Moun ki gen plis konesans pa dwe sèvi ak konesans lan pou fè lòt moun santi yo piti. Yo dwe sèvi avè l pou bay eksplikasyon, pou ogmante konfyans, pou pwoteje moun ki pi vilnerab, epi pou pèmèt desizyon yo pran ak limyè. Yon pwofesyonèl ki pale ak respè fè moun patisipe plis, poze plis kesyon, epi swiv konsèy pi byen.
"@,
@"
Domèn nan mande bon langaj. Gen pawòl teknik ki nesesè, men yo pa dwe fè tèks la fèmen devan moun ki pa espesyalis. Yon bon ekriven ka di bagay konplike nan fason ki rete presi. Li ka sèvi ak egzanp: yon kay, yon lekòl, yon klinik, yon atelye, yon mache, yon fanmi, yon ti biznis, yon gwoup jèn, oswa yon sèvis kominotè. Lè egzanp yo soti nan lavi ayisyen, lektè a pa oblije tradui eksperyans li nan tèt li; li rekonèt sèn nan, li wè pwoblèm nan, epi li konprann solisyon an pi vit.
"@,
@"
Fòmasyon nan $lowerTitle dwe fèt pa etap. Premye etap la se nonmen bagay yo byen. Dezyèm etap la se dekri fonksyon yo. Twazyèm etap la se montre relasyon ant moun, zouti, tan, lajan, kalite, ak sekirite. Katriyèm etap la se fè moun pratike sou ka konkrè. Senkyèm etap la se fè yo esplike sa yo fè, paske yon moun ki ka esplike yon desizyon souvan konprann li pi byen. Dènye etap la se revizyon, kote moun gade sa ki mache, sa ki pa mache, epi sa ki dwe amelyore.
"@,
@"
Nan nivo kominotè, domèn sa a pa dwe rete nan men kèk moun sèlman. Konesans debaz la dwe sikile nan lekòl, radyo, reyinyon, atelye, ti liv, afich, ak konvèzasyon. Lè kominote a gen pawòl pou pale de yon pwoblèm, li vin gen plis kapasite pou mande sèvis, evalye sèvis, epi pwoteje enterè li. Sa pa retire valè espesyalis yo; okontrè, li fè dyalòg ant espesyalis ak piblik vin pi serye. Yon piblik ki konprann kesyon yo poze pi bon kesyon.
"@,
@"
Genyen tou yon bò ekonomik. $title ka kreye travay, amelyore kalite sèvis, diminye gaspiyaj, epi ogmante konfyans ant moun ki vann, moun ki achte, moun ki bay sèvis, ak moun ki resevwa sèvis. Men ekonomi an bezwen règleman klè. Pri dwe eksplike, kalite dwe mezire, pwomès dwe respekte, epi plent dwe jwenn repons. Lè yon sektè pa gen konfyans, moun evite li oswa chèche chemen kout. Lè gen konfyans, moun pi dispoze peye pou bon sèvis, aprann metye a, epi fè envestisman ki dire.
"@,
@"
Yon lòt aspè se dokimantasyon. Moun bezwen kenbe nòt, rapò, lis materyèl, dat, mezi, foto lè sa nesesè, non moun ki patisipe, ak desizyon ki te pran. Dokiman pa la pou fè travay la parèt lou; li la pou memwa pa pèdi, pou erè pa repete, pou moun ka fè swivi, epi pou nouvo moun ka antre nan travay la san yo pa rekòmanse tout bagay a zewo. Nan yon peyi kote anpil konesans pase oralman, bon dokiman an kreyòl se yon zouti devlopman.
"@,
@"
Teknoloji ka ede, men li pa ranplase bon jijman. Telefòn, foto, tab, baz done, mesaj, aparèy mezi, ak zouti nimerik ka fè travay la pi rapid. Men si moun pa konprann prensip yo, teknoloji ka bay fo sekirite. Se moun ki dwe poze kesyon: done yo soti kote, kiyès ki verifye yo, ki limit zouti a, kiyès ki gen aksè, ki risk pou vi prive, epi kisa pou fè lè zouti a pa mache. Teknoloji ki itil se teknoloji ki sèvi moun, pa teknoloji ki fè moun pèdi kontwòl.
"@,
@"
Nan edikasyon, $lowerTitle merite tèks ki melanje definisyon, istwa kout, sitiyasyon reyèl, mo kle, ak egzèsis refleksyon. Elèv yo ka analize yon ka, idantifye risk, pwopoze etap, epi esplike konsekans chak chwa. Granmoun k ap aprann metye a ka sèvi ak menm metòd la. Lè ansèyman fèt an kreyòl, moun ka antre pi fon nan rezònman an, paske yo pa depanse tout fòs yo ap chèche sans mo etranje. Lang manman an vin tounen zouti presizyon, pa baryè.
"@,
@"
Pou lavni, domèn sa a bezwen plis moun ki ekri, plis moun ki tradui eksperyans yo an konesans, plis moun ki kreye glosè, plis moun ki rakonte ka reyèl san mete moun an danje, epi plis moun ki fòme lòt moun. Ayiti pa bezwen sèlman konsome konesans ki soti deyò; li bezwen pwodui konesans pa li, nan lang pa li, ak egzanp pa li. Se konsa $lowerTitle ka vin pi solid, pi aksesib, epi pi itil pou fanmi, travayè, enstitisyon, ak jenerasyon k ap vini yo.
"@
    )

    return (($paragraphs | ForEach-Object { Clean-Paragraph $_ }) -join "`n`n")
}

function New-Document {
    param([hashtable]$Domain)

    $title = $Domain.title
    $lowerTitle = $title.ToLowerInvariant()
    $keywords = New-Keywords $Domain
    $subtopics = @(
        "Definisyon, limit, ak mo kle nan $lowerTitle",
        "Wòl moun, zouti, materyèl, ak enstitisyon ki patisipe",
        "Etap pratik pou planifye, egzekite, verifye, epi amelyore travay la",
        "Risk prensipal yo, prevansyon, sekirite, ak swivi",
        "Kontèks Ayiti, reyalite kominotè, ak solisyon ki adapte",
        "Etik, respè, transparans, ak pwoteksyon moun ki vilnerab",
        "Fòmasyon, dokimantasyon, glosè, ak transmisyon konesans an kreyòl",
        "Wòl teknoloji ak limit teknoloji lè bon jijman nesesè"
    )

    $keywordText = New-Bullets $keywords
    $subtopicText = New-Bullets $subtopics
    $article = New-Article $Domain

    return @"
# $title

## Metadone

- Sous: Koleksyon Antwanèt
- Kòd Pwoje A: $($Domain.code)
- Domèn: $lowerTitle
- Kalite dokiman: atik ansiklopedi
- Lang: kreyòl ayisyen
- Rejis: klè, natirèl, respè, analiz pwofon
- Itilizasyon: done ekriti pou modèl lang

## Rezime

$title se yon sijè ki mande vokabilè presi, egzanp ki soti nan lavi ayisyen, analiz sou risk, epi prensip etik ki klè. Dokiman sa a bay yon prezantasyon laj sou domèn nan, ak anpil detay sou pratik, fòmasyon, dokimantasyon, sekirite, ekonomi, teknoloji, ak wòl kominote a.

## Mo Kle

$keywordText

## Sou-sijè

$subtopicText

## Atik

$article
"@
}

$domainMatches = [regex]::Matches($PyText, '"(?<slug>b_[^"]+)"\s*:\s*\{(?<body>.*?)\n\s*\},', [System.Text.RegularExpressions.RegexOptions]::Singleline)
$written = New-Object System.Collections.Generic.List[object]
$skipped = New-Object System.Collections.Generic.List[object]
$issues = New-Object System.Collections.Generic.List[string]
$utf8 = New-Object System.Text.UTF8Encoding($false)

foreach ($match in $domainMatches) {
    $slug = $match.Groups["slug"].Value
    $body = $match.Groups["body"].Value
    $folder = Join-Path $Base $slug
    if (-not (Test-Path -LiteralPath $folder)) {
        $issues.Add("Katab manke: $folder") | Out-Null
        continue
    }

    $existing = @(Get-ChildItem -LiteralPath $folder -File -Filter "*.md" | Where-Object { $_.Name -ne "README.md" })
    if ($existing.Count -gt 0) {
        $skipped.Add($slug) | Out-Null
        continue
    }

    $domain = @{
        code = Get-Field $body "code"
        title = Get-Field $body "title"
        people = Get-Field $body "people"
        things = Get-Field $body "things"
        practice = Get-Field $body "practice"
        risk = Get-Field $body "risk"
        haiti = Get-Field $body "haiti"
        ethic = Get-Field $body "ethic"
    }

    $text = New-Document $domain
    $words = Get-WordCount $text
    if ($words -lt 1500 -or $words -gt 2500) {
        $issues.Add("Kantite mo pa bon pou ${slug}: $words") | Out-Null
        continue
    }

    $bad = $false
    foreach ($pattern in $Forbidden) {
        if ([regex]::IsMatch($text, $pattern, [System.Text.RegularExpressions.RegexOptions]::IgnoreCase)) {
            $issues.Add("Mo entèdi nan ${slug}: $pattern") | Out-Null
            $bad = $true
            break
        }
    }
    if ($bad) { continue }

    $outPath = Join-Path $folder "$slug.md"
    [System.IO.File]::WriteAllText($outPath, $text, $utf8)
    $written.Add([pscustomobject]@{ Slug = $slug; Mo = $words }) | Out-Null
}

"Ekri: $($written.Count)"
"Sote: $($skipped.Count)"
"Pwoblem: $($issues.Count)"
$written | Format-Table -AutoSize
if ($issues.Count -gt 0) {
    $issues | ForEach-Object { $_ }
    exit 1
}
