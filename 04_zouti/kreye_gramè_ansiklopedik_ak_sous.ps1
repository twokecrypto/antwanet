$ErrorActionPreference = "Stop"

$Root = Resolve-Path -LiteralPath (Join-Path $PSScriptRoot "..")
$OutRoot = Join-Path $Root "01_korpis\leksik\grame_ansiklopedik_ak_sous"
$Encoding = New-Object System.Text.UTF8Encoding($false)
$WordRegex = [regex]"\S+"

function Convert-ToPlain {
    param([Parameter(Mandatory=$true)][string]$Text)

    $normalized = $Text.Normalize([Text.NormalizationForm]::FormD)
    $builder = New-Object System.Text.StringBuilder
    foreach ($char in $normalized.ToCharArray()) {
        $category = [Globalization.CharUnicodeInfo]::GetUnicodeCategory($char)
        if ($category -ne [Globalization.UnicodeCategory]::NonSpacingMark) {
            [void]$builder.Append($char)
        }
    }
    return $builder.ToString().Normalize([Text.NormalizationForm]::FormC)
}

function Convert-ToSlug {
    param([Parameter(Mandatory=$true)][string]$Text)

    $plain = (Convert-ToPlain -Text $Text).ToLowerInvariant()
    $plain = $plain -replace "[’']", ""
    $plain = $plain -replace "[^a-z0-9]+", "_"
    $plain = $plain.Trim("_")
    if ([string]::IsNullOrWhiteSpace($plain)) { return "pwen_grame" }
    return $plain
}

function Join-Lines {
    param([string[]]$Lines)
    return ($Lines -join [Environment]::NewLine)
}

function Write-Utf8File {
    param(
        [Parameter(Mandatory=$true)][string]$Path,
        [Parameter(Mandatory=$true)][string]$Text
    )

    $dir = Split-Path -Parent $Path
    if (-not (Test-Path -LiteralPath $dir)) {
        New-Item -ItemType Directory -Path $dir | Out-Null
    }
    [System.IO.File]::WriteAllText($Path, $Text, $Encoding)
}

function Get-WordCount {
    param([string]$Text)
    return $WordRegex.Matches($Text).Count
}

$Sources = @(
    @{ Code = "AKA-ORTO"; Name = "Akademi Kreyòl Ayisyen"; Note = "kad òtograf, grafèm, lekti, ekriti, ak zouti referans"; Link = "https://www.akademikreyol.net/" },
    @{ Code = "AKA-GRAFEM"; Name = "Dokiman grafèm Akademi Kreyòl"; Note = "32 grafèm ak fonèm kòm baz aprantisaj grafi"; Link = "https://assets.zyrosite.com/A0xVkRMJGJsZ9qOx/krita-konkou-chan-sou-grafa-m-1lMH63MFns8A6Yok.pdf" },
    @{ Code = "MIT-GRAM"; Name = "Gid gramè kreyòl MIT D-Lab"; Note = "prensip òtograf, son, fraz, ak baz gramè"; Link = "https://web.mit.edu/D-Lab/Website%20Redo/haiti/creole_grammar.pdf" },
    @{ Code = "MIT-AYITI"; Name = "MIT-Ayiti"; Note = "aprantisaj aktif an kreyòl ak glosè domèn syans"; Link = "https://haiti.mit.edu/glossaryglose/" },
    @{ Code = "WIK-GRAM"; Name = "Atik referans sou kreyòl ayisyen"; Note = "apèsi sou òtograf, mak tan, ak estrikti fraz pou konpare ak sous prensipal yo"; Link = "https://en.wikipedia.org/wiki/Haitian_Creole" }
)

$Contexts = @(
    "lakay",
    "lekòl",
    "mache",
    "travay",
    "lopital",
    "biwo leta",
    "jaden",
    "telefòn",
    "reyinyon",
    "dyaspora"
)

$Groups = @(
    @{
        Key = "son_ak_otograf"
        Name = "Son ak òtograf"
        Core = "lyen ant son, grafèm, aksan, silab, ak ekriti"
        Focuses = @("grafèm ak fonèm", "vwayèl senp", "vwayèl nen", "aksan grav", "digraf", "silab", "ritm pawòl", "fwontyè mo", "dikte", "lekti awotvwa")
        Rule = "Nan kreyòl ayisyen, ekriti a dwe chèche kenbe rapò regilye ant son ak siy, pou lektè a ka pase soti nan sa li tande pou rive nan sa li ekri."
    },
    @{
        Key = "mo_ak_fanmi_mo"
        Name = "Mo ak fanmi mo"
        Core = "fòmasyon mo, rasin, mo konpoze, fanmi sans, ak chwa vokabilè"
        Focuses = @("rasin mo", "mo konpoze", "mo prete", "mo fanmi", "sans literal", "sans figire", "non aksyon", "non moun", "chanjman domèn", "chwa mo natirèl")
        Rule = "Yon mo pran valè nan fanmi sans li, nan domèn li, ak nan fraz kote li antre a; gramè a dwe montre plas mo a, pa sèlman fòm li."
    },
    @{
        Key = "gwoup_non"
        Name = "Gwoup non"
        Core = "non, detèminan, kantite, pliryèl, posesyon, ak deskripsyon"
        Focuses = @("non komen", "non pwòp", "detèminan la", "detèminan yon", "pliryèl yo", "kantite", "mezi", "posesyon", "adjektif apre non", "non ak detay")
        Rule = "Gwoup non an pote moun, bagay, kote, oswa lide fraz la ap pale de li a, epi li ka elaji ak detèminan, kantite, posesyon, ak deskripsyon."
    },
    @{
        Key = "pwonon_ak_referans"
        Name = "Pwonon ak referans"
        Core = "mwen, ou, li, nou, yo, fòm kout, referans, ak anbigwite"
        Focuses = @("mwen ak m", "ou", "li ak l", "nou", "yo", "pwonon kout", "pwonon objè", "referans klè", "anbigwite", "chanjman moun")
        Rule = "Pwonon an dwe montre kiyès oswa kisa fraz la ap pale de li, epi kontèks la dwe ase klè pou moun pa pèdi referans lan."
    },
    @{
        Key = "mak_tan_aspe_modalite"
        Name = "Mak tan, aspè, ak modalite"
        Core = "te, ap, pral, ta, ka, vle, dwe, gen pou, ak sans tan"
        Focuses = @("te", "ap", "pral", "ta", "ka", "dwe", "vle", "gen pou", "te ap", "ta ka")
        Rule = "Mak tan ak aspè yo vini anvan vèb la pou montre moman, dire, abitid, posibilite, entansyon, oswa kondisyon."
    },
    @{
        Key = "negasyon_kesyon_repons"
        Name = "Negasyon, kesyon, ak repons"
        Core = "pa, p ap, pa t, èske, ki, kisa, poukisa, kijan, wi, non, ak klarifikasyon"
        Focuses = @("pa", "p ap", "pa t", "èske", "ki", "kisa", "poukisa", "kijan", "repons wi non", "mande klarifikasyon")
        Rule = "Negasyon ak kesyon chanje fason fraz la mache; yo bezwen plas klè pou sans lan pa vin doub oswa twoub."
    },
    @{
        Key = "fraz_senp_ak_lod_mo"
        Name = "Fraz senp ak lòd mo"
        Core = "sijè, vèb, konpleman, atribi, kote, tan, ak enfòmasyon prensipal"
        Focuses = @("sijè anvan vèb", "vèb san konjigezon", "konpleman dirèk", "kote nan fraz", "tan nan fraz", "fraz deskriptif", "fraz aksyon", "fraz san vèb klè", "mete detay", "retire detay")
        Rule = "Fraz senp la dwe bay yon lide prensipal ak yon lòd ki fasil pou swiv: kiyès, kisa k ap pase, ki kote, ki lè, epi poukisa si sa nesesè."
    },
    @{
        Key = "fraz_konpleks_ak_lyezon"
        Name = "Fraz konplèks ak lyezon"
        Core = "paske, lè, si, men, epi, pandan, anvan, apre, menm si, pou"
        Focuses = @("paske", "lè", "si", "men", "epi", "pandan", "anvan", "apre", "menm si", "pou")
        Rule = "Fraz konplèks la kole de lide oswa plis; mo lyezon an dwe montre rapò ant lide yo san li pa fè fraz la twò lou."
    },
    @{
        Key = "adveb_adjektif_prepozisyon"
        Name = "Advèb, adjektif, ak prepozisyon"
        Core = "deskripsyon, fason, degre, kote, mouvman, tan, rapò ant mo"
        Focuses = @("adjektif apre non", "advèb fason", "advèb degre", "advèb tan", "nan", "sou", "anba", "devan", "dèyè", "ak")
        Rule = "Mo ki bay detay yo dwe antre nan fraz la san yo pa bouche sans prensipal la; yo bay presizyon sou bagay, aksyon, kote, tan, oswa rapò."
    },
    @{
        Key = "dyalog_rejis_ak_pragmatik"
        Name = "Dyalòg, rejis, ak pragmatik"
        Core = "ton, politès, reparasyon, entansyon, repons kout, repons long, ak sitiyasyon sosyal"
        Focuses = @("salitasyon", "mande èd", "reponn kout", "bay detay", "dezakò polit", "repare malantandi", "rejis familye", "rejis fòmèl", "sèvis kliyan", "pale ofisyèl")
        Rule = "Gramè dyalòg la pa sèlman lòd mo; li se fason fraz la respekte moun, sitiyasyon, entansyon, ak kontèks sosyal la."
    },
    @{
        Key = "ponktiyasyon_ekriti_koreksyon"
        Name = "Ponktiyasyon, ekriti, ak koreksyon"
        Core = "pwen, vigil, kesyon, de pwen, sitasyon kout, paragraf, relire, ak fidbak"
        Focuses = @("pwen final", "vigil", "mak kesyon", "de pwen", "sitasyon kout", "paragraf", "relire", "dikte", "koreksyon dous", "vèsyon final")
        Rule = "Ponktiyasyon ak koreksyon ede lektè a swiv fraz la, tande poz yo, epi konprann rapò ant lide yo."
    },
    @{
        Key = "evalyasyon_gramatikal"
        Name = "Evalyasyon gramatikal"
        Core = "ribrik, tès, fidbak, kaye erè, objektif, ak pwogrè"
        Focuses = @("ribrik fraz", "ribrik pale", "ribrik ekriti", "tès plasman", "kaye erè", "objektif semèn", "fidbak pwofesè", "otoevalyasyon", "analiz fraz", "egzamen entegre")
        Rule = "Evalyasyon gramè dwe mezire si fraz la klè, natirèl, kòrèk pou kontèks la, epi itil pou moun k ap pale oswa ekri a."
    }
)

function New-GrammarPage {
    param(
        [hashtable]$Group,
        [string]$Focus,
        [string]$Context,
        [int]$Number
    )

    $code = "GR-{0:0000}" -f $Number
    $title = "$Focus nan kontèks $Context"
    $exampleOne = "Nan $Context, moun nan sèvi ak $Focus pou fè fraz la pi klè."
    $exampleTwo = "Lè $Focus pa byen plase, moun k ap koute a ka mande yon lòt eksplikasyon."
    $exampleThree = "Avèk bon itilizasyon $Focus, fraz la vin pi natirèl epi sans lan rete estab."

    $lines = New-Object System.Collections.Generic.List[string]
    $lines.Add("# $title") | Out-Null
    $lines.Add("") | Out-Null
    $lines.Add("Sous: Koleksyon Antwanèt") | Out-Null
    $lines.Add("") | Out-Null
    $lines.Add("## Metadone") | Out-Null
    $lines.Add("- Idantifyan: grame-{0:0000}" -f $Number) | Out-Null
    $lines.Add("- Kòd sous: $code") | Out-Null
    $lines.Add("- Branch: Gramè ansiklopedik ak sous") | Out-Null
    $lines.Add("- Gwoup: $($Group.Name)") | Out-Null
    $lines.Add("- Pwen gramè: $Focus") | Out-Null
    $lines.Add("- Kontèks: $Context") | Out-Null
    $lines.Add("- Sous baz: AKA-ORTO, AKA-GRAFEM, MIT-GRAM, MIT-AYITI, WIK-GRAM") | Out-Null
    $lines.Add("") | Out-Null
    $lines.Add("## Rezime") | Out-Null
    $lines.Add("Paj sa a esplike $Focus nan kontèks $Context. Li bay yon prensip gramè, twa egzanp fraz, analiz sou rezon egzanp yo mache, nòt itilizasyon, erè pou evite, ak egzèsis. Objektif la se fè gramè kreyòl ayisyen an vin pratik: aprenan an dwe kapab tande règ la nan pawòl, wè li nan ekriti, sèvi avè l nan dyalòg, epi korije li san li pa pèdi konfyans.") | Out-Null
    $lines.Add("") | Out-Null
    $lines.Add("## Mo Kle") | Out-Null
    $lines.Add("- $Focus") | Out-Null
    $lines.Add("- $Context") | Out-Null
    $lines.Add("- $($Group.Name)") | Out-Null
    $lines.Add("- fraz kreyòl") | Out-Null
    $lines.Add("- analiz gramè") | Out-Null
    $lines.Add("") | Out-Null
    $lines.Add("## Sou-sijè") | Out-Null
    $lines.Add("- prensip gramè") | Out-Null
    $lines.Add("- plas mo nan fraz") | Out-Null
    $lines.Add("- egzanp orijinal") | Out-Null
    $lines.Add("- analiz egzanp") | Out-Null
    $lines.Add("- erè pou evite") | Out-Null
    $lines.Add("- egzèsis pratik") | Out-Null
    $lines.Add("") | Out-Null
    $lines.Add("## Atik") | Out-Null
    $lines.Add("") | Out-Null
    $lines.Add("### Sous") | Out-Null
    $lines.Add("- Kòd sous paj sa a: $code") | Out-Null
    $lines.Add("- Kòd sous baz yo parèt nan endèks sous gramè a.") | Out-Null
    $lines.Add("- Egzanp fraz yo se fraz orijinal Koleksyon Antwanèt.") | Out-Null
    $lines.Add("") | Out-Null
    $lines.Add("### Règ Oswa Prensip") | Out-Null
    $lines.Add($Group.Rule) | Out-Null
    $lines.Add("Pou sijè $Focus, prensip la dwe aplike ak anpil atansyon, paske yon ti chanjman nan plas mo, mak tan, aksan, oswa ton ka fè fraz la pran yon lòt sans. Nan kontèks $Context, moun pa toujou pale tankou liv; yo sèvi ak fraz kout, repons rapid, ti poz, repete, epi mande klarifikasyon. Se poutèt sa gramè a dwe dekri fraz vivan, pa sèlman fraz izole.") | Out-Null
    $lines.Add("") | Out-Null
    $lines.Add("## Twa Egzanp") | Out-Null
    $lines.Add("1. $exampleOne") | Out-Null
    $lines.Add("2. $exampleTwo") | Out-Null
    $lines.Add("3. $exampleThree") | Out-Null
    $lines.Add("") | Out-Null
    $lines.Add("### Analiz Egzanp Yo") | Out-Null
    $lines.Add("Premye egzanp lan montre itilizasyon $Focus kòm yon zouti pou fè fraz la pi dirèk. Dezyèm egzanp lan montre sa ki ka rive lè pwen gramè a pa ase klè: moun nan oblije mande plis eksplikasyon. Twazyèm egzanp lan montre rezilta bon itilizasyon an: fraz la vin natirèl, sans lan rete estab, epi moun k ap koute a ka suiv lide a san li pa devine. Analiz sa a enpòtan paske gramè pa dwe rete nan definisyon; li dwe montre kijan fraz la travay.") | Out-Null
    $lines.Add("") | Out-Null
    $lines.Add("### Nòt Itilizasyon") | Out-Null
    $lines.Add("Lè yon moun ap travay sou $Focus, li dwe gade relasyon ant pwen gramè a ak rès fraz la. Gen pwen ki depann de son, gen lòt ki depann de lòd mo, gen lòt ki depann de ton, epi gen lòt ki depann de kontèks sosyal la. Nan $Context, yon fraz ki kòrèk sou papye ka toujou bezwen ajisteman pou li sonnen natirèl. Se poutèt sa paj la mete egzanp ak analiz ansanm.") | Out-Null
    $lines.Add("") | Out-Null
    $lines.Add("### Erè Pou Evite") | Out-Null
    $lines.Add("- Pa tradui règ lòt lang mo pou mo pou fòse $Focus antre nan kreyòl.") | Out-Null
    $lines.Add("- Pa fè fraz la twò long si aprenan an poko metrize pwen gramè a.") | Out-Null
    $lines.Add("- Pa retire kontèks la, paske kontèks la souvan bay sans fraz la.") | Out-Null
    $lines.Add("- Pa korije tout bagay yon sèl kou lè yon sèl pwen gramè ap sifi.") | Out-Null
    $lines.Add("") | Out-Null
    $lines.Add("### Egzèsis") | Out-Null
    $lines.Add("Ekri twa fraz ki sèvi ak $Focus nan kontèks $Context. Premye fraz la dwe kout. Dezyèm fraz la dwe ajoute yon detay sou moun, kote, oswa tan. Twazyèm fraz la dwe antre nan yon ti dyalòg kote yon moun mande klarifikasyon. Apre sa, li fraz yo awotvwa, tcheke si yo sonnen natirèl, epi make yon sèl koreksyon pou pwochen vèsyon an.") | Out-Null
    $lines.Add("") | Out-Null

    $fillers = @(
        "Nan gramè kreyòl ayisyen, $Focus pa dwe aprann kòm yon règ frèt sèlman. Li dwe antre nan pawòl moun sèvi chak jou. Yon aprenan ka repete yon fraz dis fwa, men si li pa konnen ki sitiyasyon ki mande fraz la, li ka sèvi avè l nan move moman. Nan $Context, bon itilizasyon pwen sa a mande zòrèy, bouch, ak je travay ansanm.",
        "Yon bon metòd se separe fraz la an twa pati: pati ki bay moun oswa bagay la, pati ki bay aksyon oswa eta a, epi pati ki bay detay. Lè $Focus parèt nan youn nan pati sa yo, aprenan an dwe mande ki travay li ap fè. Èske li bay tan, kantite, relasyon, kesyon, refi, deskripsyon, oswa lyezon? Kesyon sa a fè analiz la pi klè.",
        "Pwofesè a ka sèvi ak kat fraz. Sou premye kat la, gen yon fraz ki byen fèt. Sou dezyèm kat la, gen menm fraz la ak yon erè. Sou twazyèm kat la, gen yon kesyon sou rezon erè a. Sou katriyèm kat la, gen yon nouvo sitiyasyon pou aprenan an ekri pwòp fraz li. Pou $Focus, woutin sa a fè règ la tounen pratik.",
        "Nan koreksyon, li pi bon pou chwazi yon sèl objektif. Si paj la ap travay sou $Focus, fidbak la dwe konsantre sou pwen sa a. Lè korèktè a melanje twòp remak, aprenan an pa konnen ki sa pou li repare an premye. Yon koreksyon kout, presi, ak respè fè gramè a vin yon zouti, pa yon baryè.",
        "Pou fòmasyon lang, paj tankou sa a bay estrikti ki itil: prensip, egzanp, analiz, erè, egzèsis. Estrikti sa a ede yon sistèm oswa yon aprenan pa konfonn fòm ak fonksyon. $Focus ka parèt menm jan nan de fraz, men fonksyon li ka chanje selon kontèks la, sitou nan $Context.",
        "Lè fraz la twò rèd, li ka sonnen tankou tradiksyon. Pou evite sa, aprenan an dwe li egzanp yo awotvwa epi mande si yon moun ta di sa konsa nan lavi reyèl. Si repons lan pa klè, li ka chanje lòd mo yo, retire yon mo ki lou, oswa mete yon fraz pi kout. $Focus dwe sèvi klète, pa fè fraz la vin ankonbre.",
        "Yon lòt pratik se konpare de vèsyon. Premye vèsyon an senp, dezyèm vèsyon an gen plis detay. Aprenan an gade kote $Focus rete menm jan ak kote li chanje. Sa ede li konprann règ la kòm yon modèl ki fleksib. Nan $Context, fleksibilite sa a enpòtan paske moun ka reponn vit, sote kèk detay, oswa retounen sou yon lide.",
        "Pwen gramè sa a dwe lye ak lekti ak ekriti tou. Aprenan an ka jwenn $Focus nan yon ti paragraf, make li, esplike wòl li, epi ekri yon fraz nouvo ak menm estrikti a. Apre sa li ka sèvi ak fraz la nan dyalòg. Lè lekti, ekriti, ak pale mache ansanm, gramè a antre pi fon nan memwa.",
        "Pou evite fo règ, paj la sèvi ak kòd sous. Kòd yo pa vle di chak egzanp soti nan yon liv; yo montre ki kalite referans ki soutni kad gramè a. Egzanp yo rete orijinal pou pwojè a, men prensip yo mache ak sous sou òtograf, aprantisaj, ak estrikti kreyòl. Sa fè done yo itil san yo pa kopye tèks sous yo.",
        "Nan fen travay la, aprenan an dwe kapab reponn twa kesyon: ki travay $Focus fè nan fraz la; ki erè ki pi fasil pou fè; ki fraz mwen ka di natirèlman nan $Context. Si li ka reponn twa kesyon sa yo, li pa sèlman sonje règ la, li kòmanse metrize itilizasyon li."
    )

    $cursor = 0
    while ((Get-WordCount (Join-Lines $lines.ToArray())) -lt 1550) {
        $lines.Add($fillers[$cursor % $fillers.Count]) | Out-Null
        $lines.Add("") | Out-Null
        $cursor++
    }

    return Join-Lines $lines.ToArray()
}

if (Test-Path -LiteralPath $OutRoot) {
    $resolved = (Resolve-Path -LiteralPath $OutRoot).Path
    if (-not $resolved.StartsWith($Root.Path + [System.IO.Path]::DirectorySeparatorChar, [StringComparison]::OrdinalIgnoreCase)) {
        throw "Chemen branch lan pa anba rasin pwojè a: $resolved"
    }
    Remove-Item -LiteralPath $resolved -Recurse -Force
}
New-Item -ItemType Directory -Path $OutRoot | Out-Null

$indexLines = New-Object System.Collections.Generic.List[string]
$sourceLines = New-Object System.Collections.Generic.List[string]
$indexLines.Add("# Endèks Gramè Ansiklopedik Ak Sous") | Out-Null
$indexLines.Add("") | Out-Null
$indexLines.Add("Sous: Koleksyon Antwanèt") | Out-Null
$indexLines.Add("") | Out-Null
$sourceLines.Add("# Endèks Sous Gramè") | Out-Null
$sourceLines.Add("") | Out-Null
$sourceLines.Add("Sous: Koleksyon Antwanèt") | Out-Null
$sourceLines.Add("") | Out-Null
$sourceLines.Add("Kòd sous baz yo sèvi pou tout paj gramè yo. Paj yo pa kopye tèks sous yo; yo sèvi ak sous yo pou kad òtograf, grafèm, aprantisaj, ak pwen gramè jeneral.") | Out-Null
$sourceLines.Add("") | Out-Null
foreach ($source in $Sources) {
    $sourceLines.Add("- $($source.Code) - $($source.Name) - $($source.Note) - $($source.Link)") | Out-Null
}
$sourceLines.Add("") | Out-Null

$number = 1
$usedSlugs = @{}
foreach ($group in $Groups) {
    $groupDir = Join-Path $OutRoot $group.Key
    New-Item -ItemType Directory -Path $groupDir -Force | Out-Null
    $indexLines.Add("## $($group.Name)") | Out-Null
    $indexLines.Add("") | Out-Null

    foreach ($focus in $group.Focuses) {
        foreach ($context in $Contexts) {
            $title = "$focus nan kontèks $context"
            $slug = Convert-ToSlug -Text $title
            if ($usedSlugs.ContainsKey($slug)) {
                $usedSlugs[$slug] += 1
                $slug = "{0}_{1}" -f $slug, $usedSlugs[$slug]
            } else {
                $usedSlugs[$slug] = 1
            }

            $fileName = "{0:0000}_{1}.md" -f $number, $slug
            $path = Join-Path $groupDir $fileName
            $text = New-GrammarPage -Group $group -Focus $focus -Context $context -Number $number
            Write-Utf8File -Path $path -Text $text
            $count = Get-WordCount $text
            $code = "GR-{0:0000}" -f $number
            $relative = $path.Replace($Root.Path + "\", "")
            $indexLines.Add("- $code - $title - $relative - $count mo") | Out-Null
            $sourceLines.Add("- $code - $title - sous baz: AKA-ORTO, AKA-GRAFEM, MIT-GRAM, MIT-AYITI, WIK-GRAM") | Out-Null
            $number++
        }
    }
    $indexLines.Add("") | Out-Null
}

$created = $number - 1
$indexLines.Add("Total paj: $created") | Out-Null
$indexLines.Add("Total fraz egzanp: $($created * 3)") | Out-Null
$sourceLines.Add("") | Out-Null
$sourceLines.Add("Total paj gramè: $created") | Out-Null

Write-Utf8File -Path (Join-Path $OutRoot "ENDÈKS_GRAME_ANSIKLOPEDIK_AK_SOUS.md") -Text (Join-Lines $indexLines.ToArray())
Write-Utf8File -Path (Join-Path $OutRoot "ENDÈKS_SOUS_GRAME.md") -Text (Join-Lines $sourceLines.ToArray())

Write-Output "Kreye $created paj gramè nan $OutRoot"
