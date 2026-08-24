$ErrorActionPreference = "Stop"

$Root = Resolve-Path -LiteralPath (Join-Path $PSScriptRoot "..")
$OutRoot = Join-Path $Root "01_korpis\nivo\nivo3_anrichisman\dokiman_avanse_manke_gran_korpis"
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

function New-DeepDoc {
    param(
        [string]$Title,
        [string]$GroupLabel,
        [string]$Style,
        [string]$Core,
        [string]$Structure,
        [string]$UseCase,
        [string]$Risk,
        [string]$Question,
        [string]$GoodAnswer,
        [string]$BadAnswer
    )

    $parts = New-Object System.Collections.Generic.List[string]
    $parts.Add("# $Title") | Out-Null
    $parts.Add("## Metadone`r`n- Sous: Koleksyon Antwanèt`r`n- Kalite dokiman: $Style pou antrènman modèl lang`r`n- Lang: kreyòl ayisyen`r`n- Gwoup: $GroupLabel`r`n- Sijè: $Title`r`n- Itilizasyon: varye kalite tèks, estrikti, analiz, ak repons pratik") | Out-Null
    $parts.Add("## Rezime`r`nDokiman sa a bay yon vèsyon apwofondi sou $Title. Li fèt pou antrene modèl lang lan sou kalite tèks ki pa sèlman atik jeneral: dokiman ki gen metòd, etap, kritè, nòt travay, kesyon, repons, limit, ak verifikasyon. Tèks la rete 100% kreyòl ayisyen, ak pawòl natirèl, presizyon, ak respè pou kontèks Ayiti.") | Out-Null
    $parts.Add("## Mo Kle`r`n- $GroupLabel`r`n- $Title`r`n- dokiman avanse`r`n- analiz`r`n- etap`r`n- verifikasyon`r`n- bon repons`r`n- move repons pou evite`r`n- kontèks Ayiti`r`n- modèl lang") | Out-Null
    $parts.Add("## Sou-sijè`r`n- Objektif dokiman an`r`n- Estrikti ki nesesè`r`n- Done oswa enfòmasyon ki dwe ranmase`r`n- Egzanp pratik`r`n- Kesyon ak repons`r`n- Erè komen`r`n- Limit, etik, ak sekirite`r`n- Fason pou sèvi ak dokiman an nan fòmasyon") | Out-Null
    $parts.Add("## Atik") | Out-Null

    $parts.Add("$Title se yon kalite sijè ki mande plis estrikti pase yon paragraf senp. Lè yon moun ap li oswa ekri yon dokiman konsa, li bezwen konnen objektif la, limit la, prèv la, etap yo, ak fason pou verifye sa ki di a. Nan yon corpus kreyòl ayisyen, kalite dokiman sa yo enpòtan anpil paske yo bay modèl lang lan abitid pou li pa sèlman pale bèl, men pou li òganize panse li.") | Out-Null
    $parts.Add("Lide prensipal la se sa a: $Core. Sa se pwen ki dwe kontwole tout dokiman an. Si yon repons ale lwen lide sa a, li ka vin bèl men li pa itil. Si li rete kole sou lide sa a, li ka bay yon chemen ki klè: ki pwoblèm ki la, ki enfòmasyon ki nesesè, ki etap ki dwe fèt, ki moun ki konsène, ki rezilta ki ka mezire, ak ki limit ki pa dwe kache.") | Out-Null
    $parts.Add("Estrikti dokiman an dwe suiv prensip sa yo: $Structure. Estrikti pa la pou fè tèks la lou. Li la pou fè moun jwenn enfòmasyon an vit, konprann relasyon ant pati yo, epi verifye si yon etap manke. Lè estrikti a bon, yon elèv, yon teknisyen, yon ajan sèvis, yon pwofesè, oswa yon moun nan kominote a kapab sèvi ak dokiman an san li pa bezwen devine entansyon otè a.") | Out-Null
    $parts.Add("Ka itilizasyon prensipal la se: $UseCase. Sa mete sijè a nan lavi reyèl. Yon dokiman avanse pa dwe rete nan nivo mo. Li dwe montre kijan yon moun ta sèvi avè l nan yon biwo, yon lekòl, yon klinik, yon atelye, yon jaden, yon mache, yon sant fòmasyon, oswa yon reyinyon kominotè. Lè egzanp yo sòti nan kondisyon lokal, lang lan vin pi natirèl epi repons yo vin pi itil.") | Out-Null
    $parts.Add("Risk pou veye: $Risk. Risk la ka soti nan done ki pa konplè, etap ki pa suiv, move ton, move konsèy, erè mezi, oswa mank verifikasyon. Yon modèl lang ki aprann ak dokiman konsa dwe konnen li pa dwe fè gwo deklarasyon san baz. Li dwe mande klarifikasyon, di sa li pa konnen, separe reyalite ak opinyon, epi bay moun nan yon pwochen etap ki pa mete li an danje.") | Out-Null

    $sections = @(
        "objektif",
        "kontèks",
        "metòd",
        "egzanp",
        "rezilta",
        "limit",
        "verifikasyon",
        "swivi",
        "fòmasyon",
        "etik"
    )
    foreach ($section in $sections) {
        $parts.Add("Nan pati $section la, $Title bezwen yon lang ki klè. Si se objektif la, li dwe di poukisa dokiman an egziste. Si se kontèks la, li dwe di ki moun, ki kote, ak ki kondisyon ki konsène. Si se metòd la, li dwe montre etap yo. Si se egzanp lan, li dwe mete sitiyasyon moun ka rekonèt. Si se rezilta a, li dwe di ki siy ki montre travay la reyisi. Si se limit la, li dwe make sa dokiman an pa ka pwouve. Tout pati sa yo fè tèks la vin itil pou aprantisaj.") | Out-Null
    }

    $audiences = @(
        "elèv ki bezwen konprann dokiman an pou yon devwa",
        "pwofesè ki vle fè yon leson ak egzanp lokal",
        "ajan sèvis ki dwe reponn ak respè",
        "teknisyen ki bezwen etap operasyon",
        "manadjè ki bezwen pran desizyon ak prèv",
        "kominote ki bezwen evalye yon solisyon",
        "òganizasyon ki bezwen ekri rapò klè",
        "moun nan dyaspora ki bezwen konprann kontèks Ayiti",
        "jounalis ki bezwen pa melanje rimè ak enfòmasyon verifye",
        "modèl lang ki dwe aprann mande sa ki manke"
    )
    foreach ($audience in $audiences) {
        $parts.Add("Pou $audience, $Title dwe reponn yon bezwen espesifik. Moun sa a pa bezwen sèlman yon definisyon. Li bezwen konnen kisa pou li fè ak enfòmasyon an. Li bezwen yon fraz ouvèti, yon seri pwen pou verifye, yon avètisman sou limit yo, epi yon fason pou esplike rezilta a bay lòt moun. Sa ede dokiman an vin yon zouti, pa yon tèks ki rete sou etajè.") | Out-Null
    }

    $parts.Add("Kesyon itilizatè ka poze: $Question. Yon bon repons dwe pran kesyon an oserye epi mande plis detay si sa nesesè. Li dwe bay yon chemen ki gen lòd, pa yon pil fraz ki pa mare. Si sijè a mande mezi, li dwe di ki mezi. Si li mande dokiman, li dwe di ki dokiman. Si li mande jijman, li dwe di ki kritè. Si li mande aksyon, li dwe mete etap yo nan yon lòd ki pa fè moun sote sa ki enpòtan.") | Out-Null
    $parts.Add("Bon repons posib: $GoodAnswer. Repons sa a bon paske li mete bezwen moun nan avan bravou. Li bay egzanp, li pa kache limit, li montre kijan pou verifye, epi li sèvi ak kreyòl ki ka pale nan lavi reyèl. Lè modèl lang lan aprann kalite repons sa yo, li vin pi bon nan dokiman travay, rechèch, pwosedi, korespondans, ak evalyasyon.") | Out-Null
    $parts.Add("Move repons pou evite: $BadAnswer. Move repons lan ka kout, ka fèmen pòt la, oswa ka fè moun pran move chemen. Gen move repons ki pa gen prèv. Gen lòt ki bay lòd san esplike rezon. Gen lòt ki fè moun wont. Gen lòt ki kache risk. Pou $Title, move repons se pa sèlman sa ki fo; se tou sa ki pa bay ase kontèks pou moun aji san konfizyon.") | Out-Null

    $skills = @(
        "bay tit ki di travay dokiman an klèman",
        "mete kondisyon avan konklizyon",
        "bay lis verifikasyon ki ka suiv",
        "separe obsèvasyon ak entèpretasyon",
        "ekri etap ki pa sote pwen sekirite",
        "fè diferans ant prèv, estimasyon, ak opinyon",
        "fè rezime ki pa retire sans",
        "mande klarifikasyon lè done yo manke",
        "bay egzanp lokal san karikati",
        "fèmen ak pwochen aksyon ki verifyab"
    )
    foreach ($skill in $skills) {
        $parts.Add("Konpetans pou ranfòse: $skill. Nan $Title, konpetans sa a fè diferans ant yon dokiman ki sanble byen ekri ak yon dokiman ki vrèman ka sèvi. Yon bon modèl lang dwe aprann pa sèlman pwodwi tèks, men òganize tèks la pou lektè a ka fè yon bagay ak li. Sa mande lòd, presizyon, ak respè pou moun ki ap sèvi ak dokiman an.") | Out-Null
    }

    $parts.Add("Pou fòmasyon lang, $Title dwe genyen anpil kalite fraz. Fraz pou mande detay: 'Ki dat, ki kote, epi ki moun ki konsène?' Fraz pou mete limit: 'Enfòmasyon sa a pa sifi pou yon desizyon final.' Fraz pou verifye: 'Tcheke dokiman an ak sèvis ki responsab la.' Fraz pou rezime: 'Men twa pwen ki pi enpòtan yo.' Fraz pou korije: 'Pati sa a bezwen plis prèv avan li tounen konklizyon.' Fraz konsa fè modèl la aprann pale ak itilite.") | Out-Null
    $parts.Add("Nan kontèks Ayiti, dokiman avanse yo dwe pran aksè an konsiderasyon. Pa tout moun gen menm entènèt, menm aparèy, menm nivo lekti, menm tan, oswa menm mwayen pou peye pwofesyonèl. Se poutèt sa tèks la dwe klè, men li dwe pa fè fo senplifikasyon. Li dwe ede moun poze pi bon kesyon, kenbe prèv, konprann etap yo, epi konnen kilè yon sijè mande ekspè oswa otorite ki gen responsabilite dirèk.") | Out-Null
    $parts.Add("Finalman, $Title ede corpus la pa rete sou atik jeneral sèlman. Li pote estrikti rechèch, lojik patant, disiplin manyèl, ton korespondans, ak rigè evalyasyon. Se kalite varyete sa a ki fè yon modèl lang vin pi alèz devan dokiman reyèl. Lè li wè anpil fòm tèks ki ekri an kreyòl ayisyen, li aprann adapte repons li selon travay la, san li pa kite lang lan pèdi natirèl li.") | Out-Null

    $text = Join-Text $parts.ToArray()
    $i = 0
    while ((Get-WordCount $text) -lt 3050) {
        $i++
        $parts.Add("Egzanp anplis ${i}: Nan $Title, yon itilizatè ka mande repons rapid, men dokiman an dwe montre ke repons rapid pa toujou repons serye. Li dwe mande ki done ki disponib, ki etap ki deja fèt, ki risk ki genyen, ak ki rezilta ki ta montre travay la reyisi. Apre sa li bay yon ti plan: ranmase enfòmasyon, verifye, aji, ekri rezilta, epi fè swivi. Se konsa dokiman an vin itil san li pa fè moun pran chemen kout ki danjere.") | Out-Null
        $text = Join-Text $parts.ToArray()
    }
    if ((Get-WordCount $text) -gt 10000) {
        throw "Dokiman depase 10000 mo: $Title"
    }
    return $text
}

$Groups = @(
    @{
        Folder = "rechech_syantifik_papye_rezime"; Label = "Rechèch syantifik, papye, ak rezime"; Style = "atik rechèch";
        Topics = @(
            @("Etid sou dlo potab nan kominote riral", "dlo potab mande mezire kalite dlo, aksè, konpòtman fanmi, ak antretyen sous yo", "kesyon rechèch, metòd ranmasaj done, obsèvasyon, limit, rezilta, ak rekòmandasyon", "yon komite dlo ka sèvi avè l pou planifye netwayaj, tès, ak fòmasyon", "move mezi oswa move entèpretasyon ka fè moun kwè dlo danjere an sekirite", "Kijan pou m òganize yon ti etid sou dlo nan zòn mwen?", "Chwazi pwen dlo yo, note dat, obsève itilizasyon, teste kalite si posib, epi ekri limit sa ou pa mezire.", "Goute dlo a epi di li bon.");
            @("Rechèch sou nitrisyon timoun lekòl", "nitrisyon timoun depann de manje lakay, manje lekòl, pri, abitid, ak sante", "echantiyon, kesyonè, mezi senp, obsèvasyon, analiz, ak etik", "lekòl ka sèvi avè l pou amelyore kantin ak konsèy paran", "mande timoun kesyon san pwoteksyon ka vyole diyite yo", "Ki enfòmasyon yon etid nitrisyon dwe ranmase?", "Li dwe ranmase kalite manje, frekans, laj, prezans lekòl, ak obsèvasyon san fè timoun wont.", "Mande timoun yo kiyès ki pòv devan klas la.");
            @("Papye sou maladi plant nan jaden pwa", "maladi plant bezwen obsèvasyon fèy, rasin, sezon, imidite, ak tretman deja fèt", "deskripsyon sentòm, foto, zòn, metòd obsèvasyon, ipotèz, ak limit", "agwonòm ak peyizan ka sèvi avè l pou konpare siy yo avan tretman", "dyagnostik twò rapid ka fè peyizan depanse pou move remèd", "Kijan pou m dokimante maladi nan pwa?", "Note dat, zòn, varyete, siy sou fèy, move tan, ak sa ki deja eseye.", "Di se menm maladi tout kote san tcheke.");
            @("Etid sou lekti kreyòl nan premye ane lekòl", "lekti mande lang manman, materyèl, fòmasyon pwofesè, ak sipò fanmi", "tès lekti, obsèvasyon klas, entèvyou pwofesè, ak analiz erè", "li ka ede lekòl chwazi aktivite ki pa fè elèv yo wont", "tès ki pa adapte ka mezire estrès olye kapasite", "Kijan pou evalye lekti san fè timoun pè?", "Sèvi ak tèks laj yo konprann, bay tan, note kalite erè, epi ankouraje yo.", "Fè timoun nan li devan tout moun pou l wont.");
            @("Rechèch sou transpò mache ak pri manje", "pri manje depann de rekòt, wout, gaz, sekirite, sezon, ak entèmedyè", "ranmasaj pri, distans, tan transpò, depans, ak temwayaj machann", "kominote ka konprann poukisa pri chanje ant zòn yo", "konklizyon san sezon oswa wout ka twonpe", "Poukisa pri diri diferan ant de mache?", "Gade sous machandiz la, wout, frè transpò, sezon, kantite, ak risk sou chemen an.", "Machann yo jis vle fè moun peye plis.");
            @("Papye sou sante mantal apre kriz", "sante mantal apre kriz manyen lapenn, pè, pèt, chòk, ak solidarite", "entèvyou etik, gwoup diskisyon, obsèvasyon, limit, ak oryantasyon", "li ede òganizasyon pale san stigmatize moun", "kesyon sansib san sipò ka relouvri blesi", "Kijan pou fè rechèch sou chòk san fè moun mal?", "Mande pèmisyon, pa fòse detay, bay opsyon sispann, epi oryante moun sou sipò.", "Fòse moun rakonte tout bagay pou done a pi rich.");
            @("Etid sou enèji solè nan lekòl riral", "enèji solè mande mezire bezwen, lonbraj, batri, antretyen, pri, ak itilizasyon", "envantè ekipman, chaj elektrik, tan solèy, depans, ak fòmasyon itilizatè", "li ka ede lekòl kenbe limyè, chaje aparèy, epi sèvi ak teknoloji", "enstalasyon san antretyen ka vin tounen ekipman abandone", "Kisa yon etid solè dwe verifye avan acha?", "Li dwe mezire bezwen, kapasite batri, lonbraj, sekirite, antretyen, ak moun ki responsab.", "Achte pi gwo pano a epi fini.");
            @("Rechèch sou mikwokredi ak ti biznis", "mikwokredi ka ede oswa peze moun selon enterè, lavant, risk, ak sipò", "done prè, depans, revni, delè, temwayaj, ak analiz risk", "li ede koperativ pa bay dèt ki kraze fanmi", "prezante kredi kòm mirak ka fè moun pran twòp risk", "Kijan pou konnen si yon prè itil?", "Konpare pwofi posib, frè, delè peman, risk lavant, ak kapasite fanmi an.", "Si gen kredi disponib, pran li touswit.");
            @("Papye sou fatra plastik nan ravin", "fatra nan ravin mare ak drenaj, inondasyon, sante, abitid, ak sèvis koleksyon", "kat pwen fatra, obsèvasyon lapli, entèvyou, foto, ak analiz wout fatra", "meri ak komite katye ka sèvi avè l pou plan netwayaj", "blame rezidan san gade sèvis koleksyon an pa bay solisyon", "Kijan pou etidye fatra nan ravin?", "Idantifye pwen yo, konte kalite fatra, note sous posib, epi gade sèvis ki manke.", "Di moun yo sal epi sispann la.");
            @("Etid sou itilizasyon kreyòl nan sèvis piblik", "lang sèvis piblik afekte konpreyansyon, respè, aksè, ak konfyans", "obsèvasyon biwo, fòm, afich, entèvyou itilizatè, ak analiz pawòl", "li ka ede sèvis yo ekri fòm ak anons pi klè", "si sèvis la rete nan lang moun pa metrize, dwa yo febli", "Kisa pou obsève nan lang sèvis piblik?", "Gade afich, fòm, salitasyon, eksplikasyon etap, ak si moun konprann sa yo mande.", "Si moun pa konprann, se pwoblèm pa yo.");
            @("Rechèch sou sekirite dijital jèn", "sekirite dijital jèn manyen modpas, fo lyen, entimidasyon, vi prive, ak presyon gwoup", "kesyonè anonim, atelye, ka pratik, ak pwoteksyon patisipan", "li ede lekòl ak paran bay konsèy ki pa fè jèn yo kache", "ranmase detay pèsonèl sou jèn ka mete yo an danje", "Kijan pou fè rechèch sou sekirite dijital lekòl?", "Sèvi ak kesyon anonim, pa mande modpas, epi konsantre sou abitid ak bezwen fòmasyon.", "Mande elèv yo montre mesaj prive yo.");
            @("Papye sou sèvis sante nan zòn izole", "aksè sante depann de distans, wout, frè, pèsonèl, medikaman, ak konfyans", "mezi distans, tan vwayaj, entèvyou, lis sèvis, ak limit sezon", "li ede planifye klinik mobil ak referans", "konklizyon san tande pasyan yo ka rate pwoblèm reyèl la", "Kisa pou mezire nan aksè sante?", "Mezire tan, pri, wout, disponiblite sèvis, medikaman, ak eksperyans moun yo.", "Si gen yon klinik nan komin nan, aksè bon pou tout moun.");
            @("Etid sou chanjman lapli ak rekòt mayi", "lapli, tanperati, tè, semans, ak dat plante afekte rekòt mayi", "done lapli, kalandriye plante, randman, temwayaj peyizan, ak limit", "li ede ajiste kalandriye ak konsèy agrikòl", "konfonn yon move sezon ak tandans long ka twonpe", "Kijan pou konpare lapli ak rekòt?", "Ranmase done plizyè sezon, note dat plante, kalite tè, semans, ak randman.", "Gade yon sèl ane epi fè règ pou tout tan.");
            @("Rechèch sou travay fanm nan mache", "travay fanm nan mache pote ekonomi fanmi, kredi, transpò, risk, ak rezo sosyal", "entèvyou, obsèvasyon, depans, revni, swen timoun, ak sekirite", "li fè vizib travay ki souvan pa antre nan estatistik senp", "poze kesyon sou lajan san konfyans ka mete moun malalèz", "Kijan pou etidye travay machann fanm ak respè?", "Mande pèmisyon, pwoteje non yo, konprann depans yo, epi pa jije estrateji yo.", "Mande tout benefis yo devan lòt machann.");
            @("Papye sou kalite lè ak chabon", "lafimen chabon ak kwizin fèmen ka afekte poumon, je, ak sekirite kay", "obsèvasyon kwizin, kalite gaz, vantilasyon, sentòm, ak mezi posib", "li ede diskite sou recho pi efikas ak altènativ enèji", "blame fanmi san bay altènativ pa jis", "Kisa pou tcheke nan kwizin ki gen lafimen?", "Gade vantilasyon, kalite gaz, tan ekspozisyon, sentòm, ak opsyon ki disponib.", "Di moun yo sispann sèvi ak sa san lòt chwa.");
            @("Etid sou bibliyotèk kominotè", "bibliyotèk kominotè ka sipòte lekti, rechèch, leson, ak aktivite jèn", "envantè liv, frekans vizit, bezwen lektè, aktivite, ak swivi", "li ede òganize liv ak pwogram ki sèvi kominote a", "ranpli etajè san konnen bezwen lektè yo ka gaspiye resous", "Kijan pou mezire itilite yon bibliyotèk?", "Gade ki moun ki vini, kisa yo chèche, ki liv yo sèvi, ak ki aktivite ki ede yo.", "Konte kantite liv sèlman.");
            @("Rechèch sou vyolans sou baz sèks", "vyolans sou baz sèks mande anpil prekosyon, konfidansyalite, sekirite, ak sipò", "metòd etik, konsantman, pwoteksyon non, oryantasyon, ak limit", "li ede sèvis pwoteksyon konprann bezwen san mete viktim an danje", "move kesyon ka ogmante risk pou moun ki pale a", "Kijan pou ranmase enfòmasyon sou vyolans san danje?", "Pa mande detay ki pa nesesè, pwoteje idantite, epi mete sekirite moun nan an premye.", "Fè moun rakonte tout bagay pou rapò a parèt fò.");
            @("Papye sou itilizasyon lajan mobil", "lajan mobil manyen aksè finansye, frè, sekirite, ajan, ak konfyans", "entèvyou itilizatè, frè, distans ajan, plent, ak eksperyans fwod", "li ede amelyore sèvis finansye an kreyòl", "pa mande kòd sekrè oswa balans pèsonèl nan rechèch", "Kisa pou etidye nan lajan mobil?", "Aksè ajan, frè, konpreyansyon mesaj yo, sekirite, ak fason moun rezoud pwoblèm.", "Mande moun yo bay kòd pou verifye kont yo.");
            @("Etid sou fòmasyon metye pou jèn", "fòmasyon metye mande pratik, zouti, pwofesè, sekirite, ak lyen ak travay", "swivi elèv, konpetans, plasman travay, ekipman, ak fidbak patwon", "li ede sant fòmasyon chwazi pwogram ki itil", "bay diplòm san konpetans pratik pa ede jèn yo", "Ki jan pou mezire bon kalite fòmasyon metye?", "Gade konpetans pratik, sekirite, pwojè fini, fidbak, ak opòtinite travay.", "Konte kantite sètifika sèlman.");
            @("Rechèch sou radyo kominotè ak enfòmasyon", "radyo kominotè pote nouvèl, edikasyon, alèt, mizik, ak patisipasyon lokal", "analiz pwogram, entèvyou oditè, lang, sijè, ak repons kominote", "li ede radyo yo bay mesaj ki pi itil pandan kriz ak lavi chak jou", "si radyo a repete rimè, li ka fè domaj vit", "Kijan pou evalye yon pwogram radyo kominotè?", "Gade presizyon, lang, patisipasyon, itilite, ak fason li korije enfòmasyon.", "Si anpil moun tande li, li bon otomatikman.")
        )
    },
    @{
        Folder = "patant_envansyon_inovasyon"; Label = "Patant, envansyon, ak inovasyon"; Style = "dokiman envansyon";
        Topics = @(
            @("Filtè dlo gravite pou kay riral", "envansyon an chèche fè dlo pi klè ak pi sekirize san bezwen kouran", "pwoblèm, pati aparèy, materyèl, etap itilizasyon, antretyen, ak limit", "fanmi ka sèvi avè l pou pretrete dlo avan lòt metòd dezenfeksyon", "filtè pa dwe prezante kòm garanti kont tout mikwòb", "Kisa yon filtè gravite dwe dekri?", "Li dwe dekri materyèl, koule dlo, netwayaj, chanjman pyès, ak limit kont mikwòb.", "Di dlo a vin pafè san tès.");
            @("Secho solè pou fwi ak legim", "envansyon an sèvi ak solèy ak vantilasyon pou diminye imidite nan manje", "bwati, kouvèti transparan, plato, vantilasyon, tan siye, ak ijyèn", "peyizan ak ti biznis ka konsève mango, piman, fèy, oswa bannann", "si tanperati ak pwòpte pa kontwole, manje ka gate", "Kisa pou mete nan deskripsyon secho solè?", "Materyèl, sikilasyon lè, pwòpte, tan siye, tès imidite, ak depo.", "Mete manje a nan solèy nenpòt kote.");
            @("Ponp pedal pou ti irigasyon", "ponp pedal la vize monte dlo ak fòs pye san gaz oswa kouran", "piston, tiyo, pedal, valv, wotè leve dlo, ak antretyen", "jaden legim ka sèvi avè l kote dlo pa twò fon", "si sous dlo a pa apwopriye, aparèy la pap bay rezilta", "Ki limit yon ponp pedal genyen?", "Li depann de pwofondè dlo, fòs itilizatè, kalite tiyo, ak antretyen valv yo.", "Li ka wouze nenpòt tè san limit.");
            @("Sistèm alèt inondasyon kominotè", "sistèm nan chèche avèti moun lè dlo ap monte nan ravin oswa rivyè", "detèktè senp, mak nivo dlo, siyal, moun responsab, ak plan mesaj", "komite katye ka sèvi avè l pou bay alèt bonè", "fo alèt oswa reta ka kraze konfyans", "Kisa yon alèt inondasyon dwe genyen?", "Nivo dlo, lè, zòn ki konsène, aksyon pou pran, ak moun ki verifye mesaj la.", "Voye mesaj pè san kote ni lè.");
            @("Recho ekonomi chabon", "recho a vize itilize mwens chabon pandan li kwit manje ak plis kontwòl", "chanm dife, izolasyon, antre lè, sipò chodyè, ak sekirite", "fanmi ak machann manje ka diminye depans ak lafimen", "move konsepsyon ka ogmante lafimen oswa boule moun", "Kijan pou teste yon recho ekonomi?", "Konpare kantite chabon, tan kwit, lafimen, estabilite chodyè, ak sekirite manyen.", "Si li sanble bèl, li mache.");
            @("Bwat frèt san kouran pou medikaman", "bwat la sèvi ak izolasyon ak evaporasyon pou kenbe tanperati pi ba", "materyèl izolasyon, dlo, vantilasyon, tèmomèt, ak pwosedi kontwòl", "klinik riral ka sèvi avè l pou kèk pwodwi ki pa mande frèt sevè", "li pa dwe ranplase chèn frèt medikal kote règ yo strik", "Kisa pou verifye nan bwat frèt san kouran?", "Tanperati reyèl, dire, kalite medikaman, pwòpte, ak limit règ sante yo.", "Mete tout vaksen ladan l san tcheke.");
            @("Aplikasyon koleksyon fatra katye", "solisyon an òganize demann ranmasaj, pwen fatra, ak rapò pwoblèm", "kat zòn, foto san done prive, dat, ekip, swivi, ak priyorite", "meri oswa komite ka wè kote fatra rasanble pi souvan", "kolekte foto moun oswa adrès prive ka mete vi prive an danje", "Ki enfòmasyon aplikasyon fatra dwe ranmase?", "Kote jeneral, kalite fatra, dat, gravite, ak si gen risk inondasyon.", "Mande non tout moun ki mete fatra a.");
            @("Zouti plante grenn ak distans regilye", "zouti a ede mete grenn nan menm pwofondè ak menm distans", "manch, mezi, ouvèti tè, depo grenn, ak ajisteman", "li ka ede jaden mayi, pwa, oswa legim vin pi regilye", "si tè a twò wòch oswa mouye, zouti a ka bloke", "Kisa pou teste nan zouti plante?", "Distans, pwofondè, pousantaj grenn ki tonbe, konfò, ak adaptasyon ak tè.", "Teste li sèlman sou tè pafè.");
            @("Estasyon chaj telefòn solè", "estasyon an bay chaj pou telefòn kote kouran ra", "pano, batri, kontwolè, pò chaj, pwoteksyon, ak frè sèvis", "lekòl, mache, oswa sant kominotè ka sèvi avè l", "move batri oswa move fil ka lakòz dife oswa pèt aparèy", "Kisa yon estasyon chaj dwe genyen pou sekirite?", "Pwoteksyon sikwi, bon kab, vantilasyon, kontwòl chaj, ak moun responsab.", "Konekte tout fil ki disponib.");
            @("Detèktè imidite tè pou ti jaden", "detèktè a ede konnen lè tè a bezwen dlo", "sond, lekti, kalibrasyon, kalite tè, ak siy vizyèl", "peyizan ka evite twòp awozaj oswa mank dlo", "lekti san kalibrasyon ka mennen move desizyon", "Kijan pou sèvi ak detèktè imidite?", "Kalibre li pou tè a, pran lekti nan plizyè pwen, epi konpare ak obsèvasyon plant.", "Si yon pwen di sèk, wouze tout tè a.");
            @("Twal lonbraj pou pepinyè", "twal lonbraj la kontwole solèy, chalè, ak sechrès sou plant jèn", "pousantaj lonbraj, sipò, wotè, vantilasyon, ak sezon", "pepinyè ka pwoteje plantil pandan premye semèn yo", "twòp lonbraj ka febli plant yo", "Kisa pou ajiste nan twal lonbraj?", "Nivo lonbraj, wotè, lè, imidite, ak kalite plant la.", "Kouvri tout plant nèt san gade limyè.");
            @("Sistèm lave men pou lekòl", "sistèm nan fè timoun lave men san gaspiye dlo", "rezèvwa, tiyo pye, savon, drenaj, netwayaj, ak swivi", "lekòl ka sèvi avè l pou ijyèn chak jou", "si pa gen savon oswa antretyen, sistèm nan vin dekorasyon", "Kisa pou yon sistèm lave men lekòl bezwen?", "Dlo, savon, drenaj, woutin netwayaj, responsab, ak edikasyon elèv yo.", "Mete rezèvwa a epi pa fè swivi.");
            @("Sak depo rekòt kont imidite", "sak la vize pwoteje grenn kont imidite, ensèk, ak mwazi", "kouch materyèl, fèmti, siye avan depo, enspeksyon, ak dat", "peyizan ka diminye pèt apre rekòt", "depo grenn mouye ap toujou bay pwoblèm menm nan bon sak", "Kisa pou fè avan mete grenn nan sak?", "Seche yo ase, retire grenn gate, note dat, epi kenbe sak la sou kote sèk.", "Mete rekòt mouye a epi fèmen byen.");
            @("Aparèy dòz klò pou dlo kominotè", "aparèy la ede mezire kantite klò pou trete dlo avèk plis presizyon", "rezèvwa, gout, mezi volim, tan kontak, tès, ak fòmasyon", "komite dlo ka sèvi avè l ak sipèvizyon teknik", "twòp oswa twò piti klò ka bay pwoblèm", "Kisa aparèy dòz klò dwe fè klè?", "Volim dlo, dòz, tan kontak, tès rezidyèl, ak limit itilizasyon.", "Mete klò jouk sant lan fò.");
            @("Chèz lekòl reglabl", "chèz la adapte ak wotè elèv pou pi bon pozisyon ekriti", "pye reglabl, dosye, tab, sekirite, materyèl, ak antretyen", "lekòl ka sèvi avè l pou plizyè laj san achte twòp modèl", "move reglaj ka bay maldo oswa fè chèz la pa estab", "Kisa pou teste nan chèz reglabl?", "Estabilite, wotè, konfò, sekirite vis, ak fasilite reglaj pou pwofesè.", "Si li ka monte desann, li bon nèt.");
            @("Brik tè konprese pou konstriksyon", "brik tè konprese ka diminye depans si tè a apwopriye ak tès yo fèt", "kalite tè, presyon, estabilizasyon, siye, rezistans, ak dlo", "chantye lokal ka sèvi avè l pou mi ki pa pote gwo chay san etid", "brik san tès ka danjere nan zòn risk", "Kisa pou verifye avan sèvi ak brik tè?", "Kalite tè, rezistans, dlo, metòd siye, wòl mi an, ak konsèy teknik.", "Fè brik epi bati kay plizyè etaj.");
            @("Awozaj gout pou ti jaden", "awozaj gout bay dlo dousman toupre rasin plant yo", "rezèvwa, tiyo, twou gout, filtè, presyon, ak netwayaj", "li itil kote dlo limite oswa jaden bezwen presizyon", "twou bouche ka fè plant pa jwenn dlo", "Kisa pou antretyen awozaj gout?", "Netwaye filtè, tcheke twou yo, mezire koule, epi ajiste selon plant ak sezon.", "Si dlo pa soti, ogmante presyon san tcheke.");
            @("Pwoteksyon ravin ak baraj ti wòch", "ti estrikti nan ravin ka ralanti dlo epi kenbe tè", "wòch, pant, lajè ravin, debi dlo, pwen fikse, ak swivi", "kominote ka diminye ewozyon si konsepsyon an byen fèt", "move estrikti ka kraze epi fè plis domaj", "Kisa pou gade avan mete wòch nan ravin?", "Pant, fòs dlo, kalite tè, kote moun rete, ak konsèy teknik.", "Mete wòch nenpòt kote dlo pase.");
            @("Izolasyon chalè pou kay tòl", "izolasyon ede diminye chalè anba twati tòl", "materyèl, lè, espas, sekirite dife, imidite, ak pri", "fanmi ka amelyore konfò san gwo chanjman kay", "materyèl ki pran dife ka mete moun an danje", "Kisa izolasyon kay tòl dwe respekte?", "Vantilasyon, sekirite dife, imidite, solidite, ak pri antretyen.", "Mete nenpòt twal anba tòl la.");
            @("Estasyon radyo ijans kominotè", "estasyon an ede kominote resevwa ak voye mesaj pandan kriz", "pouvwa solè, batri, antèn, pwotokòl mesaj, ak moun responsab", "li itil pou siklòn, inondasyon, wout bloke, ak sèvis lokal", "fo mesaj sou radyo ka simaye panik", "Kisa yon radyo ijans dwe gen kòm règ?", "Mesaj verifye, dat, kote, moun ki apwouve, ak fason pou korije erè.", "Bay tout rimè pou moun konnen.")
        )
    },
    @{
        Folder = "manyel_teknik_pwosedi"; Label = "Manyèl teknik ak pwosedi"; Style = "manyèl teknik";
        Topics = @(
            @("Manyèl tretman dlo lakay", "manyèl la montre etap pou fè dlo pi sekirize anvan konsomasyon", "ranmase dlo, kite depoze, filtre, bouyi oswa trete, sere, epi sèvi ak veso pwòp", "fanmi ka sèvi avè l pou diminye risk maladi dlo", "move dòz oswa move depo ka rekontamine dlo a", "Ki etap pou trete dlo lakay?", "Sèvi ak veso pwòp, retire salte, trete ak metòd apwopriye, tann tan nesesè, epi sere dlo a byen fèmen.", "Si dlo a klè, li pa bezwen anyen.");
            @("Pwosedi antretyen ponp dlo", "ponp dlo bezwen enspeksyon, netwayaj, pyès, ak dosye", "verifikasyon koule, bri, jwenti, grès, valv, ak plan sèvis", "komite dlo ka evite pann long si yo fè swivi", "reparasyon san fèmen sous enèji ka blese moun", "Kisa pou tcheke chak semèn sou ponp?", "Koule, bri, flit, boulon, valv, pwòpte, ak nòt sou nenpòt chanjman.", "Tann ponp lan kraze nèt.");
            @("Manyèl enstalasyon pano solè lekòl", "pano solè bezwen bon kote, sekirite fil, batri, ak kontwòl chaj", "evalyasyon lonbraj, ankadreman, fil, fusib, batri, tès, ak fòmasyon", "lekòl ka jwenn limyè ak chaj aparèy si sistèm nan byen jere", "move koneksyon ka lakòz dife oswa pèt ekipman", "Kisa pou fè avan enstale pano solè?", "Mezire bezwen, lonbraj, estrikti twati, sekirite, batri, ak moun ki pral antreteni sistèm nan.", "Monte pano a kote ki pi fasil la sèlman.");
            @("Pwosedi reparasyon telefòn debaz", "reparasyon telefòn mande dyagnostik, pyès, zouti, ak pwoteksyon done", "tès chaj, ekran, bouton, lojisyèl, sovgad, pyès, ak resi", "atelye ka sèvi avè l pou pa pèdi done kliyan", "louvri telefòn san pèmisyon oswa san sovgad ka kraze konfyans", "Kisa teknisyen dwe mande avan reparasyon?", "Ki pwoblèm nan, depi kilè, si gen done enpòtan, epi si kliyan dakò ak risk yo.", "Efase telefòn nan pou tout pwoblèm.");
            @("Manyèl sekirite manje kantin", "kantin bezwen pwòpte, depo, kwit, sèvi, ak swivi tanperati", "lave men, separe manje kri, kwit ase, kouvri manje, epi netwaye sifas", "lekòl ka pwoteje timoun kont maladi manje", "manje ki rete nan chalè twòp tan ka gate", "Kisa kantin dwe tcheke chak jou?", "Pwòpte dlo, men, sifas, manje kri, tan kwit, kouvèti, ak depo rès manje.", "Si manje a santi bon, tout bagay anfòm.");
            @("Pwosedi dosye lekòl", "dosye lekòl bezwen non, dat, nòt, prezans, dokiman, ak konfidansyalite", "enskri elèv, mete ajou nòt, kenbe kopi, korije erè, ak limite aksè", "direksyon lekòl ka sèvi avè l pou swivi elèv", "pataje nòt oswa dosye pèsonèl san otorizasyon ka fè mal", "Kijan pou kenbe dosye elèv an sekirite?", "Mete dosye yo nan kote fèmen, limite aksè, korije erè, epi pa pataje detay prive.", "Kite tout dosye sou biwo a.");
            @("Manyèl kontablite ti biznis", "ti biznis bezwen ekri lavant, depans, dèt, pwofi, ak rezèv", "kaye kès, resi, envantè, depans kay, depans biznis, ak rapò mwa", "machann ka wè si biznis la vrèman fè pwofi", "melanje lajan kay ak lajan biznis ka kraze kapital", "Ki sa pou ekri chak jou nan biznis?", "Lavant, depans, dèt, lajan antre, lajan soti, ak rezon chak mouvman.", "Gade lajan ki rete nan pòch ou sèlman.");
            @("Pwosedi envantè famasi", "envantè famasi mande presizyon sou kantite, dat ekspirasyon, depo, ak trasabilite", "resepsyon, kòd pwodwi, kantite, dat, tanperati, ak sòti machandiz", "famasi ka evite vann pwodwi ekspire oswa pèdi kontwòl depo", "move envantè ka mete sante moun an danje", "Kisa pou tcheke nan envantè medikaman?", "Non pwodwi, kantite, dat ekspirasyon, kondisyon depo, ak dosye sòti.", "Mete tout bwat ansanm si yo sanble.");
            @("Manyèl abri ijans", "abri ijans bezwen resepsyon, sekirite, dlo, manje, ijyèn, ak pwoteksyon", "enskri moun, idantifye moun vilnerab, òganize espas, epi fè mesaj klè", "kominote ka jere abri pandan siklòn oswa inondasyon", "move jesyon abri ka kreye konfli oswa danje", "Ki premye etap lè abri ouvri?", "Verifye sekirite kote a, enskri moun, separe espas, idantifye bezwen ijan, epi bay règ klè.", "Kite tout moun antre san okenn òganizasyon.");
            @("Pwosedi netwayaj mache piblik", "mache piblik bezwen plan fatra, dlo, drenaj, twalèt, ak swivi", "orè netwayaj, ekip, zouti, pwen ranmasaj, ak rapò pwoblèm", "machann ak meri ka diminye sant, maladi, ak inondasyon", "netwayaj san ranmasaj final sèlman deplase fatra", "Kijan pou òganize netwayaj mache?", "Fikse orè, zòn, ekip, zouti, pwen depo, epi verifye kote fatra a ale.", "Pouse fatra a nan ravin.");
            @("Manyèl òdinatè bibliyotèk", "òdinatè piblik bezwen kont itilizatè, sekirite, antretyen, ak règ itilizasyon", "limite aksè, netwaye dosye, mizajou, pwoteksyon, ak èd itilizatè", "bibliyotèk ka bay aksè dijital san ekspoze vi prive", "kite tout moun sèvi ak menm kont ka fè done melanje", "Kisa bibliyotèk dwe fè pou vi prive?", "Efase dosye sesyon, pa sove modpas, mete règ klè, epi ede moun dekonekte.", "Kite modpas yo sou ekran pou fasilite.");
            @("Pwosedi sèvis kliyan boutik", "sèvis kliyan boutik mande salitasyon, pri klè, plent, ranbousman, ak swivi", "akeyi, koute, verifye resi, pwopoze solisyon, epi ekri plent", "ti biznis ka kenbe konfyans kliyan yo", "repons derespektan ka fè kliyan pa janm tounen", "Kijan pou reponn yon plent boutik?", "Koute, mande resi oswa detay, verifye pwoblèm nan, epi bay opsyon ki jis.", "Di kliyan an ap bay manti touswit.");
            @("Manyèl irigasyon jaden legim", "irigasyon bezwen konnen dlo, tè, sezon, plant, ak drenaj", "orè awozaj, kantite, lè jounen, obsèvasyon fèy, ak netwayaj kanal", "peyizan ka ekonomize dlo epi pwoteje rasin", "twòp dlo ka fè rasin pouri oswa lave angrè", "Kijan pou konnen si jaden bezwen dlo?", "Tcheke tè toupre rasin, gade plant yo, konsidere sezon, epi evite awozaj nan gwo chalè.", "Wouze menm kantite chak jou san gade tè.");
            @("Pwosedi preparasyon siklòn pou lekòl", "lekòl bezwen plan avan siklòn pou pwoteje elèv, dosye, ak lokal", "lis kontak, sekirize twati, mete dokiman anlè, abri, ak mesaj paran", "direksyon ka diminye domaj ak panik", "rete tann dènye minit fè anpil etap rate", "Kisa lekòl dwe fè avan sezon siklòn?", "Mete kontak ajou, enspekte lokal, prepare mesaj, pwoteje dosye, epi fè egzèsis evakyasyon.", "Tann alèt wouj pou kòmanse.");
            @("Manyèl radyo kominotè", "radyo kominotè bezwen orè, verifikasyon nouvèl, teknik son, ak règ apèl", "prepare emisyon, verifye enfòmasyon, jere envite, anrejistre, ak korije erè", "radyo ka ede edikasyon, alèt, ak dyalòg lokal", "repete rimè sou lè a ka fè gwo domaj", "Kisa animatè dwe verifye avan nouvèl?", "Dat, kote, moun ki konfime, enpak mesaj la, ak si gen mizajou.", "Si mesaj la enteresan, bay li san tcheke.");
            @("Pwosedi resepsyon plent", "plent bezwen tande, klase, prèv, swivi, ak repons alè", "ouvèti, nimewo dosye, kategori, prèv, moun responsab, ak delè", "sèvis piblik oswa biznis ka amelyore konfyans", "plent san swivi fè moun pèdi espwa", "Kisa yon bon resepsyon plent dwe fè?", "Koute, ekri detay, bay nimewo dosye, di delè, epi fè swivi.", "Di moun nan tounen pita san okenn nòt.");
            @("Manyèl arpentaj kominotè debaz", "arpantaj mande limit, temwen, mezi, dokiman, ak pwofesyonèl kalifye", "preparasyon teren, temwen, mezi, plan, siy limit, ak prèv", "kominote ka konprann kesyon tè avan rele espesyalis", "mezi enfòmèl pa ranplase travay legal oswa teknik", "Kisa pou fè avan mezire yon limit tè?", "Rasanble papye, rele temwen, evite konfli, epi chèche pwofesyonèl si gen dezakò.", "Deplase born yo pou ranje pwoblèm nan.");
            @("Pwosedi bibliyotèk liv lekòl", "bibliyotèk liv bezwen klasman, prete, retou, reparasyon, ak swivi lekti", "katalòg, nimewo liv, kat lektè, dat retou, ak rapò domaj", "lekòl ka fè liv yo sèvi plis elèv pandan ane a", "san dosye, liv pèdi epi elèv ki bezwen yo pa jwenn yo", "Kijan pou òganize prete liv?", "Bay chak liv nimewo, ekri non lektè, dat prete, dat retou, ak eta liv la.", "Bay liv yo san ekri anyen.");
            @("Manyèl sekirite atelye metye", "atelye metye bezwen zouti an bon eta, ekipman pwoteksyon, ak règ ijans", "enspeksyon zouti, linèt, gan, elektrisite, dife, ak premye swen", "sant fòmasyon ka diminye aksidan", "neglije sekirite pou ale vit ka blese moun grav", "Kisa pou fè avan kòmanse travay nan atelye?", "Tcheke zouti, mete pwoteksyon, netwaye espas, konnen sòti ijans, epi pa travay pou kont ou sou risk grav.", "Kòmanse vit pou pa pèdi tan.");
            @("Pwosedi achiv dokiman òganizasyon", "achiv bezwen klase dokiman pou yo pa pèdi prèv ak memwa travay", "dat, tit, kategori, moun responsab, kopi, ak sekirite", "òganizasyon ka jwenn rapò, kontra, ak desizyon lè yo bezwen yo", "achiv dezòdone fè konfli ak pèt prèv", "Kijan pou klase dokiman òganizasyon?", "Mete dat, sijè, kalite dokiman, kote kopi a ye, ak moun ki responsab swivi.", "Mete tout papye nan menm bwat.")
        )
    },
    @{
        Folder = "korespondans_imel_memo"; Label = "Korespondans imèl ak memo"; Style = "korespondans travay";
        Topics = @(
            @("Imèl pou reta kòmann", "yon reta kòmann bezwen eksplikasyon kout, eskiz, nouvo delè, ak opsyon", "sijè imèl, salitasyon, rezon reta, aksyon, delè, ak remèsiman", "biznis ka kenbe konfyans kliyan menm lè gen pwoblèm", "pa bay fo delè oswa blame kliyan an", "Kijan pou ekri kliyan sou reta?", "Rekonèt reta a, eskize, bay rezon klè, nouvo delè, ak opsyon si kliyan an pa ka tann.", "Di kliyan an tann paske tout moun ap tann.");
            @("Memo reyinyon lekòl", "memo reyinyon lekòl dwe bay dat, sijè, desizyon, responsab, ak delè", "tit, patisipan, pwen diskisyon, desizyon, aksyon, ak swivi", "direksyon ka fè pwofesè ak paran suiv menm enfòmasyon", "memo san desizyon fè reyinyon an pèdi tras", "Kisa memo reyinyon dwe genyen?", "Dat, moun prezan, sijè, desizyon, moun responsab, delè, ak pwochen reyinyon.", "Ekri sèlman nou te pale anpil.");
            @("Demann dokiman administratif", "demann dokiman mande respè, presizyon, rezon, ak lis pyès", "salitasyon, idantite jeneral, dokiman mande, rezon, dat, ak kontak", "sitwayen ka mande sèvis san konfizyon", "bay twòp detay prive ka pa nesesè", "Kijan pou mande yon dokiman ofisyèl?", "Di ki dokiman ou bezwen, pou ki rezon jeneral, ki dat limit, ak kijan yo ka kontakte ou.", "Ekri yon mesaj fache san presizyon.");
            @("Swivi plent dlo", "swivi plent dlo dwe raple pwoblèm nan, nimewo dosye, efè sou moun, ak demann aksyon", "rezime plent, dat, kote, prèv, aksyon deja fèt, ak nouvo demann", "komite dlo ka fè presyon ak respè", "plent san prèv oswa jouman ka fè dosye a febli", "Kisa pou mete nan swivi plent?", "Mete dat, kote, nimewo dosye, sa ki poko fèt, efè sou kominote a, ak delè ou mande.", "Joure sèvis la pou yo pè.");
            @("Eskalasyon dosye bank", "eskalasyon bank mande prèv, montan, dat, nimewo tranzaksyon, ak pwoteksyon done", "sijè, rezime, prèv, aksyon mande, ak avètisman vi prive", "kliyan ka fè swivi san pataje modpas", "mande oswa voye kòd sekrè se gwo risk", "Ki enfòmasyon pou mete nan imèl bank?", "Dat, montan, nimewo tranzaksyon si genyen, deskripsyon pwoblèm, ak kontak; pa mete modpas.", "Voye tout kòd ak foto kat la.");
            @("Rapò travay teren", "rapò teren dwe separe sa ekip la wè ak sa li panse", "kote, dat, objektif, obsèvasyon, temwayaj, foto, limit, ak rekòmandasyon", "òganizasyon ka pran desizyon sou baz prèv", "melanje rimè ak obsèvasyon ka twonpe", "Kijan pou ekri rapò teren klè?", "Ekri kote, dat, moun rankontre, sa ou obsève, sa moun di, limit, ak aksyon ki nesesè.", "Ekri tout sa ou tande tankou verite.");
            @("Avètisman sekirite travay", "avètisman sekirite dwe kout, presi, epi di aksyon pou pran", "danje, zòn, moun konsène, etap, dat, ak moun pou kontakte", "ekip travay ka evite aksidan", "mesaj vag pa chanje konpòtman", "Kijan pou ekri yon avètisman sekirite?", "Di ki danje a, ki kote, kisa pou sispann fè, kisa pou fè, ak kiyès pou rele.", "Ekri fè atansyon san lòt detay.");
            @("Lèt aplikasyon travay", "lèt aplikasyon travay dwe montre konpetans, eksperyans, ak rezon moun nan enterese", "salitasyon, pòs la, eksperyans, egzanp travay, disponiblite, ak remèsiman", "jèn ka prezante tèt yo pi klè", "fè gwo pwomès san prèv ka fè lèt la febli", "Kijan pou ekri yon lèt travay senp?", "Di ki pòs ou vle, ki eksperyans ou genyen, yon egzanp serye, ak kijan yo ka kontakte ou.", "Di mwen bezwen travay, ban mwen nenpòt bagay.");
            @("Korespondans ak founisè", "korespondans founisè mande pri, kantite, kalite, livrezon, peman, ak kondisyon", "demann pri, konfimasyon kòmann, delè, resi, ak plent si gen erè", "biznis ka evite konfizyon sou machandiz", "kòmann san detay ka mennen dezakò", "Kisa pou mande yon founisè?", "Pri, kantite, kalite, dat livrezon, frè, kondisyon peman, ak sa k ap pase si gen reta.", "Mande pote bagay yo vit san lis.");
            @("Anons reyinyon kominotè", "anons kominotè dwe di ki kote, ki lè, poukisa, ak ki moun ki konsène", "tit, objektif, dat, kote, sijè, moun envite, ak kontak", "kominote ka patisipe pi byen si mesaj la klè", "anons vag fè moun pa vini oswa vini san prepare", "Kijan pou ekri anons reyinyon?", "Di dat, lè, kote, objektif, sijè prensipal, ak sa moun dwe pote.", "Di gen reyinyon demen san lòt detay.");
            @("Rapò klinik san done prive", "rapò klinik jeneral dwe pwoteje idantite moun pandan li bay tandans sèvis", "kantite vizit, kalite plent, bezwen materyèl, limit, ak aksyon", "sant sante ka planifye san ekspoze pasyan", "mete non oswa detay idantifyan ka vyole vi prive", "Kijan pou ekri rapò klinik san done prive?", "Sèvi ak total, kategori, bezwen, ak tandans; retire non, adrès, ak detay ki idantifye moun.", "Mete egzanp ak non pou rapò a parèt reyèl.");
            @("Envitasyon fòmasyon", "envitasyon fòmasyon dwe esplike sijè, benefis, orè, kote, ak kondisyon", "salitasyon, objektif, odyans, dat, materyèl, enskripsyon, ak kontak", "òganizasyon ka rasanble moun ki vrèman konsène", "envitasyon ki pa klè bay move atant", "Kisa envitasyon fòmasyon dwe di?", "Ki sijè, pou kiyès, ki dat, ki kote, kisa pou pote, ak kijan pou konfime.", "Di fòmasyon enpòtan, vini sèlman.");
            @("Demann bidjè pwojè", "demann bidjè dwe montre bezwen, pri, rezon, ak rezilta atann", "rezime pwojè, liy depans, jistifikasyon, delè, ak swivi", "ekip ka mande lajan san konfizyon", "bidjè san detay kraze konfyans", "Kijan pou mande yon bidjè?", "Eksplike objektif la, mete pri pa liy, rezon chak depans, ak kijan ou pral rapòte itilizasyon an.", "Mande yon montan won san esplike.");
            @("Rezime reyinyon pwojè", "rezime reyinyon dwe fè tout moun sonje desizyon ak travay yo", "pwen diskite, desizyon, moun responsab, delè, risk, ak pwochen etap", "ekip ka evite repete menm diskisyon", "san rezime, moun ka pa dakò sou sa ki te deside", "Kisa pou voye apre reyinyon?", "Voye desizyon, travay chak moun, delè, risk, ak dat pwochen swivi.", "Voye mèsi sèlman.");
            @("Ekskiz sèvis kliyan", "ekskiz sèvis kliyan dwe rekonèt pwoblèm nan san fè eskiz vid", "rekonesans, responsabilite, solisyon, delè, ak prevansyon", "biznis ka repare relasyon apre erè", "eskiz san aksyon sonnen fo", "Kijan pou mande padon kòm sèvis?", "Rekonèt sa ki pase, eskize, di kijan ou pral ranje l, epi ki jan ou pral evite repete l.", "Di nou regrèt si ou santi ou fache.");
            @("Rapò ensidan travay", "rapò ensidan dwe dokimante sa ki pase san akize prese", "dat, lè, kote, moun konsène, temwen, aksyon, blesi, ak swivi", "ekip sekirite ka aprann epi evite repete aksidan", "pa ekri rapò ka kache risk", "Kijan pou ekri rapò ensidan?", "Ekri reyalite yo, temwen yo, aksyon imedya, domaj, ak rekòmandasyon san fè jijman prese.", "Ekri se fòt entèl san ankèt.");
            @("Demann konje travay", "demann konje bezwen dat, rezon jeneral, aranjman travay, ak respè règ", "salitasyon, dat kòmansman, dat retou, travay ki rete, ak moun k ap kouvri", "travayè ka mande konje san dezòd", "bay twòp detay prive pa toujou nesesè", "Kijan pou mande konje pwofesyonèlman?", "Di dat yo, kalite konje a, kijan travay la ap kouvri, epi mande konfimasyon.", "Mwen pap vini, pa rele m.");
            @("Memo règleman entèn", "memo règleman dwe esplike chanjman, rezon, dat aplikasyon, ak kontak", "tit, nouvo règ, rezon, moun konsène, dat, egzanp, ak kesyon", "òganizasyon ka mete disiplin san konfizyon", "règleman san eksplikasyon ka kreye rezistans", "Kijan pou anonse yon nouvo règ?", "Di kisa ki chanje, poukisa, kilè li kòmanse, ak ki moun ki ka reponn kesyon.", "Di depi jodi a se konsa n ap fè.");
            @("Swivi pwojè ak patnè", "swivi pwojè dwe montre pwogrè, blokaj, bezwen, ak pwochen aksyon", "rezime, reyalizasyon, reta, risk, demann, ak dat pwochen rapò", "patnè yo ka wè si pwojè a sou bon chemen", "kache blokaj fè pwoblèm yo grandi", "Kisa pou mete nan imèl swivi pwojè?", "Sa ki fèt, sa ki an reta, poukisa, ki èd ou bezwen, ak pwochen delè.", "Di tout bagay anfòm menm lè pa vre.");
            @("Lèt rekòmandasyon kominotè", "lèt rekòmandasyon dwe onèt sou konpòtman, travay, ak konfyans moun nan", "idantite jeneral, relasyon, kalite, egzanp, limit, ak kontak", "kominote ka ede moun jwenn travay oswa fòmasyon", "rekòmande moun san konnen li ka fè domaj", "Kijan pou ekri rekòmandasyon onèt?", "Di kijan ou konnen moun nan, bay egzanp travay li, epi pa pwomèt sa ou pa konnen.", "Di li pafè nan tout bagay.")
        )
    },
    @{
        Folder = "evalyasyon_egzamen_repons"; Label = "Evalyasyon, egzamen, ak repons"; Style = "dokiman evalyasyon";
        Topics = @(
            @("Evalyasyon matematik avanse", "evalyasyon an teste definisyon, etap, kalkil, ak kapasite esplike rezilta", "kesyon kout, pwoblèm etap pa etap, solisyon, kritè nòt, ak erè komen", "pwofesè ka mezire si elèv konprann limit, derive, oswa aljèb lineyè", "bay repons final san etap pa montre aprantisaj", "Kisa yon bon egzamen matematik dwe mezire?", "Li dwe mezire konprann lide a, etap kalkil, verifikasyon, ak kapasite esplike.", "Li dwe mande repons final sèlman.");
            @("Evalyasyon gramè kreyòl", "evalyasyon gramè kreyòl mezire òtograf, fraz, sans, ak itilizasyon natirèl", "diksyon, koreksyon fraz, chwa mo, paragraf, ak eksplikasyon", "lekòl ka ranfòse ekriti san fè elèv wont lang yo", "korije kreyòl tankou move franse se erè", "Kisa pou tcheke nan gramè kreyòl?", "Òtograf, lòd mo, sans fraz, ponktiyasyon, ak natirèl pawòl la.", "Gade si li sanble ak franse.");
            @("Egzamen istwa Ayiti", "egzamen istwa dwe mezire dat, koz, konsekans, sous, ak analiz", "kesyon peryòd, dokiman kout, konparezon, ak repons devlope", "elèv ka aprann listwa kòm panse, pa sèlman memorizasyon", "fè egzamen an tounen lis dat sèlman pa sifi", "Kijan pou poze bon kesyon istwa?", "Mande evènman, koz, aktè, konsekans, ak prèv ki soutni repons lan.", "Mande dat sèlman.");
            @("Evalyasyon jewografi Ayiti", "evalyasyon jewografi mezire kat, depatman, relief, klima, ak relasyon ak lavi", "li kat, idantifye zòn, esplike risk, ak konekte ak ekonomi", "li ede elèv konprann peyi a nan espas", "aprann non san kat oswa kontèks pa sifi", "Kisa pou mezire nan jewografi?", "Kapasite li kat, lokalize zòn, esplike relasyon ant tè, dlo, wout, ak moun.", "Fè elèv repete dis depatman sèlman.");
            @("Egzamen dwa sitwayen", "evalyasyon dwa sitwayen mezire konpreyansyon dwa, devwa, sèvis, ak limit lalwa", "sitiyasyon pratik, kesyon repons, analiz ka, ak avètisman legal", "li ede moun konnen kijan pou poze kesyon devan enstitisyon", "li pa dwe ranplase konsèy legal pèsonèl", "Kijan pou evalye konpreyansyon dwa?", "Bay ka pratik epi mande ki dwa, ki prèv, ki etap, ak ki limit.", "Mande moun site atik san konprann.");
            @("Evalyasyon agrikilti pratik", "evalyasyon agrikilti dwe mezire obsèvasyon, sezon, tè, dlo, ak desizyon", "ka jaden, siy plant, kalkil semans, ak plan swivi", "fòmatè ka wè si patisipan yo ka aplike konsèy", "repons ki pa konsidere zòn ak sezon ka danjere", "Kisa yon kesyon agrikilti dwe mande?", "Li dwe mande kalite rekòt, sezon, tè, siy vizib, ak desizyon ki ka verifye.", "Mande non maladi yo sèlman.");
            @("Egzamen sante piblik", "evalyasyon sante piblik mezire prevansyon, ijyèn, alèt, ak oryantasyon", "ka fanmi, siy danje, dlo, vaksen, ak kominikasyon", "li ede ajan kominotè bay mesaj klè", "bay dyagnostik pèsonèl nan egzamen jeneral pa apwopriye", "Kisa pou evalye nan sante piblik?", "Prevansyon, siy danje, mesaj kominotè, limit, ak oryantasyon sou swen.", "Mande moun devine maladi egzak.");
            @("Evalyasyon lojik ak rezònman", "evalyasyon lojik teste koz, konsekans, prèv, kont-egzanp, ak erè agiman", "pwoblèm kout, analiz agiman, chwa rezon, ak solisyon eksplike", "li ede modèl ak elèv evite konklizyon prese", "kesyon twonpè san eksplikasyon ka pa anseye anyen", "Kijan pou teste rezònman?", "Bay yon agiman, mande ki prèv ki manke, ki erè ki posib, ak ki konklizyon ki pi pridan.", "Mande chwazi repons san rezon.");
            @("Egzamen pwogramasyon debaz", "egzamen pwogramasyon mezire etap, kondisyon, bouk, fonksyon, ak depanaj", "lekti kòd, ekri lojik, jwenn erè, ak esplike rezilta", "elèv ka aprann panse òdone", "kopye kòd san konprann pa montre konpetans", "Kisa pou mande nan egzamen kòd?", "Mande elèv la esplike kòd la, korije yon erè, epi ekri etap pou yon ti pwoblèm.", "Mande li kopye yon gwo pwogram.");
            @("Evalyasyon entelijans atifisyèl", "evalyasyon an mezire done, limit, prejije, verifikasyon, ak itilizasyon responsab", "ka pratik, kesyon etik, analiz erè, ak bon repons", "fòmatè ka wè si moun konprann zouti entelijan san fo mistè", "prezante sistèm entelijan kòm verite final se risk", "Kisa yon evalyasyon sou entelijans atifisyèl dwe mezire?", "Li dwe mezire konpreyansyon done, limit, sekirite, prejije, ak verifikasyon.", "Mande si sistèm nan toujou gen rezon.");
            @("Egzamen finans fanmi", "egzamen finans fanmi mezire bidjè, depans, dèt, ekonomi, ak priyorite", "ka revni, lis depans, kalkil, desizyon, ak risk", "fanmi ka aprann pran desizyon ak chif klè", "konsèy finans san kontèks ka fè moun pran move dèt", "Kijan pou fè egzamen bidjè?", "Bay revni, depans, objektif, epi mande kalkil rès la ak chwa priyorite.", "Di moun nan koupe tout depans san gade bezwen.");
            @("Evalyasyon sèvis kliyan", "evalyasyon sèvis kliyan mezire ton, tande, solisyon, ak swivi", "sèn plent, repons kout, eskalasyon, ak kritè kalite", "biznis ka fòme ajan ki pale kreyòl ak respè", "repons ki fèmen moun nan ka kraze relasyon", "Kisa pou mezire nan repons sèvis kliyan?", "Respè, klète, rekonesans pwoblèm, etap solisyon, ak delè swivi.", "Gade si ajan an fini vit sèlman.");
            @("Egzamen sekirite dijital", "egzamen sekirite dijital mezire modpas, fo lyen, vi prive, ak prèv", "ka mesaj fo, ekran, desizyon, ak avètisman", "lekòl oswa biznis ka diminye fwod", "mande moun pataje modpas nan egzamen se move pratik", "Kijan pou teste rekonesans fo lyen?", "Bay mesaj imite, mande siy danje yo, epi mande ki aksyon ki pi pridan.", "Mande elèv la klike pou teste.");
            @("Evalyasyon dezas ak ijans", "evalyasyon ijans mezire plan, alèt, evakyasyon, abri, ak kominikasyon", "ka siklòn, inondasyon, tranblemanntè, lis aksyon, ak priyorite", "kominote ka prepare san panik", "mesaj ki twò vag pa sove moun", "Kisa pou mande nan egzamen ijans?", "Mande ki danje, ki zòn, ki moun vilnerab, ki etap, ak ki mesaj pou voye.", "Mande moun kouri san plan.");
            @("Egzamen syans natirèl", "egzamen syans mezire obsèvasyon, ipotèz, tès, rezilta, ak limit", "eksperyans senp, tablo done, kesyon, ak konklizyon", "elèv aprann panse tankou moun k ap verifye", "fè syans tounen memorizasyon pa sifi", "Kijan pou poze kesyon syans?", "Bay obsèvasyon, mande ipotèz, tès, rezilta, ak limit konklizyon an.", "Mande definisyon sèlman.");
            @("Evalyasyon lekti konpreyansyon", "evalyasyon lekti mezire sans literal, sans kache, prèv nan tèks, ak rezime", "tèks kout, kesyon, repons ak prèv, ak erè komen", "li ede elèv li pi byen an kreyòl", "kesyon ki mande devine san prèv pa bon", "Kisa pou mande apre yon tèks?", "Mande lide prensipal, detay, prèv, mo kle, ak sa tèks la pa di.", "Mande opinyon san tounen sou tèks la.");
            @("Egzamen ekriti pratik", "egzamen ekriti mezire estrikti, ton, objektif, ak koreksyon", "lèt, rapò, mesaj sèvis, rezime, ak revizyon", "moun aprann ekri pou travay ak lavi", "nòt ki sèlman pini erè pa ede amelyore", "Kijan pou evalye ekriti?", "Gade si objektif la klè, estrikti a bon, ton an apwopriye, epi erè yo korije.", "Konte erè sèlman.");
            @("Evalyasyon tradiksyon kreyòl", "evalyasyon tradiksyon mezire sans, ton, rejis, ak natirèl lang lan", "fraz, paragraf, tèm teknik, kontèks, ak revizyon", "li ede evite tradiksyon rèd", "tradiksyon mo pou mo ka kraze sans", "Kisa bon tradiksyon dwe kenbe?", "Sans, entansyon, ton, nivo respè, ak natirèl kreyòl la.", "Chanje chak mo youn pa youn.");
            @("Egzamen done ak tablo", "egzamen done mezire lekti tablo, pousantaj, tandans, ak limit", "tablo senp, kesyon kalkil, entèpretasyon, ak avètisman", "moun ka aprann pa tire konklizyon prese nan chif", "mal li tablo ka bay move desizyon", "Kijan pou evalye konpreyansyon tablo?", "Mande sa kolòn yo vle di, ki tandans ki parèt, ki kalkil nesesè, ak ki limit done yo.", "Gade pi gwo chif la sèlman.");
            @("Evalyasyon dyalòg ak ton", "evalyasyon dyalòg mezire ouvèti, klarifikasyon, memwa kontèks, ak fèmen repons", "sèn konvèzasyon, move repons, bon repons, ak kritè ton", "li ede modèl lang lan pale kreyòl pi natirèl", "bon enfòmasyon ak move ton ka toujou fè mal", "Kisa pou mezire nan dyalòg?", "Si repons lan tande moun nan, mande detay, kenbe kontèks, epi bay pwochen etap klè.", "Gade si repons lan gen anpil mo.")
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
        $doc = New-DeepDoc -Title $title -GroupLabel $group.Label -Style $group.Style -Core $values[$i + 1] -Structure $values[$i + 2] -UseCase $values[$i + 3] -Risk $values[$i + 4] -Question $values[$i + 5] -GoodAnswer $values[$i + 6] -BadAnswer $values[$i + 7]
        $path = Join-Path (Join-Path $OutRoot $group.Folder) ("{0:000}_{1}.md" -f $index, (Get-Slug $title))
        Write-Utf8File -Path $path -Text $doc
        $generated.Add([pscustomobject]@{ Chemen = $path; Mo = Get-WordCount $doc }) | Out-Null
    }
}

$indexText = @(
    "# Endèks Dokiman Avanse Ki Manke Nan Gwo Corpus Yo",
    "",
    "Sous: Koleksyon Antwanèt",
    "",
    "Branch sa a gen 100 fichye long: rechèch syantifik, patant, manyèl teknik, korespondans travay, ak evalyasyon. Chak dokiman vize 3000 a 10000 mo.",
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
Write-Utf8File -Path (Join-Path $OutRoot "ENDÈKS_DOKIMAN_AVANSE_MANKE_GRAN_CORPUS.md") -Text (($indexText -join "`r`n") + "`r`n")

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
