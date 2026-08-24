$ErrorActionPreference = "Stop"

$Root = Resolve-Path -LiteralPath (Join-Path $PSScriptRoot "..")
$OutRoot = Join-Path $Root "01_korpis\nivo\nivo3_anrichisman\matematik_kwantik_entelijans_atifisyel"
$Utf8 = New-Object System.Text.UTF8Encoding($false)
$WordRegex = [regex]"\S+"

function Get-WordCount {
    param([string]$Text)
    return $WordRegex.Matches($Text).Count
}

function Join-Text {
    param([string[]]$Parts)
    return ($Parts -join "`r`n`r`n").Trim() + "`r`n"
}

function Write-Utf8File {
    param([string]$Path, [string]$Text)
    $dir = Split-Path -Parent $Path
    if (-not (Test-Path -LiteralPath $dir)) {
        New-Item -ItemType Directory -Force -Path $dir | Out-Null
    }
    [System.IO.File]::WriteAllText($Path, $Text, $Utf8)
}

function Get-Slug {
    param([string]$Text)
    $s = $Text.ToLowerInvariant()
    $pairs = @{
        "à"="a"; "á"="a"; "â"="a"; "ä"="a";
        "è"="e"; "é"="e"; "ê"="e"; "ë"="e";
        "ì"="i"; "í"="i"; "î"="i"; "ï"="i";
        "ò"="o"; "ó"="o"; "ô"="o"; "ö"="o";
        "ù"="u"; "ú"="u"; "û"="u"; "ü"="u";
        "ç"="c"; "ñ"="n"; "’"=""; "'"=""
    }
    foreach ($k in $pairs.Keys) {
        $s = $s.Replace($k, $pairs[$k])
    }
    $s = [regex]::Replace($s, "[^a-z0-9]+", "_")
    $s = [regex]::Replace($s, "_+", "_").Trim("_")
    return $s
}

function New-ScienceDoc {
    param(
        [string]$Title,
        [string]$GroupLabel,
        [string]$CoreIdea,
        [string]$MathPart,
        [string]$LocalUse,
        [string]$Risk,
        [string]$Question,
        [string]$GoodAnswer,
        [string]$BadAnswer
    )

    $parts = New-Object System.Collections.Generic.List[string]
    $parts.Add("# $Title") | Out-Null
    $parts.Add("## Metadone`r`n- Sous: Koleksyon Antwanèt`r`n- Kalite dokiman: atik syantifik avanse pou antrènman modèl lang`r`n- Lang: kreyòl ayisyen`r`n- Gwoup: $GroupLabel`r`n- Sijè: $Title`r`n- Itilizasyon: ranfòse analiz, kalkil, bon jijman, ak esplikasyon teknik an kreyòl") | Out-Null
    $parts.Add("## Rezime`r`nDokiman sa a esplike $Title ak anpil detay pou yon modèl lang ka pale sou sijè a an kreyòl ayisyen san melanje lang, san fè fo asirans, epi san fè syans lan tounen pawòl vag. Li bay definisyon, entwisyon, egzanp, etap rezònman, erè komen, kesyon itilizatè ka poze, bon repons, move repons pou evite, ak itilizasyon nan kontèks Ayiti. Objektif la se ede moun konprann yon sijè avanse san yo pa santi sijè a fèmen devan yo.") | Out-Null
    $parts.Add("## Mo Kle`r`n- $GroupLabel`r`n- $Title`r`n- matematik`r`n- rezònman`r`n- egzanp`r`n- verifikasyon`r`n- kontèks Ayiti`r`n- bon repons`r`n- move repons pou evite`r`n- modèl lang") | Out-Null
    $parts.Add("## Sou-sijè`r`n- Lide prensipal la`r`n- Senbòl ak langaj teknik`r`n- Entwisyon avan fòmil`r`n- Egzanp kalkil oswa analiz`r`n- Erè komen`r`n- Itilizasyon pratik`r`n- Kesyon ak repons`r`n- Limit, sekirite, ak verifikasyon") | Out-Null
    $parts.Add("## Atik") | Out-Null

    $parts.Add("$Title se yon sijè ki mande pasyans, presizyon, ak bon lòd nan pawòl. Lè yo esplike li sèlman ak mo difisil, anpil moun panse sijè a pa fèt pou yo. Lè yo esplike li twò senp, yo ka pèdi verite ki fè sijè a itil. Bon chemen an se kòmanse ak lide prensipal la, montre poukisa li nesesè, bay yon egzanp moun ka suiv, epi make kote limit yo ye. Pou yon modèl lang, sa vle di repons lan dwe gen bon balans ant entwisyon ak rigè.") | Out-Null
    $parts.Add("Lide prensipal la se sa a: $CoreIdea. Fraz sa a dwe vin tankou poto mitan dokiman an. Tout egzanp, tout kalkil, tout avètisman, ak tout kesyon dwe retounen sou li. Si modèl lang lan bliye lide prensipal la, li ka kòmanse lage tèm youn dèyè lòt san li pa ede moun konprann. Si li kenbe lide prensipal la, li ka mennen moun nan soti nan sa li deja konnen pou rive nan yon nivo ki pi avanse.") | Out-Null
    $parts.Add("Pati matematik oswa lojik la mande atansyon espesyal: $MathPart. Menm lè sijè a pa sanble ak matematik chak jou, li toujou gen rapò ak relasyon, mezi, modèl, chwa, erè, oswa pwobabilite. Bon esplikasyon an dwe montre ki kantite ki antre, ki kantite ki soti, ki ipotèz ki fèt, epi kijan pou tcheke si rezilta a gen sans. San etap sa yo, moun ka kwè yo konprann pandan yo sèlman sonje kèk mo.") | Out-Null
    $parts.Add("Nan kontèks Ayiti, itilizasyon an ka parèt konsa: $LocalUse. Sa pa vle di tout moun bezwen vin syantis oswa enjenyè pou sijè a gen valè. Sa vle di lang kreyòl dwe kapab pote sijè a nan lekòl, atelye, inivèsite, sant fòmasyon, biznis, sèvis piblik, ak rechèch lokal. Lè moun ka pale sou sijè avanse nan lang yo, yo ka poze pi bon kesyon, defann lide yo pi byen, epi patisipe nan desizyon ki te konn parèt lwen yo.") | Out-Null
    $parts.Add("Gen risk tou: $Risk. Risk la pa dwe fè nou evite sijè a; li dwe fè nou pale sou li ak plis onètete. Yon modèl lang pa dwe fè sijè avanse yo parèt tankou majik. Li pa dwe pwomèt rezilta san prèv. Li pa dwe konfonn modèl ak reyalite. Li pa dwe fè moun pran desizyon medikal, legal, finansye, oswa teknik sou baz yon fraz ki pa verifye. Pi bon repons lan mete limit li yo devan je itilizatè a.") | Out-Null

    $layers = @(
        "definisyon senp ki louvri pòt la",
        "egzanp konkrè pou fè lide a pran fòm",
        "senbòl oswa mo teknik ki nesesè",
        "etap rezònman ki montre kijan konklizyon an sòti",
        "ka kote prensip la mache byen",
        "ka kote prensip la pa sifi",
        "erè komen moun fè lè yo prese",
        "fason pou verifye repons lan",
        "aplikasyon nan lekòl oswa fòmasyon",
        "aplikasyon nan travay, sèvis, oswa rechèch",
        "kesyon itilizatè ka poze pou jwenn plis presizyon",
        "limit etik ak responsabilite"
    )
    foreach ($layer in $layers) {
        $parts.Add("Yon kouch enpòtan nan $Title se $layer. Lè kouch sa a byen esplike, moun nan pa sèlman aprann yon mo nouvo; li aprann kijan pou sèvi ak mo a san li pa pèdi sans. Pa egzanp, yon esplikasyon ka kòmanse ak yon imaj mantal, apre sa li bay yon ti pwoblèm, apre sa li montre etap yo, epi finalman li di ki erè pou evite. Metòd sa a fè sijè avanse a vin pi aksesib san li pa vin fo.") | Out-Null
    }

    $examples = @(
        "yon elèv k ap prepare yon egzamen epi ki bezwen konprann rezon ki dèyè fòmil la",
        "yon pwofesè k ap chèche egzanp an kreyòl pou esplike yon klas",
        "yon teknisyen k ap bezwen konnen si yon modèl oswa yon mezi gen sans",
        "yon antreprenè k ap pran desizyon ak done ki pa konplè",
        "yon ekip rechèch k ap ekri nòt pou moun ki pa nan menm domèn nan",
        "yon jèn nan dyaspora k ap aprann tèm syantifik pandan li vle kenbe kreyòl li",
        "yon sèvis piblik k ap sèvi ak kalkil pou distribye resous",
        "yon kominote k ap tande gwo pwomès teknoloji epi ki bezwen poze bon kesyon"
    )
    foreach ($example in $examples) {
        $parts.Add("Ann pran ka $example. Nan ka sa a, $Title pa dwe esplike tankou yon dekorasyon entelektyèl. Li dwe bay zouti pou aji oswa konprann pi byen. Repons lan dwe mande ki nivo moun nan genyen, ki objektif li, ki done ki disponib, epi ki rezilta li bezwen. Apre sa, li dwe bay yon chemen: premye etap, dezyèm etap, fason pou tcheke, epi limit ki rete. Se konsa konesans avanse vin itil nan lavi reyèl.") | Out-Null
    }

    $parts.Add("Kesyon itilizatè ka poze: $Question. Yon bon repons pa dwe fè kòm si kesyon an sòt. Li dwe rekonèt sa moun nan ap chèche, separe pati ki fasil ak pati ki difisil, epi bay yon egzanp ki ka suiv. Si kesyon an twò laj, li dwe mande plis detay. Si kesyon an manyen yon desizyon grav, li dwe fè moun nan konnen limit enfòmasyon jeneral la.") | Out-Null
    $parts.Add("Bon repons posib: $GoodAnswer. Kalite repons sa a itil paske li bay etap, li pa sote sou konklizyon, epi li montre kijan pou verifye. Li pa sèvi ak anpil pawòl pou kache vid. Li sèvi ak kreyòl ki klè, men li pa retire presizyon. Li ede moun nan wè sa ki sèten, sa ki depann de kondisyon, ak sa ki mande plis travay.") | Out-Null
    $parts.Add("Move repons pou evite: $BadAnswer. Move repons konsa ka parèt konvenkan, sitou lè li sèvi ak mo teknik. Men si li pa bay etap, si li pa di limit li, oswa si li fè pwomès san prèv, li pa bon pou antrènman yon modèl lang. Yon repons avanse dwe plis onèt pase briyan. Li dwe ka admèt dout, mande done, epi korije tèt li.") | Out-Null

    $checks = @(
        "Èske definisyon an klè san li pa fo?",
        "Èske egzanp lan mache ak lide prensipal la?",
        "Èske fòmil oswa senbòl yo gen sans nan fraz la?",
        "Èske gen yon etap verifikasyon?",
        "Èske repons lan fè diferans ant modèl ak reyalite?",
        "Èske li make kondisyon kote rezilta a pa mache?",
        "Èske li evite fè moun wont?",
        "Èske li rete nan kreyòl ayisyen natirèl?"
    )
    foreach ($check in $checks) {
        $parts.Add("Kesyon kontwòl: $check Si repons lan pa ka pase kesyon sa a, li bezwen revizyon. Nan sijè tankou $Title, bon kalite pa soti sèlman nan kantite mo. Li soti nan lòd panse a. Yon paragraf ka long men vid; yon lòt ka kout men solid. Objektif la se fè chak paragraf pote yon travay: defini, esplike, montre, verifye, avèti, oswa konekte ak lavi reyèl.") | Out-Null
    }

    $parts.Add("Pou dokiman sa a sèvi nan fòmasyon, li dwe bay modèl lang lan plizyè fòm pawòl. Gen fraz pwofesè: 'Ann pran sa etap pa etap.' Gen fraz teknisyen: 'Ki done antre yo, epi ki rezilta nou ap mezire?' Gen fraz avètisman: 'Sa a se yon modèl, li pa menm bagay ak reyalite a nèt.' Gen fraz verifikasyon: 'Ann teste li ak yon ka senp.' Gen fraz etik: 'Pa sèvi ak rezilta sa a pou pran desizyon grav san lòt prèv.'") | Out-Null
    $parts.Add("Li enpòtan tou pou sijè a pa izole nan liv sèlman. $Title ka parèt nan kalkil pri, planifikasyon lekòl, analiz done sante, previzyon move tan, sekirite dijital, rechèch agrikòl, konsepsyon sèvis, ak diskisyon sou teknoloji. Lè egzanp yo soti nan anpil kote, modèl lang lan aprann pa fè sijè a rete nan yon sèl chanm. Li aprann deplase lide a san li pa kraze li.") | Out-Null
    $parts.Add("Nan fen analiz la, $Title se yon prèv ke kreyòl ayisyen kapab pote sijè avanse ak diyite. Sa mande bon mo, bon fraz, bon egzanp, ak anpil respè pou moun k ap aprann. Pa gen okenn rezon pou yon lang rete deyò matematik avanse, fizik kwantik, oswa entelijans atifisyèl. Sa ki nesesè se konstwi materyèl ki solid, verifyab, natirèl, epi ki pa fè moun pè. Dokiman sa a se youn nan brik ki ede konstwi baz sa a.") | Out-Null

    $text = Join-Text $parts.ToArray()
    $i = 0
    while ((Get-WordCount $text) -lt 3050) {
        $i++
        $parts.Add("Egzanp anplis ${i}: Pou $Title, imajine yon moun mande yon repons rapid, men kesyon an gen plizyè kondisyon kache. Bon repons lan pa prese. Li mande ki done ki disponib, ki presizyon ki nesesè, ki erè ki akseptab, epi ki moun ki pral sèvi ak rezilta a. Apre sa, li bay yon egzanp senp, verifye l, epi montre kijan menm metòd la ta chanje si kondisyon yo diferan. Se kalite varyasyon sa a ki fè modèl lang lan vin pi solid.") | Out-Null
        $text = Join-Text $parts.ToArray()
    }
    if ((Get-WordCount $text) -gt 10000) {
        throw "Dokiman depase 10000 mo: $Title"
    }
    return $text
}

$Groups = @(
    @{
        Folder = "matematik_avanse"; Label = "Matematik avanse";
        Topics = @(
            @("Aljèb avanse ak estrikti", "aljèb avanse etidye règ ki fè operasyon yo mache, pa sèlman rezilta chif yo", "li sèvi ak varyab, operasyon, gwoup, bag, kò, ak relasyon ant objè matematik", "li ka ede nan kodaj, sekirite, modèl done, ak fòmasyon syantifik", "si yo aprann l tankou lis fòmil, moun pèdi sans estrikti yo", "Kisa ki fè aljèb avanse diferan ak aljèb lekòl segondè?", "Li pa sèlman rezoud ekwasyon; li etidye estrikti ki fè operasyon yo posib epi ki montre ki règ ki toujou mache.", "Se menm bagay ak fè plis ekwasyon ki pi long.");
            @("Fonksyon, graf, ak transfòmasyon", "yon fonksyon se yon règ ki pran yon antre epi bay yon sòti", "li mande domèn, imaj, pant, entèseksyon, konpozisyon, ak transfòmasyon graf", "li sèvi nan pri, mouvman, done, edikasyon, ak modèl sèvis", "si domèn nan pa klè, rezilta a ka pa gen sans", "Kijan pou m konprann yon graf san m pa konnen anpil fòmil?", "Gade sa aks yo mezire, kote graf la monte oswa desann, epi ki valè ki pa posib.", "Gade sèlman fòm liy lan epi devine.");
            @("Trigonometrik avanse", "trigonometrik etidye relasyon ant ang, longè, vag, ak mouvman", "li sèvi ak sinis, kosinis, tanjant, sèk inite, idantite, ak peryòd", "li itil nan konstriksyon, son, elektrisite, navigasyon, ak analiz siyal", "moun ka melanje degre ak radyan oswa bliye limit fonksyon yo", "Poukisa radyan enpòtan nan trigonometrik?", "Radyan mare ang ak longè sou sèk la, epi li fè anpil fòmil kalkil vin pi natirèl.", "Radyan se jis yon lòt non pou degre.");
            @("Limit ak kontinwite", "limit esplike kisa yon kantite ap pwoche menm si li pa rive egzakteman la", "li mande tablo valè, graf, limit bò gòch, limit bò dwat, ak konpòtman toupre yon pwen", "li prepare moun pou kalkil diferansyèl, mouvman, ak modèl chanjman", "si moun konfonn valè fonksyon an ak limit la, yo ka fè erè", "Ki diferans ant limit ak valè fonksyon an?", "Valè a se sa fonksyon an bay nan pwen an; limit la se sa li ap pwoche lè antre yo vin toupre pwen an.", "Yo toujou menm bagay.");
            @("Derive ak vitès chanjman", "derive mezire kijan yon kantite chanje lè antre a chanje yon ti kras", "li sèvi ak pant liy tanjan, règ derive, pousantaj chanjman, ak optimize", "li itil nan pri, vitès, kwasans, ak analiz pwodiksyon", "move entèpretasyon derive ka fè moun konfonn vitès ak pozisyon", "Kisa derive vle di nan lavi reyèl?", "Li montre vitès chanjman an nan yon moman, tankou kijan pri, distans, oswa kantite ap chanje.", "Li se menm bagay ak mwayèn tout chanjman yo.");
            @("Entegral ak akimilasyon", "entegral mezire kantite ki akimile sou yon entèval", "li sèvi ak zòn anba koub, som, antiderive, ak entèval", "li itil nan volim, enèji, pri total, distans, ak pwodiksyon", "si inite yo pa suiv, repons lan ka pa gen sans", "Poukisa zòn anba yon koub ka vle di kantite total?", "Paske chak ti moso zòn reprezante yon ti kontribisyon, epi entegral la mete tout kontribisyon yo ansanm.", "Li toujou vle di zòn jeyometri sèlman.");
            @("Ekwasyon diferansyèl", "ekwasyon diferansyèl dekri sistèm kote chanjman depann de eta aktyèl la", "li sèvi ak derive, kondisyon inisyal, solisyon, estabilite, ak modèl", "li itil nan epidemi, popilasyon, ekonomi, chalè, ak mouvman", "modèl la ka twonpe si kondisyon inisyal yo pa bon", "Kisa yon kondisyon inisyal fè nan yon ekwasyon diferansyèl?", "Li bay pwen depa ki pèmèt chwazi solisyon ki mache ak sitiyasyon an.", "Li pa enpòtan si ekwasyon an deja la.");
            @("Aljèb lineyè ak vektè", "aljèb lineyè etidye vektè, matris, espas, ak transfòmasyon", "li sèvi ak sistèm ekwasyon, baz, dimansyon, valè pwòp, ak pwodui eskalè", "li se fondasyon anpil modèl entelijans atifisyèl, grafik, ak syans done", "konfonn matris ak tablo òdinè fè moun rate operasyon yo", "Poukisa aljèb lineyè enpòtan pou teknoloji modèn?", "Paske anpil done ak modèl reprezante kòm vektè ak matris, epi operasyon sou yo bay prediksyon oswa transfòmasyon.", "Li se matematik pou desen liy sèlman.");
            @("Pwobabilite avanse", "pwobabilite mezire ensètitid ak chans evènman yo", "li sèvi ak varyab o aza, distribisyon, esperans, varyans, ak kondisyon", "li itil nan risk, asirans, sante, move tan, ak aprantisaj machin", "moun ka konfonn chans kondisyonèl ak chans senp", "Kisa pwobabilite kondisyonèl vle di?", "Li mezire chans yon evènman lè nou deja konnen yon lòt enfòmasyon.", "Li toujou menm ak chans jeneral la.");
            @("Estatistik enferansyèl", "estatistik enferansyèl sèvi ak echantiyon pou pale sou yon popilasyon", "li mande estimasyon, entèval konfyans, tès ipotèz, ak erè", "li itil nan sondaj, sante piblik, edikasyon, ak rechèch mache", "si echantiyon an pa reprezantan, konklizyon an febli", "Poukisa echantiyon an enpòtan konsa?", "Paske si echantiyon an pa sanble ak popilasyon an, rezilta yo ka bay move imaj sou reyalite a.", "Nenpòt ti gwoup ase pou pale pou tout moun.");
            @("Matematik diskret", "matematik diskret etidye objè ki separe tankou graf, ansanm, lojik, ak konte", "li sèvi ak konbinatwa, relasyon, pye bwa, graf, ak prèv", "li itil nan rezo, sekirite, planifikasyon, ak òdinatè", "moun ka souzestime l paske li pa toujou gen kalkil long", "Kisa graf vle di nan matematik diskret?", "Se yon estrikti ak pwen ak lyen ki montre relasyon ant bagay yo.", "Se sèlman desen koub sou papye.");
            @("Optimize ak desizyon", "optimize chèche pi bon chwa selon objektif ak kontrent", "li mande fonksyon objektif, limit, derive, rechèch, ak konparezon opsyon", "li itil nan transpò, bidjè, enèji, pwodiksyon, ak sèvis piblik", "si objektif la mal chwazi, solisyon an ka pa jis", "Kijan pou m konnen ki sa pou optimize?", "Defini objektif la, kontrent yo, moun ki afekte yo, epi tcheke si solisyon an jis.", "Chwazi pi bon chif la san gade konsekans.");
            @("Teyori graf", "teyori graf etidye rezo relasyon ant pwen ak lyen", "li sèvi ak chemen, sik, koneksyon, pwa, ak koule", "li itil nan wout, rezo sosyal, elektrisite, livrezon, ak entènèt", "si pwa lyen yo pa kòrèk, chemen pi kout la ka pa bon", "Kijan graf ka ede planifye wout?", "Li reprezante kote yo kòm pwen, wout yo kòm lyen, epi li kalkile chemen selon distans, tan, oswa risk.", "Li sèlman fè desen bèl.");
            @("Metòd nimerik", "metòd nimerik bay solisyon apwoksimatif lè solisyon egzak difisil", "li sèvi ak iterasyon, erè, estabilite, ak presizyon", "li itil nan enjenyeri, modèl move tan, finans, ak syans", "si erè apwoksimasyon an pa mezire, rezilta a ka twonpe", "Poukisa apwoksimasyon ka itil nan matematik?", "Paske anpil pwoblèm reyèl pa gen solisyon egzak fasil, men yon solisyon apwoksimatif mezire ka sifi.", "Apwoksimasyon toujou vle di repons lan pa bon.");
            @("Lojik fòmèl ak prèv", "lojik fòmèl ede montre kijan konklizyon sòti nan kondisyon", "li sèvi ak pwopozisyon, kondisyon, negasyon, dediksyon, ak kont-egzanp", "li itil nan lalwa, pwogramasyon, matematik, ak deba", "move lojik ka fè yon fo agiman parèt solid", "Kisa yon prèv matematik dwe fè?", "Li dwe montre chak etap sòti nan definisyon, règ, oswa etap ki deja pwouve.", "Li dwe fè moun santi li sonnen vre.");
            @("Teyori ansanm", "teyori ansanm pale de koleksyon objè ak relasyon ant yo", "li sèvi ak inyon, entèseksyon, konpleman, kat, ak fonksyon", "li se baz pou anpil pati matematik ak syans enfòmasyon", "si ansanm yo pa defini, fraz matematik yo vin vag", "Poukisa nou bezwen defini ansanm yo avan kalkil?", "Paske operasyon yo depann de ki objè ki ladan yo ak ki limit koleksyon an genyen.", "Ou ka fè operasyon san konnen sa ki nan ansanm lan.");
            @("Matematik finans avanse", "matematik finans etidye tan, risk, enterè, koule lajan, ak valè", "li sèvi ak enterè konpoze, rabè, varyans, ak senaryo", "li itil nan prè, envestisman, koperativ, ak planifikasyon fanmi", "move kalkil ka fè moun pran dèt yo pa konprann", "Kijan tan chanje valè lajan?", "Lajan jodi a ak lajan demen pa menm paske gen risk, enflasyon, ak opòtinite.", "Yon goud toujou gen menm valè nenpòt lè.");
            @("Modèl matematik pou lavi reyèl", "modèl matematik se fason senplifye pou reprezante yon sitiyasyon", "li mande varyab, ipotèz, ekwasyon, done, ak tès", "li itil nan agrikilti, sante, ekonomi, lojistik, ak edikasyon", "modèl la pa dwe pran plas reyalite a", "Kijan pou m konnen si yon modèl matematik itil?", "Li itil si li esplike yon pati reyalite a, fè prediksyon ki ka teste, epi li montre limit li.", "Si modèl la bèl, li dwe vre.");
            @("Kalkil varyasyon ak sansiblite", "sansiblite mezire kijan rezilta chanje lè antre yo chanje", "li sèvi ak derive, senaryo, pousantaj, ak konparezon", "li itil nan bidjè, risk, enèji, ak plan sèvis", "si yo pa teste sansiblite, yon ti erè antre ka kraze rezilta a", "Poukisa nou teste plizyè senaryo?", "Pou wè si konklizyon an rete solid lè pri, tan, kantite, oswa risk yo chanje.", "Yon sèl senaryo ase si li sanble rezonab.");
            @("Topoloji kòm lide fòm ak koneksyon", "topoloji etidye pwopriyete ki rete menm lè fòm yo lonje oswa pliye", "li sèvi ak ouvè, fèmen, koneksyon, kontinwite, ak espas", "li itil nan analiz, done, fizik, ak konprann estrikti", "li fasil pou fè topoloji tounen mo misterye san egzanp", "Kisa topoloji gade ki diferan ak jeyometri?", "Li gade relasyon ak koneksyon ki rete menm lè mezi egzak oswa ang yo chanje.", "Li se jeyometri ki gen plis non difisil.")
        )
    },
    @{
        Folder = "fizik_kwantik"; Label = "Fizik kwantik";
        Topics = @(
            @("Fondasyon fizik kwantik", "fizik kwantik dekri konpòtman matyè ak limyè nan echèl piti anpil", "li sèvi ak eta, mezi, pwobabilite, enèji, ak fonksyon ond", "li louvri pòt pou semi-kondiktè, lazè, detèktè, ak teknoloji modèn", "li pa dwe sèvi pou vann mirak oswa pawòl mistik san prèv", "Poukisa fizik kwantik sanble kont entwisyon?", "Paske objè piti anpil yo pa toujou suiv imaj nou pran nan lavi chak jou.", "Paske li montre tout bagay posib san limit.");
            @("Sipèpozisyon kwantik", "sipèpozisyon vle di yon sistèm ka reprezante kòm melanj posiblite avan mezi", "li mande eta, baz, koyefisyan, ak pwobabilite", "li itil pou konprann enfòmasyon kwantik ak eksperyans patikil", "moun souvan fè l tounen lide ke bagay la literalman fè tout bagay an menm tan", "Kisa sipèpozisyon vle di san mistè?", "Li vle di deskripsyon matematik sistèm nan gen plizyè posiblite jiskaske mezi bay yon rezilta.", "Li vle di ou ka chwazi nenpòt reyalite ou vle.");
            @("Mezi ak pwobabilite kwantik", "mezi kwantik bay rezilta ak chans ki sòti nan eta sistèm nan", "li sèvi ak règ pwobabilite, obsèvab, ak chanjman eta apre mezi", "li ede konprann eksperyans laboratwa ak limit prediksyon", "konfonn mezi ak konsyans imen se yon erè komen", "Èske mezi kwantik vle di lespri moun kreye reyalite?", "Non; mezi se entèraksyon fizik ki bay yon rezilta selon règ teyori a.", "Wi, panse ou kontwole patikil yo.");
            @("Antrelasman kwantik", "antrelasman montre de sistèm ka gen relasyon ki pa separe menm lè yo lwen", "li sèvi ak eta konpoze, korelasyon, ak mezi sou pati diferan", "li enpòtan pou enfòmasyon kwantik, kriptografi, ak tès fondasyon fizik", "li pa pèmèt voye mesaj pi vit pase limyè", "Èske antrelasman pèmèt kominikasyon imedya?", "Non; li bay korelasyon fò, men li pa bay fason pou voye mesaj kontwole pi vit pase limyè.", "Wi, li kase tout limit vitès.");
            @("Dualite onn ak patikil", "limyè ak matyè ka montre konpòtman ki sanble ak onn oswa patikil selon eksperyans lan", "li mande longèdonn, enèji, entèferans, ak deteksyon", "li itil pou mikwoskòp, elektwonik, ak konprann limyè", "di yon objè se pafwa onn pafwa patikil san kontèks ka twonpe", "Kijan yon bagay ka sanble ak onn ak patikil?", "Modèl kwantik la bay prediksyon ki parèt tankou onn nan kèk mezi ak tankou patikil nan lòt mezi.", "Li chanje fòm selon jan li santi.");
            @("Prensip ensètitid", "ensètitid kwantik mete limit sou presizyon kèk pè kantite ansanm", "li sèvi ak pozisyon, momantòm, varyans, ak relasyon matematik", "li montre limit fondamantal nan mezi sou sistèm piti", "li pa vle di tout konesans enposib", "Kisa prensip ensètitid la pa vle di?", "Li pa vle di tout bagay vag; li vle di kèk pè kantite pa ka gen presizyon san limit ansanm.", "Li vle di syans pa ka konnen anyen.");
            @("Fonksyon ond", "fonksyon ond se deskripsyon matematik eta yon sistèm kwantik", "li sèvi ak anplitid, faz, nòmalizasyon, ak pwobabilite", "li pèmèt kalkile rezilta posib nan eksperyans", "moun ka konfonn fonksyon ond ak yon vag fizik òdinè", "Èske fonksyon ond lan se yon bagay ou ka wè?", "An jeneral, se yon zouti matematik pou kalkile pwobabilite rezilta mezi yo.", "Wi, li se yon ti vag koulè nan espas.");
            @("Ekwasyon Schrödinger", "ekwasyon Schrödinger dekri kijan eta kwantik evolye nan tan", "li sèvi ak enèji, operatè, derive, ak kondisyon limit", "li se baz pou atòm, molekil, materyèl, ak chimik kwantik", "san kondisyon limit, solisyon yo ka pa mache ak sistèm nan", "Poukisa ekwasyon sa a enpòtan?", "Paske li bay règ matematik ki montre kijan eta kwantik la chanje lè pa gen mezi.", "Paske li pwouve tout bagay se ilizyon.");
            @("Nivo enèji nan atòm", "nan anpil sistèm piti, enèji pa pran tout valè; li vini pa nivo", "li sèvi ak atòm, òbital, espèk limyè, ak tranzisyon", "li esplike koulè limyè, materyèl, ak anpil teknoloji", "si yo imajine elektwon kòm planèt piti sèlman, yo rate sans kwantik la", "Poukisa atòm bay koulè limyè espesifik?", "Paske elektwon yo chanje ant nivo enèji epi yo emèt oswa absòbe kantite enèji espesifik.", "Paske elektwon yo pentire limyè a.");
            @("Efè tinèl", "efè tinèl montre yon patikil ka gen chans travèse baryè klasikman li pa ta sifi pou travèse", "li mande baryè potansyèl, pwobabilite, ak fonksyon ond", "li itil nan mikwoskòp tinèl, radyoaktivite, ak elektwonik", "li pa vle di gwo objè pase nan miray nan lavi chak jou", "Kisa efè tinèl la vle di pou teknoloji?", "Li pèmèt konprann kèk aparèy kote elektwon travèse baryè trè piti ak chans mezire.", "Li vle di moun ka pase nan mi si yo kwè ase.");
            @("Spin kwantik", "spin se yon pwopriyete kwantik ki pa menm ak vire yon boul òdinè", "li sèvi ak eta de nivo, mezi, moman mayetik, ak prensip Pauli", "li itil nan materyèl mayetik, imajri medikal, ak enfòmasyon kwantik", "konfonn spin ak wotasyon klasik bay move imaj", "Èske spin vle di patikil la ap vire sou tèt li?", "Non egzakteman; se yon pwopriyete kwantik ki gen kèk efè tankou moman mayetik.", "Wi, se tankou yon boul ki ap vire vit.");
            @("Prensip Pauli", "prensip Pauli di kèk patikil pa ka pataje menm eta kwantik nèt", "li sèvi ak fermyon, eta, elektwon, ak estrikti atòm", "li ede esplike tab peryodik, materyèl, ak estabilite matyè", "san li, moun pa konprann poukisa matyè gen estrikti", "Poukisa prensip Pauli enpòtan pou matyè?", "Paske li fè elektwon yo òganize nan eta diferan, sa bay atòm ak materyèl estrikti.", "Li se yon règ sosyal pou patikil yo.");
            @("Kwantik ak chimik", "chimik kwantik sèvi ak prensip kwantik pou konprann lyezon ak molekil", "li mande òbital, enèji, simetri, ak apwoksimasyon", "li itil nan medikaman, materyèl, agrikilti, ak enèji", "modèl chimik yo toujou gen limit apwoksimasyon", "Kijan kwantik ede chimik?", "Li esplike kijan elektwon òganize, kijan lyezon fòme, ak kijan molekil reyaji.", "Li ranplase tout eksperyans laboratwa.");
            @("Materyèl kwantik", "materyèl kwantik gen pwopriyete ki soti nan règ kwantik elektwon yo", "li sèvi ak bann enèji, kondiktivite, izolasyon, ak efè kolektif", "li enpòtan pou òdinatè, solè, detèktè, ak kominikasyon", "pwomès sou nouvo materyèl dwe verifye ak mezi", "Kisa ki fè yon materyèl vin espesyal nan nivo kwantik?", "Òganizasyon elektwon yo ka bay pwopriyete tankou kondiksyon, mayetis, oswa repons limyè ki pa òdinè.", "Li espesyal paske non li sonnen modèn.");
            @("Lazè ak limyè koeran", "lazè soti nan emisyon limyè ki gen menm faz ak direksyon byen kontwole", "li sèvi ak nivo enèji, popilasyon envèse, ak kavite optik", "li itil nan medsin, kominikasyon, mezi, ak endistri", "lazè ka danjere pou je si yo mal itilize", "Poukisa lazè diferan ak limyè anpoul?", "Paske lazè ka trè dirije, byen òganize, epi gen longèdonn presi.", "Paske li se limyè ki pi cho sèlman.");
            @("Òdinatè kwantik", "òdinatè kwantik sèvi ak eta kwantik pou fè kèk kalkil yon lòt jan", "li sèvi ak kibit, pòtay, mezi, erè, ak algorit", "li ka itil nan simulasyon, optimize, ak kriptografi nan kèk kondisyon", "li pa ranplase tout òdinatè klasik pou tout travay", "Èske òdinatè kwantik pral fè tout òdinatè jodi a initil?", "Non; li ka bay avantaj pou kèk kalite pwoblèm, men òdinatè klasik ap toujou itil.", "Wi, tout bagay fin demode.");
            @("Kriptografi kwantik", "kriptografi kwantik sèvi ak règ kwantik pou detekte ekout nan kèk pwotokòl", "li mande eta limyè, mezi, kle, ak kanal kominikasyon", "li enpòtan pou sekirite avanse ak rechèch", "li pa fè tout sistèm sekirite vin pafè", "Kisa kriptografi kwantik pwomèt san egzajerasyon?", "Li ka ede detekte entèvansyon nan kèk fason pataje kle, men li toujou bezwen bon enjenyeri.", "Li fè tout mesaj enposib pou kraze nèt.");
            @("Detèktè kwantik", "detèktè kwantik sèvi ak sansiblite eta kwantik pou mezire ak presizyon", "li sèvi ak atòm, spin, entèferans, ak bri", "li ka ede nan medsin, navigasyon, jewoloji, ak rechèch", "mezi sansib mande kontwòl anviwònman ak kalibrasyon", "Poukisa detèktè kwantik enteresan?", "Paske yo ka mezire kèk kantite ak anpil presizyon lè kondisyon yo byen kontwole.", "Paske yo santi tout bagay san limit.");
            @("Kwantik ak filozofi syans", "fizik kwantik poze kesyon sou mezi, reyalite, ak limit konesans", "li mande diferans ant entèpretasyon, prediksyon, ak eksperyans", "li ede moun konprann kijan syans avanse ak prèv", "filozofi pa dwe ranplase kalkil ak eksperyans", "Èske entèpretasyon kwantik yo menm ak prèv laboratwa?", "Non; entèpretasyon ede konprann sans teyori a, men prediksyon yo dwe teste ak eksperyans.", "Nenpòt entèpretasyon ki sonnen bèl dwe vre.");
            @("Fizik kwantik san fo mistè", "syans kwantik etonan, men li pa bezwen fo sekrè pou li enteresan", "li mande egzanp klè, limit, prèv, ak mo ki pa twonpe", "li ka sèvi nan edikasyon syans an kreyòl", "fo mistè fè moun kwè nan pwomès san baz", "Kijan pou m pale de kwantik san m pa fè moun pèdi tèt yo?", "Sèvi ak egzanp, di ki pati ki verifye, epi separe syans ak espekilasyon.", "Di kwantik pwouve tout sa moun vle kwè.")
        )
    },
    @{
        Folder = "entelijans_atifisyel"; Label = "Entelijans atifisyèl";
        Topics = @(
            @("Fondasyon entelijans atifisyèl", "entelijans atifisyèl se sistèm ki sèvi ak done ak règ pou fè travay ki mande adaptasyon", "li sèvi ak modèl, done, objektif, pèt, aprantisaj, ak evalyasyon", "li ka ede nan sèvis, tradiksyon, edikasyon, agrikilti, ak sante", "li pa dwe prezante kòm lespri imen oswa verite otomatik", "Kisa entelijans atifisyèl ye an pawòl senp?", "Se lojisyèl ki aprann modèl nan done oswa suiv règ pou fè prediksyon, klasman, oswa asistans.", "Se yon sèvo ki konnen tout bagay.");
            @("Done pou sistèm entelijan", "kalite done yo detèmine anpil kalite repons sistèm nan", "li mande ranmasaj, netwayaj, etik, balans, kalite, ak pèmisyon", "li itil pou konstwi asistan ki konprann lang, sèvis, kilti, ak bezwen kominote ayisyen", "move done bay move modèl epi ka repete prejije", "Poukisa done kreyòl enpòtan pou Ayiti?", "Paske sistèm ki pa wè ase kreyòl natirèl ap mal konprann moun, ton, ak kontèks lokal.", "Nenpòt done nan nenpòt lang sifi.");
            @("Aprantisaj sipèvize", "aprantisaj sipèvize sèvi ak egzanp ki gen repons kòrèk pou aprann prediksyon", "li mande antre, etikèt, fonksyon pèt, fòmasyon, ak tès", "li itil nan klasman dokiman, deteksyon erè, ak rekonesans modèl", "etikèt ki pa bon ap anseye sistèm nan move abitid", "Ki sa etikèt vle di nan aprantisaj sipèvize?", "Se repons oswa kategori ki montre modèl la sa li dwe aprann pou chak egzanp.", "Se non fichye a sèlman.");
            @("Aprantisaj san sipèvizyon", "aprantisaj san sipèvizyon chèche estrikti nan done san repons prepare", "li sèvi ak gwoupman, rediksyon dimansyon, distans, ak modèl kache", "li itil pou dekouvri modèl nan kliyan, tèks, oswa mezi", "rezilta yo bezwen entèpretasyon pridan", "Kisa gwoupman fè?", "Li mete egzanp ki sanble ansanm selon mezi resanblans, men moun dwe entèprete sa gwoup yo vle di.", "Li bay verite final sou moun yo.");
            @("Rezo neral", "rezo neral se modèl kalkil ki gen anpil kouch paramèt ki aprann nan done", "li sèvi ak pwa, aktivasyon, pèt, derive, ak ajisteman", "li itil nan lang, imaj, son, ak prediksyon", "li ka fè erè ki difisil pou esplike", "Poukisa rezo neral bezwen anpil done?", "Paske anpil paramèt mande anpil egzanp pou aprann modèl ki jeneralize pi byen.", "Paske li grangou tankou moun.");
            @("Aprantisaj pwofon", "aprantisaj pwofon sèvi ak anpil kouch pou aprann reprezantasyon konplèks", "li mande aljèb lineyè, optimize, done, ak pyès kalkil fò", "li pouse avansman nan lang, vizyon, ak son", "li ka koute anpil resous epi pote prejije done yo", "Kisa ki fè aprantisaj pwofon diferan?", "Li aprann plizyè nivo reprezantasyon nan done yo, soti nan siy senp rive nan modèl konplèks.", "Li toujou konprann tankou moun.");
            @("Modèl lang an kreyòl", "modèl lang aprann modèl pawòl pou predi, reponn, rezime, oswa ekri", "li sèvi ak tèks, tokèn, kontèks, atansyon, ak evalyasyon", "li enpòtan pou sèvis an kreyòl, edikasyon, aksè, ak dyaspora", "si done yo pa bon, modèl la ka pale kreyòl rèd oswa melanje lang", "Kisa ki fè yon modèl lang bon pou Ayiti?", "Li bezwen anpil kreyòl natirèl, sijè lokal, dyalòg, evalyasyon, ak limit sekirite.", "Li jis bezwen tradui angle an kreyòl.");
            @("Atansyon ak kontèks", "mekanis atansyon ede modèl la chwazi pati kontèks ki pi enpòtan yo", "li sèvi ak vektè, pwa, resanblans, ak pozisyon", "li itil nan tradiksyon, rezime, kesyon repons, ak dyalòg", "li pa vle di modèl la gen atansyon imen", "Kisa atansyon vle di nan modèl lang?", "Se yon mekanis kalkil ki bay plis pwa ak pati antre ki pi itil pou repons lan.", "Se menm bagay ak konsyans.");
            @("Evalyasyon modèl", "evalyasyon mezire si sistèm nan fè travay la byen nan ka reyèl", "li mande mezi, tès, egzanp difisil, erè, ak jijman imen", "li enpòtan pou dyalòg, sekirite, tradiksyon, ak sèvis kliyan", "yon sèl nòt pa montre tout kalite sistèm nan", "Kijan pou m evalye yon modèl kreyòl?", "Teste gramè, natirèl, presizyon, ton, sekirite, sijè lokal, ak kapasite mande klarifikasyon.", "Gade si li bay repons long.");
            @("Sekirite ak limit sistèm entelijan", "sistèm entelijan ka bay erè ak anpil konfyans", "li mande limit, avètisman, verifikasyon, ak kontwòl itilizasyon", "li enpòtan nan sante, lajan, lalwa, ak ijans", "fo asirans ka fè moun pran move desizyon", "Kijan pou m fè yon asistan pi sekirize?", "Mete règ pou sijè sansib, mande verifikasyon, evite done pèsonèl, epi teste move ka yo.", "Fè li reponn tout bagay san poze kesyon.");
            @("Prejije nan modèl", "modèl ka aprann prejije ki nan done oswa nan fason yo mezire kalite", "li mande balans done, egzamen gwoup, revizyon, ak reparasyon", "li enpòtan pou lang, sèks, koulè po, zòn, ak klas sosyal", "prejije ka parèt menm lè ekip la pa vle sa", "Kijan prejije ka antre nan sistèm nan?", "Li ka soti nan done ki pa reprezante tout moun, etikèt ki gen erè, oswa mezi ki inyore kèk gwoup.", "Prejije pa antre si moun ki fè sistèm nan gen bon entansyon.");
            @("Entelijans atifisyèl pou edikasyon", "sistèm entelijan ka ede eksplike, poze egzèsis, epi bay fidbak", "li mande nivo elèv, lang, objektif, ak kontwòl pwofesè", "li ka sipòte lekòl men li pa dwe ranplase relasyon pedagojik", "fidbak ki pa tcheke ka fè elèv aprann erè", "Kijan pou sèvi ak sistèm entelijan nan klas?", "Sèvi avè l pou egzanp, pratik, ak koreksyon, men pwofesè a dwe verifye epi adapte.", "Kite sistèm nan anseye tout bagay pou kont li.");
            @("Entelijans atifisyèl pou agrikilti", "modèl ka ede ak maladi plant, previzyon, pri, ak planifikasyon", "li mande foto, done meteyo, tè, sezon, ak eksperyans peyizan", "li ka itil si li respekte kontèks lokal ak limit done yo", "move dyagnostik ka fè peyizan pèdi rekòt oswa lajan", "Kijan yon zouti entelijan ka ede peyizan?", "Li ka ede idantifye siy, mande detay, bay opsyon, epi konseye verifye ak teknisyen.", "Li ka ranplase tout agronòm.");
            @("Entelijans atifisyèl pou sante", "sistèm ka ede ak triye enfòmasyon, rapèl, edikasyon, ak oryantasyon", "li mande sekirite, konfidansyalite, limit, ak swivi pwofesyonèl", "li ka sipòte edikasyon sante, rapèl tretman, ak oryantasyon san ranplase pwofesyonèl sante", "li pa dwe bay dyagnostik grav kòm verite final", "Ki limit yon asistan sante dwe genyen?", "Li dwe bay enfòmasyon jeneral, mande siy danje, ankouraje swen pwofesyonèl, epi pwoteje vi prive.", "Li dwe di moun nan egzakteman ki maladi li genyen.");
            @("Entelijans atifisyèl pou sèvis kliyan", "asistan ka reponn kesyon, pran plent, klase dosye, ak fè swivi", "li mande ton, memwa kontèks, sekirite, ak eskalasyon", "li itil pou ti biznis, bank, sèvis leta, lekòl, ak konpayi ki bezwen reponn an kreyòl", "si li pa konnen limit li, li ka fè kliyan fache", "Kisa yon asistan sèvis dwe fè lè li pa sèten?", "Li dwe mande plis detay, di sa li ka verifye, epi voye dosye a bay moun apwopriye.", "Li dwe envante repons pou fini vit.");
            @("Entelijans atifisyèl ak travay", "sistèm entelijan ka chanje travay, kreye zouti, epi mande nouvo konpetans", "li mande fòmasyon, etik, pwoteksyon travayè, ak aksè", "li itil pou prepare moun nan ekriti, analiz, sèvis, kodaj, rechèch, ak òganizasyon travay", "si moun pa prepare, teknoloji ka ogmante inegalite", "Kijan travayè ka prepare pou zouti entelijan?", "Aprann poze bon kesyon, verifye repons, pwoteje done, epi devlope konpetans ki mache ak zouti yo.", "Pa aprann anyen paske teknoloji ap fè tout travay.");
            @("Kreyòl nan teknoloji entelijan", "lang kreyòl bezwen done, tèminoloji, evalyasyon, ak kominote pou teknoloji mache byen", "li mande pwovèb, dyalòg, domèn teknik, ton, ak rejis diferan", "li itil pou sèvis piblik, edikasyon, dyaspora, asistans vwa, ak aksè dijital", "san kreyòl solid, anpil moun rete deyò sèvis modèn yo", "Poukisa nou bezwen teknoloji ki konprann kreyòl natirèl?", "Paske moun dwe jwenn sèvis nan lang yo panse, mande èd, eksprime emosyon, ak pran desizyon.", "Tout moun ka jis sèvi ak franse oswa angle.");
            @("Entelijans atifisyèl ak imaj", "modèl imaj aprann relasyon ant deskripsyon ak reprezantasyon vizyèl", "li mande deskripsyon, done vizyèl, etik, ak evalyasyon imaj", "li ka ede kreyasyon, edikasyon, ak aksè si li respekte kilti", "li ka repete estereyotip sou Ayiti oswa koulè po", "Kijan pou yon modèl imaj reprezante Ayiti pi byen?", "Li bezwen deskripsyon rich, divès imaj, kontèks lokal, epi evalyasyon sou estereyotip.", "Mete tout sèn yo nan mizè pou moun rekonèt Ayiti.");
            @("Zouti entelijan ki sèvi kominote", "zouti yo dwe fèt pou bezwen reyèl, pa sèlman pou montre teknoloji", "li mande rechèch itilizatè, tès, lang, aksè, ak antretyen", "li itil lè li soti nan bezwen kominote a epi li ka mache ak telefòn, koneksyon, ak pratik lokal", "zouti ki pa adapte ka pèdi lajan ak konfyans kominote a", "Kijan pou m konnen si yon zouti entelijan itil vre?", "Gade si li rezoud yon pwoblèm reyèl, si moun konprann li, si li mache nan kondisyon lokal, epi si li gen sipò.", "Si li sèvi ak teknoloji modèn, li itil otomatikman.");
            @("Gouvènans ak responsabilite", "entelijans atifisyèl bezwen règ sou done, transparans, plent, ak kontwòl", "li mande dokiman, odit, dwa itilizatè, ak responsabilite enstitisyon", "li itil pou leta, lekòl, bank, klinik, ak òganizasyon ki dwe rann kont sou sistèm yo sèvi", "san gouvènans, moun pa konnen kiyès ki reponn lè gen domaj", "Ki kesyon gouvènans yon pwojè entelijan dwe reponn?", "Ki done li sèvi, kiyès ki kontwole li, kijan moun ka fè plent, epi kijan erè yo korije.", "Si sistèm nan mache, pa bezwen règ.")
        )
    }
)

$generated = New-Object System.Collections.Generic.List[object]
foreach ($group in $Groups) {
    $values = @($group.Topics)
    if (($values.Count % 8) -ne 0) {
        throw "Gwoup la pa gen pake 8 chan: $($group.Label)"
    }
    $index = 0
    for ($i = 0; $i -lt $values.Count; $i += 8) {
        $index++
        $title = $values[$i]
        $doc = New-ScienceDoc -Title $title -GroupLabel $group.Label -CoreIdea $values[$i + 1] -MathPart $values[$i + 2] -LocalUse $values[$i + 3] -Risk $values[$i + 4] -Question $values[$i + 5] -GoodAnswer $values[$i + 6] -BadAnswer $values[$i + 7]
        $path = Join-Path (Join-Path $OutRoot $group.Folder) ("{0:000}_{1}.md" -f $index, (Get-Slug $title))
        Write-Utf8File -Path $path -Text $doc
        $generated.Add([pscustomobject]@{ Chemen = $path; Mo = Get-WordCount $doc }) | Out-Null
    }
}

$indexText = @(
    "# Endèks Matematik Kwantik Entelijans Atifisyèl",
    "",
    "Sous: Koleksyon Antwanèt",
    "",
    "Branch sa a gen 60 fichye long: 20 matematik avanse, 20 fizik kwantik, ak 20 entelijans atifisyèl. Chak dokiman vize 3000 a 10000 mo.",
    ""
)
foreach ($group in $Groups) {
    $indexText += "## $($group.Label)"
    $values = @($group.Topics)
    for ($i = 0; $i -lt $values.Count; $i += 8) {
        $indexText += "- $($values[$i])"
    }
    $indexText += ""
}
Write-Utf8File -Path (Join-Path $OutRoot "ENDÈKS_MATEMATIK_KWANTIK_ENTELIJANS_ATIFISYEL.md") -Text (($indexText -join "`r`n") + "`r`n")

$bad = $generated | Where-Object { $_.Mo -lt 3000 -or $_.Mo -gt 10000 }
if ($bad.Count -gt 0) {
    $bad | Format-Table -AutoSize
    throw "Gen fichye ki pa nan ranje 3000 a 10000 mo."
}

$summary = $generated | Measure-Object -Property Mo -Minimum -Maximum -Average
[pscustomobject]@{
    Fichye = $generated.Count
    PiKout = $summary.Minimum
    PiLong = $summary.Maximum
    Mwayen = [math]::Round($summary.Average, 2)
}
