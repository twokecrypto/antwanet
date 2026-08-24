$ErrorActionPreference = "Stop"

$Root = Resolve-Path -LiteralPath (Join-Path $PSScriptRoot "..")
$Base = Join-Path $Root "01_korpis\nivo\nivo1_fondasyon\matematik_lojik_kalkil"
$IndexPath = Join-Path $Base "ENDÈKS_MATEMATIK_LOJIK_KALKIL.md"
$Utf8 = New-Object System.Text.UTF8Encoding($false)
$WordRegex = [regex]"\S+"
$ForbiddenPattern = "LLM|metadata|source|content|sample|synthetic|\bthe\b|\band\b|\bwith\b|\bfrom\b|\bfor\b|\bof\b|Haiti Libre|Matin\.ht|Ayisyen\.com|Ã|Â|�"

New-Item -ItemType Directory -Force -Path $Base | Out-Null

function Convert-ToSlug {
    param([string]$Text)

    $s = $Text.ToLowerInvariant()
    $map = @{
        "à" = "a"; "á" = "a"; "â" = "a"; "ä" = "a"
        "è" = "e"; "é" = "e"; "ê" = "e"; "ë" = "e"
        "ì" = "i"; "í" = "i"; "î" = "i"; "ï" = "i"
        "ò" = "o"; "ó" = "o"; "ô" = "o"; "ö" = "o"
        "ù" = "u"; "ú" = "u"; "û" = "u"; "ü" = "u"
        "ç" = "c"; "ñ" = "n"; "’" = ""; "'" = ""
    }
    foreach ($key in $map.Keys) {
        $s = $s.Replace($key, $map[$key])
    }
    $s = [regex]::Replace($s, "[^a-z0-9]+", "_").Trim("_")
    if ($s.Length -gt 70) {
        $s = $s.Substring(0, 70).Trim("_")
    }
    return $s
}

function New-Bullets {
    param([string[]]$Items)
    return (($Items | ForEach-Object { "- $_" }) -join "`n")
}

function Clean-Paragraph {
    param([string]$Text)
    return (($Text -replace "\s+", " ").Trim())
}

function Test-Document {
    param(
        [string]$Text,
        [string]$Name
    )

    $words = $WordRegex.Matches($Text).Count
    if ($words -lt 1500 -or $words -gt 2500) {
        throw "Kantite mo pa bon pou ${Name}: $words"
    }
    if ([regex]::IsMatch($Text, $ForbiddenPattern, [System.Text.RegularExpressions.RegexOptions]::IgnoreCase)) {
        throw "Mo entèdi oswa karaktè kraze nan $Name"
    }
    foreach ($section in @("## Metadone", "## Rezime", "## Mo Kle", "## Sou-sijè", "## Atik")) {
        if ($Text -notmatch [regex]::Escape($section)) {
            throw "Seksyon manke nan ${Name}: $section"
        }
    }
}

$Topics = @(
    [pscustomobject]@{ Category = "kalkil_bazik"; Title = "Konte ak nonb antye"; Concept = "konte bagay, li nonb, konpare kantite, epi mete nonb yo annòd"; Use = "mache, lekòl, envantè, tikè, chaj, kantite moun"; ExampleA = "7 + 5 = 12"; ExampleB = "18 - 6 = 12"; Check = "rekonte bagay yo pa gwoup epi konpare ak rezilta a" },
    [pscustomobject]@{ Category = "kalkil_bazik"; Title = "Valè pozisyon nan nonb"; Concept = "konprann inite, dizèn, santèn, milye, ak fason plas chif la chanje valè li"; Use = "pri, nimewo kay, kantite sak, resi, depans"; ExampleA = "347 = 300 + 40 + 7"; ExampleB = "2,508 = 2,000 + 500 + 8"; Check = "separe nonb la an plas li yo epi rasanble yo ankò" },
    [pscustomobject]@{ Category = "kalkil_bazik"; Title = "Adisyon etap pa etap"; Concept = "mete kantite ansanm san pèdi plas chif yo"; Use = "total depans, kantite elèv, pwodwi nan boutik, rezilta klas"; ExampleA = "245 + 378 = 623"; ExampleB = "1,250 + 475 = 1,725"; Check = "fè soustraksyon ak total la pou wè si li retounen sou youn nan pati yo" },
    [pscustomobject]@{ Category = "kalkil_bazik"; Title = "Soustraksyon etap pa etap"; Concept = "retire yon kantite nan yon lòt epi konprann sa ki rete"; Use = "lajan ki rete, machandiz vann, tan ki pase, dèt ki peye"; ExampleA = "600 - 275 = 325"; ExampleB = "1,000 - 648 = 352"; Check = "ajoute sa ki rete a ak sa yo te retire a pou jwenn kantite orijinal la" },
    [pscustomobject]@{ Category = "kalkil_bazik"; Title = "Miltiplikasyon kòm gwoup menm gwosè"; Concept = "konprann miltiplikasyon kòm plizyè gwoup ki gen menm kantite"; Use = "bwat pwodwi, ranje chèz, pake kaye, semans nan jaden"; ExampleA = "6 × 8 = 48"; ExampleB = "12 × 15 = 180"; Check = "fè adisyon repete oswa divize rezilta a pa youn nan faktè yo" },
    [pscustomobject]@{ Category = "kalkil_bazik"; Title = "Divizyon ak pataj egal"; Concept = "pataje yon kantite an gwoup egal oswa chèche konbyen gwoup ki genyen"; Use = "pataje manje, lajan, materyèl, tan travay, chèz nan sal"; ExampleA = "48 ÷ 6 = 8"; ExampleB = "125 ÷ 5 = 25"; Check = "miltipliye repons lan pa divizè a pou tounen sou kantite orijinal la" },
    [pscustomobject]@{ Category = "kalkil_bazik"; Title = "Lòd operasyon nan kalkil melanje"; Concept = "konnen ki operasyon pou fè anvan lè gen plizyè siy nan menm kalkil la"; Use = "resi, bidjè, rabè, pri an gwoup, egzamen"; ExampleA = "6 + 3 × 4 = 18"; ExampleB = "(6 + 3) × 4 = 36"; Check = "mete parantèz kote sa nesesè epi relire sa chak etap vle di" },
    [pscustomobject]@{ Category = "kalkil_bazik"; Title = "Fraksyon debaz"; Concept = "konprann pati nan yon antye, konpare fraksyon, epi ajoute fraksyon senp"; Use = "pen, tè, mezi manje, pati lajan, travay pataje"; ExampleA = "1/2 + 1/4 = 3/4"; ExampleB = "2/3 pi gwo pase 1/3"; Check = "desine antye a oswa mete fraksyon yo sou menm denominatè" },
    [pscustomobject]@{ Category = "kalkil_bazik"; Title = "Desimal ak lajan"; Concept = "li nonb ki gen vigil oswa pwen desimal epi sèvi avè yo nan pri"; Use = "lajan, pwa, mezi, resi, pri gaz, balans"; ExampleA = "12.50 + 7.25 = 19.75"; ExampleB = "35.00 - 12.75 = 22.25"; Check = "aliyen plas desimal yo epi verifye kantite chif apre pwen an" },
    [pscustomobject]@{ Category = "kalkil_bazik"; Title = "Pousantaj ak rabè"; Concept = "konprann pousantaj kòm pati sou san epi kalkile ogmantasyon oswa rabè"; Use = "rabè boutik, taks, enterè, nòt lekòl, ogmantasyon pri"; ExampleA = "10 pousan nan 500 se 50"; ExampleB = "25 pousan nan 800 se 200"; Check = "konvèti pousantaj la an fraksyon sou san epi miltipliye" },
    [pscustomobject]@{ Category = "kalkil_bazik"; Title = "Kalkil lajan ak chanj"; Concept = "kalkile total, kantite lajan ki peye, ak chanj ki dwe retounen"; Use = "mache, boutik, transpò, sèvis, ti biznis"; ExampleA = "si total la se 375 epi kliyan bay 500, chanj lan se 125"; ExampleB = "3 bagay a 75 bay 225"; Check = "ajoute chanj lan ak total la pou wè si li egal ak lajan yo bay la" },
    [pscustomobject]@{ Category = "kalkil_bazik"; Title = "Tan, orè, ak dire"; Concept = "kalkile lè kòmansman, lè fen, ak konbyen tan yon aktivite dire"; Use = "lekòl, randevou, vwayaj, travay, medikaman"; ExampleA = "8:15 rive 10:00 se 1 èdtan 45 minit"; ExampleB = "3 jou apre lendi se jedi"; Check = "separe èdtan ak minit, epi konte sou liy tan an" },
    [pscustomobject]@{ Category = "lojik_matematik"; Title = "Vre, fo, ak rezon"; Concept = "distenge deklarasyon ki ka verifye ak pawòl ki se opinyon"; Use = "deba, egzamen, nouvèl, fanmi, reyinyon"; ExampleA = "si tout elèv yo la, pa gen absan"; ExampleB = "si gen yon sèl absan, fraz tout elèv yo la a fo"; Check = "chèche prèv oswa kont-egzanp ki montre fraz la pa kenbe" },
    [pscustomobject]@{ Category = "lojik_matematik"; Title = "Si alò nan rezònman"; Concept = "konprann relasyon ant kondisyon ak konklizyon"; Use = "règ lekòl, kontra, plan travay, pwosedi, sekirite"; ExampleA = "si lapli tonbe, lakou a ka mouye"; ExampleB = "si bòdwo a peye, sèvis la dwe make kòm regle"; Check = "mande si kondisyon an ase pou konklizyon an oswa si gen lòt bagay ki nesesè" },
    [pscustomobject]@{ Category = "lojik_matematik"; Title = "Tout, kèk, ak pa gen"; Concept = "konprann kantite lojik nan fraz jeneral"; Use = "règleman, estatistik, rechèch, obsèvasyon, klasman"; ExampleA = "tout kare gen kat kote"; ExampleB = "kèk rektang se kare, men tout rektang pa kare"; Check = "chèche yon egzanp ki antre oswa yon kont-egzanp ki kraze fraz la" },
    [pscustomobject]@{ Category = "lojik_matematik"; Title = "Ansanm ak klasman"; Concept = "mete bagay ki gen menm pwopriyete ansanm epi separe sa ki pa menm"; Use = "envantè, lis elèv, pwodwi, dokiman, done"; ExampleA = "ansanm nonb pè yo gen 2, 4, 6, 8"; ExampleB = "12 antre nan ansanm nonb pè ak ansanm miltip 3"; Check = "verifye règ antre nan ansanm lan pou chak bagay" },
    [pscustomobject]@{ Category = "lojik_matematik"; Title = "Sekans ak modèl"; Concept = "rekonèt règ ki fè yon seri nonb oswa fòm kontinye"; Use = "kalandriye, plan ekonomi, konstriksyon, mizik, aprantisaj"; ExampleA = "2, 4, 6, 8 kontinye ak 10"; ExampleB = "3, 6, 12, 24 kontinye ak 48"; Check = "esplike règ la ak pawòl avan ou ajoute pwochen tèm nan" },
    [pscustomobject]@{ Category = "lojik_matematik"; Title = "Tab verite senp"; Concept = "gade kijan de kondisyon ka mete ansanm pou bay yon rezilta"; Use = "règ aksè, desizyon, alèt, sekirite, lojisyèl"; ExampleA = "si gen kat epi modpas bon, pòt la louvri"; ExampleB = "si youn nan kondisyon yo manke, pòt la pa louvri"; Check = "teste tout ka posib yo youn apre lòt" },
    [pscustomobject]@{ Category = "lojik_matematik"; Title = "Kont-egzanp"; Concept = "jwenn yon sèl egzanp ki montre yon fraz jeneral pa vre"; Use = "deba, matematik, syans, pwovèb, règleman"; ExampleA = "fraz tout nonb enpè fini ak 5 fo, paske 7 enpè"; ExampleB = "fraz tout zwazo vole fo, paske gen zwazo ki pa vole"; Check = "mande si gen omwen yon ka ki pa suiv fraz la" },
    [pscustomobject]@{ Category = "lojik_matematik"; Title = "Prèv pa etap"; Concept = "bati yon konklizyon ak etap ki klè, pa ak sote lide"; Use = "egzamen, rapò, diskisyon, rechèch, desizyon"; ExampleA = "si A egal B, epi B egal C, alò A egal C"; ExampleB = "si 2 + 3 = 5, epi 5 + 4 = 9, rezilta total la se 9"; Check = "chak etap dwe soti nan etap anvan an oswa nan yon règ ki deja klè" },
    [pscustomobject]@{ Category = "lojik_matematik"; Title = "Pwobabilite debaz"; Concept = "pale sou chans yon evènman rive san fè garanti"; Use = "jwèt, move tan, risk, sante, planifikasyon"; ExampleA = "si gen 1 boul wouj nan 4 boul, chans wouj la se 1/4"; ExampleB = "si pyès la jis, chans fas se 1/2"; Check = "konte ka ki mache yo epi divize pa tout ka posib yo" },
    [pscustomobject]@{ Category = "matematik_pratik"; Title = "Mezi longè"; Concept = "mezire distans, wotè, lajè, longè, epi chanje inite senp"; Use = "konstriksyon, rad, mèb, tè, wout"; ExampleA = "100 santimèt egal 1 mèt"; ExampleB = "3 mèt 50 santimèt se 350 santimèt"; Check = "verifye inite yo avan ou fè adisyon oswa konparezon" },
    [pscustomobject]@{ Category = "matematik_pratik"; Title = "Pwa ak volim"; Concept = "mezire bagay ki lou, bagay likid, ak kantite ki antre nan yon veso"; Use = "kwizin, mache, medikaman, agrikilti, depo"; ExampleA = "1 kilogram egal 1,000 gram"; ExampleB = "2 lit plis 500 mililit bay 2.5 lit"; Check = "pa melanje gram ak lit san konprann sa yo mezire" },
    [pscustomobject]@{ Category = "matematik_pratik"; Title = "Perimèt ak zòn"; Concept = "kalkile bò deyò yon fòm ak espas anndan fòm nan"; Use = "tè, chanm, lakou, mozayik, kloti"; ExampleA = "rektang 6 pa 4 gen perimèt 20"; ExampleB = "rektang 6 pa 4 gen zòn 24"; Check = "sonje perimèt se alantou, zòn se sifas anndan" },
    [pscustomobject]@{ Category = "matematik_pratik"; Title = "Pwopòsyon ak resèt"; Concept = "kenbe menm rapò lè kantite a ogmante oswa diminye"; Use = "kwizin, siman, medikaman, manje bèt, melanj"; ExampleA = "si 2 tas diri sèvi 4 moun, 4 tas sèvi 8 moun"; ExampleB = "si 1 mezi siman pran 3 mezi sab, 2 mezi siman pran 6 mezi sab"; Check = "miltipliye tout pati yo pa menm kantite" },
    [pscustomobject]@{ Category = "matematik_pratik"; Title = "Mwayèn ak estatistik senp"; Concept = "jwenn yon valè ki reprezante plizyè kantite"; Use = "nòt lekòl, lavant, tan vwayaj, rekòt, depans"; ExampleA = "mwayèn 10, 12, 14 se 12"; ExampleB = "mwayèn 5, 5, 20 se 10"; Check = "ajoute tout valè yo epi divize pa kantite valè yo" },
    [pscustomobject]@{ Category = "matematik_pratik"; Title = "Tablo ak grafik senp"; Concept = "mete done nan ranje, kolòn, oswa desen pou moun konprann pi vit"; Use = "rapò lekòl, lavant, sante, bidjè, prezans"; ExampleA = "si lendi gen 12 kliyan epi madi gen 18, tablo a montre ogmantasyon 6"; ExampleB = "grafik ba ka konpare lavant chak jou"; Check = "tit, inite, ak etikèt yo dwe klè" },
    [pscustomobject]@{ Category = "matematik_pratik"; Title = "Enterè senp ak ekonomi"; Concept = "kalkile lajan ki ajoute sou yon montan dapre pousantaj ak tan"; Use = "ekonomi, prè, koperativ, ti biznis, dèt"; ExampleA = "10 pousan sou 1,000 bay 100"; ExampleB = "5 pousan sou 2,000 bay 100"; Check = "pa konfonn montan orijinal ak montan apre enterè" },
    [pscustomobject]@{ Category = "matematik_pratik"; Title = "Bidjè fanmi"; Concept = "rann revni, depans, ekonomi, ak priyorite yo klè"; Use = "kay, lekòl, manje, transpò, lwaye, ijans"; ExampleA = "si revni an se 10,000 epi depans se 8,500, rès la se 1,500"; ExampleB = "si lwaye pran 3,000 sou 10,000, li pran 30 pousan"; Check = "mete tout depans piti yo tou, paske yo ka vin gwo ansanm" },
    [pscustomobject]@{ Category = "matematik_pratik"; Title = "Distans, vitès, ak tan"; Concept = "konprann relasyon ant distans, vitès, ak dire vwayaj"; Use = "vwayaj, transpò, livrezon, wout, planifikasyon"; ExampleA = "si ou fè 60 kilomèt nan 2 èdtan, vitès mwayèn nan se 30 kilomèt pa èdtan"; ExampleB = "si wout la 90 kilomèt epi vitès la 45 kilomèt pa èdtan, tan an se 2 èdtan"; Check = "verifye inite yo: kilomèt, èdtan, minit, oswa mèt" }
)

$Angles = @(
    [pscustomobject]@{ Name = "etap_pa_etap"; Label = "etap pa etap"; Rule = "bay chak etap dousman, ak rezon ki fè etap la la" },
    [pscustomobject]@{ Name = "egzanp_lavi_chak_jou"; Label = "egzanp lavi chak jou"; Rule = "mete kalkil la nan mache, lekòl, kay, travay, ak ti biznis" },
    [pscustomobject]@{ Name = "ere_komen_verifikasyon"; Label = "erè komen ak verifikasyon"; Rule = "montre move chemen moun pran souvan epi kijan pou tcheke repons lan" },
    [pscustomobject]@{ Name = "egzesis_ak_rezonnman"; Label = "egzèsis ak rezònman"; Rule = "bay egzèsis, kesyon, ak fason pou esplike rezilta a ak pawòl" }
)

function New-MathDocument {
    param(
        [object]$Topic,
        [object]$Angle,
        [int]$Index
    )

    $title = "$($Topic.Title) - $($Angle.Label)"
    $keywords = @(
        "matematik",
        "kalkil",
        "lojik",
        "rezònman",
        "egzanp",
        "etap",
        "verifikasyon",
        "erè komen",
        "kreyòl",
        "Ayiti",
        "aprantisaj",
        "modèl lang"
    )
    $subtopics = @(
        "Definisyon ak sans sijè a",
        "Egzanp chif ak etap solisyon",
        "Sitiyasyon kote kalkil la itil ann Ayiti",
        "Erè moun fè souvan",
        "Fason pou verifye repons lan",
        "Kesyon pou fè elèv esplike rezònman an",
        "Lang kreyòl pou pale matematik san wont",
        "Egzèsis kout pou pratik"
    )

    $bodyParagraphs = @(
@"
$($Topic.Title) se yon pati enpòtan nan aprantisaj matematik paske li ede moun mete lòd nan kantite, relasyon, mezi, oswa desizyon. Nan sijè sa a, lide prensipal la se $($Topic.Concept). Lè yon moun konprann lide sa a nan lang kreyòl, li pa sèlman aprann fè yon operasyon; li aprann esplike sa operasyon an vle di, ki lè pou sèvi avè l, epi ki jan pou tcheke si repons lan fè sans. Sa enpòtan pou lekòl, mache, fanmi, travay, ak tout kote moun pran desizyon ak chif.
"@,
@"
Pou sèvi ak sijè a byen, fòk moun pa sote etap yo. Premye etap la se li kesyon an dousman. Dezyèm etap la se idantifye kantite yo. Twazyèm etap la se chwazi operasyon oswa règ ki mache ak sitiyasyon an. Katriyèm etap la se fè kalkil la. Senkyèm etap la se verifye repons lan. Metòd sa a sanble senp, men li ede evite anpil erè. Nan yon pwoblèm matematik, repons lan pa dwe tonbe tankou devinèt; li dwe soti nan etap ki klè.
"@,
@"
Ann pran premye egzanp lan: $($Topic.ExampleA). Egzanp sa a montre kijan règ la antre nan chif. Si yon elèv ap suiv li, li dwe kapab di ki kantite ki antre nan kalkil la, ki siy ki sèvi, epi poukisa rezilta a mache. Si li pa ka esplike sa ak pawòl, li ka rive jwenn bon chif la pa chans, men li poko metrize lide a. Matematik solid mande chif ak pawòl mache ansanm.
"@,
@"
Dezyèm egzanp lan se: $($Topic.ExampleB). Egzanp sa a pèmèt nou wè menm prensip la nan yon lòt fòm. Lè de egzanp diferan bay menm kalite rezònman, elèv la kòmanse konprann modèl la. Se la matematik vin pi fasil: moun pa bezwen aprann chak pwoblèm pa kè; yo aprann rekonèt estrikti ki dèyè pwoblèm yo. Sa ede yo fè fas ak nouvo kesyon san panik.
"@,
@"
Nan lavi chak jou, sijè sa a itil nan $($Topic.Use). Yon machann ka bezwen kalkile total ak chanj. Yon paran ka bezwen gade depans lekòl ak manje. Yon elèv ka bezwen konprann nòt li. Yon bòs ka bezwen mezire materyèl. Yon ajan sante ka bezwen respekte lè, kantite, oswa pousantaj. Lè matematik la soti nan lavi moun, li vin mwens frèt. Li vin tounen zouti pou pran pi bon desizyon.
"@,
@"
Erè komen yo souvan soti nan prese, move lekti, oswa konfizyon sou inite. Gen moun ki pran tout chif ki nan kesyon an epi yo fè yon operasyon san yo pa mande sa kesyon an vle. Gen moun ki bliye plas chif yo. Gen moun ki melanje goud, pyas, kilogram, gram, èdtan, minit, mèt, ak santimèt. Gen moun ki jwenn yon repons ki pa fè sans, men yo pa retounen verifye. Pou sijè sa a, verifikasyon prensipal la se: $($Topic.Check).
"@,
@"
Pou verifye yon repons, moun dwe mande twa kesyon. Premye kesyon an: èske repons lan gen bon inite? Dezyèm kesyon an: èske repons lan twò gwo oswa twò piti pou sitiyasyon an? Twazyèm kesyon an: èske gen yon lòt fason pou rive sou menm rezilta a? Pa egzanp, apre yon adisyon, moun ka fè soustraksyon pou tcheke. Apre yon divizyon, moun ka miltipliye. Apre yon pousantaj, moun ka fè estimasyon pou wè si rezilta a rezonab.
"@,
@"
Pou ansèyman, pi bon fason an se mande elèv la pale. Li ka di: mwen konnen sa yo mande a; mwen konnen kantite yo; mwen chwazi operasyon sa a paske; mwen fè premye etap la; mwen verifye konsa. Lè elèv la pale, pwofesè a ka wè kote li konprann ak kote li konfonn. Sa pi bon pase sèlman mande repons final la. Yon repons final ka kache erè; yon eksplikasyon montre chemen panse a.
"@,
@"
$($Angle.Rule). Nan dokiman sa a, varyasyon an mete aksan sou $($Angle.Label). Sa vle di egzanp yo dwe rete klè, men yo dwe montre tou fason diferan moun ka bezwen menm sijè a. Yon timoun ka bezwen imaj. Yon machann ka bezwen vitès. Yon teknisyen ka bezwen presizyon. Yon fanmi ka bezwen konprann depans. Yon modèl lang ki bon dwe kapab chanje nivo esplikasyon an san li pa pèdi verite matematik la.
"@,
@"
Egzèsis 1: fè yon pwoblèm ki sanble ak premye egzanp lan, men chanje kantite yo. Apre sa, esplike chak etap. Egzèsis 2: fè yon pwoblèm ki soti nan lavi lakay oswa nan mache. Egzèsis 3: bay yon repons ki sanble posib men ki pa bon, epi mande moun nan jwenn erè a. Egzèsis 4: mande moun nan tcheke repons lan ak yon lòt metòd. Egzèsis sa yo fè aprantisaj la pi solid.
"@,
@"
Gen yon diferans ant konnen règ la ak sèvi ak règ la ak bon jijman. Yon moun ka konnen miltiplikasyon, men li ka pa konnen lè miltiplikasyon pi bon pase adisyon. Yon moun ka konnen pousantaj, men li ka pa wè si pousantaj la ap sèvi pou rabè oswa ogmantasyon. Yon moun ka konnen mwayèn, men li ka pa konprann lè yon gwo valè ka rale mwayèn nan lwen reyalite. Se poutèt sa matematik bezwen lojik.
"@,
@"
Lojik matematik ede moun pa pran chemen kout ki twonpe. Li mande: ki sa ki bay? ki sa yo mande? ki relasyon ki genyen? ki kondisyon ki dwe respekte? ki prèv ki montre repons lan bon? Lè moun poze kesyon sa yo, yo vin pi vijilan devan fo kalkil, fo pwomès, move rabè, enterè ki pa klè, oswa estatistik ki sèvi pou fè moun kwè sa ki pa vre. Matematik vin yon zouti pwoteksyon.
"@,
@"
Yon bon esplikasyon matematik dwe sèvi ak plis pase yon sèl fòm. Li ka sèvi ak chif, fraz, desen, tablo, liy tan, oswa egzanp bagay moun ka manyen. Pou $($Topic.Title), pwofesè a ka mande elèv la fè yon ti istwa ak kalkil la. Li ka mande: ki moun ki nan istwa a, ki sa yo genyen, ki sa ki chanje, epi ki rezilta yo bezwen? Lè yon kalkil antre nan yon istwa, elèv la wè si operasyon an mache ak reyalite a. Si istwa a pale de pataj, divizyon ka parèt. Si li pale de mete ansanm, adisyon ka parèt. Si li pale de gwoup menm gwosè, miltiplikasyon ka parèt.
"@,
@"
Nan yon ti biznis oswa nan yon fanmi, move kalkil ka bay tansyon. Yon chanj ki pa bon ka fè kliyan ak machann fache. Yon mezi ki pa bon ka fè materyèl gaspiye. Yon pousantaj ki mal konprann ka fè moun kwè yo fè benefis pandan yo pèdi lajan. Se poutèt sa matematik pa dwe parèt tankou yon jwèt lekòl sèlman. Li dwe montre kijan pou pwoteje travay, lajan, tan, ak konfyans. Yon moun ki verifye repons li pa fè sa paske li pè; li fè sa paske li respekte konsekans chif yo.
"@,
@"
Lè modèl lang lan ap reponn kesyon matematik, li dwe evite bay repons final la twò vit. Li dwe montre etap yo, eksplike poukisa li chwazi chak operasyon, epi envite moun nan verifye. Si kesyon an pa klè, li dwe mande plis detay olye li devine. Si gen inite ki manke, li dwe di sa. Si gen plizyè chemen posib, li dwe chwazi youn epi montre kijan lòt la ta ka sèvi pou tcheke. Se konsa repons lan vin itil pou aprantisaj, pa sèlman pou jwenn yon chif.
"@,
@"
Nan kreyòl ayisyen, matematik ka pale ak presizyon. Nou ka di ajoute, retire, pataje, gwoupe, konpare, mezire, estime, verifye, chèche mwayèn, kalkile pousantaj, jwenn diferans, jwenn total, jwenn rès, jwenn rapò. Mo sa yo gen fòs paske yo soti nan aksyon moun deja konnen. Lè ansèyman sèvi ak mo sa yo byen, elèv yo pa oblije santi matematik se yon lang etranje. Yo ka antre nan rezònman an ak pwòp lang yo.
"@,
@"
Pou fini, $($Topic.Title) dwe sèvi pou ogmante konfyans, pa pou fè moun wont. Lè yon moun fè erè, sa pa vle di li pa entèlijan. Sa ka vle di li sote yon etap, li pa konprann inite a, oswa li pa tcheke repons lan. Bon aprantisaj la bay moun dwa pou yo korije. Li montre chemen an, li bay egzanp, li mande esplikasyon, epi li verifye avèk respè. Se konsa matematik vin yon zouti libète nan lavi chak jou.
"@
    )

    $body = (($bodyParagraphs | ForEach-Object { Clean-Paragraph $_ }) -join "`n`n")
    return @"
# $title

## Metadone

- Sous: Koleksyon Antwanèt
- Kalite dokiman: matematik, lojik, ak kalkil
- Lang: kreyòl ayisyen
- Sijè prensipal: $($Topic.Title)
- Rejis: pedagojik, klè, etap pa etap
- Itilizasyon: done ekriti pou modèl lang

## Rezime

Dokiman sa a esplike $($Topic.Title) ak anpil egzanp, etap kalkil, erè komen, fason pou verifye repons, ak sitiyasyon pratik. Li fèt pou ede modèl lang lan pale matematik an kreyòl ayisyen san konfizyon, san sote etap, epi ak respè pou moun k ap aprann.

## Mo Kle

$(New-Bullets $keywords)

## Sou-sijè

$(New-Bullets $subtopics)

## Atik

$body
"@
}

$Written = New-Object System.Collections.Generic.List[object]
$Issues = New-Object System.Collections.Generic.List[string]
$counter = 1

foreach ($topic in $Topics) {
    $dir = Join-Path $Base $topic.Category
    New-Item -ItemType Directory -Force -Path $dir | Out-Null
    foreach ($angle in $Angles) {
        $text = New-MathDocument -Topic $topic -Angle $angle -Index $counter
        $slug = Convert-ToSlug "$($topic.Title) $($angle.Name)"
        $fileName = "matematik_{0:000}_$slug.md" -f $counter
        $path = Join-Path $dir $fileName
        try {
            Test-Document -Text $text -Name $fileName
            [System.IO.File]::WriteAllText($path, $text, $Utf8)
            $Written.Add([pscustomobject]@{ Kalite = $topic.Category; Fichye = "$($topic.Category)/$fileName"; Mo = $WordRegex.Matches($text).Count }) | Out-Null
        } catch {
            $Issues.Add($_.Exception.Message) | Out-Null
        }
        $counter++
    }
}

$IndexLines = New-Object System.Collections.Generic.List[string]
$IndexLines.Add("# Endèks Matematik Lojik Ak Kalkil") | Out-Null
$IndexLines.Add("") | Out-Null
$IndexLines.Add("Branch sa a rasanble fichye matematik, lojik matematik, kalkil bazik, egzanp etap pa etap, erè komen, ak verifikasyon repons.") | Out-Null
$IndexLines.Add("") | Out-Null
$IndexLines.Add("- Sous: Koleksyon Antwanèt") | Out-Null
$IndexLines.Add("- Lang: kreyòl ayisyen") | Out-Null
$IndexLines.Add("- Fichye kalkil bazik: $(($Written | Where-Object { $_.Kalite -eq 'kalkil_bazik' }).Count)") | Out-Null
$IndexLines.Add("- Fichye lojik matematik: $(($Written | Where-Object { $_.Kalite -eq 'lojik_matematik' }).Count)") | Out-Null
$IndexLines.Add("- Fichye matematik pratik: $(($Written | Where-Object { $_.Kalite -eq 'matematik_pratik' }).Count)") | Out-Null
$IndexLines.Add("- Total fichye: $($Written.Count)") | Out-Null
$IndexLines.Add("") | Out-Null
$IndexLines.Add("| Kalite | Fichye | Mo |") | Out-Null
$IndexLines.Add("|---|---|---:|") | Out-Null
foreach ($row in $Written) {
    $IndexLines.Add("| $($row.Kalite) | $($row.Fichye) | $($row.Mo) |") | Out-Null
}
[System.IO.File]::WriteAllText($IndexPath, ($IndexLines -join [Environment]::NewLine) + [Environment]::NewLine, $Utf8)

[pscustomobject]@{
    FichyeEkri = $Written.Count
    KalkilBazik = ($Written | Where-Object { $_.Kalite -eq "kalkil_bazik" }).Count
    LojikMatematik = ($Written | Where-Object { $_.Kalite -eq "lojik_matematik" }).Count
    MatematikPratik = ($Written | Where-Object { $_.Kalite -eq "matematik_pratik" }).Count
    Pwoblem = $Issues.Count
    PiKout = (($Written | Measure-Object -Property Mo -Minimum).Minimum)
    PiLong = (($Written | Measure-Object -Property Mo -Maximum).Maximum)
}

if ($Issues.Count -gt 0) {
    $Issues | Select-Object -First 50
    exit 1
}
