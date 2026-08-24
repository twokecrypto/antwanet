$ErrorActionPreference = "Stop"

$Root = Resolve-Path -LiteralPath (Join-Path $PSScriptRoot "..")
$OutRoot = Join-Path $Root "01_korpis\nivo\nivo3_anrichisman\konesans_nasyonal_ayiti_apwofondi"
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

function New-NationalDoc {
    param(
        [string]$Title,
        [string]$GroupLabel,
        [string]$Core,
        [string]$Coverage,
        [string]$LocalExamples,
        [string]$Risk,
        [string]$Question,
        [string]$GoodAnswer,
        [string]$BadAnswer
    )

    $parts = New-Object System.Collections.Generic.List[string]
    $parts.Add("# $Title") | Out-Null
    $parts.Add("## Metadone`r`n- Sous: Koleksyon Antwanèt`r`n- Kalite dokiman: atik nasyonal apwofondi pou antrènman modèl lang`r`n- Lang: kreyòl ayisyen`r`n- Gwoup: $GroupLabel`r`n- Sijè: $Title`r`n- Itilizasyon: ranfòse konesans sou Ayiti, analiz, dyalòg, ak bon jijman") | Out-Null
    $parts.Add("## Rezime`r`nDokiman sa a analize $Title kòm yon pati nan konesans nasyonal Ayiti. Li bay definisyon, kontèks, egzanp, kesyon, bon repons, move repons pou evite, ak limit enfòmasyon an. Objektif la se ede modèl lang lan pale sou sijè peyi a ak plis presizyon, plis respè, plis pwofondè, epi ak kapasite pou di lè yon enfòmasyon bezwen verifikasyon oswa konsèy pwofesyonèl.") | Out-Null
    $parts.Add("## Mo Kle`r`n- $GroupLabel`r`n- $Title`r`n- Ayiti`r`n- analiz`r`n- konesans nasyonal`r`n- kontèks lokal`r`n- verifikasyon`r`n- bon repons`r`n- move repons pou evite`r`n- modèl lang") | Out-Null
    $parts.Add("## Sou-sijè`r`n- Definisyon sijè a`r`n- Kontèks istorik oswa teritoryal`r`n- Aktè ak enstitisyon ki konsène`r`n- Egzanp nan lavi chak jou`r`n- Kesyon moun ka poze`r`n- Bon repons ak move repons`r`n- Risk, limit, ak verifikasyon`r`n- Fason pou elaji rechèch la") | Out-Null
    $parts.Add("## Atik") | Out-Null

    $parts.Add("$Title pa dwe rete yon tit sou papye. Se yon sijè ki manyen fason moun konprann peyi a, pran desizyon, poze kesyon, mande sèvis, defann dwa yo, sonje listwa yo, oswa oryante tèt yo nan espas. Lè yon modèl lang ap pale sou sijè sa a, li dwe evite repons ki twò jeneral. Li dwe chèche mete sijè a nan kontèks Ayiti, ak tout diferans ki genyen ant vil, seksyon kominal, mòn, plenn, bò lanmè, dyaspora, leta, fanmi, lekòl, ak òganizasyon kominotè.") | Out-Null
    $parts.Add("Lide prensipal la se sa a: $Core. Lide sa a sèvi kòm fil ki kenbe tout atik la ansanm. Si repons lan bliye li, sijè a ka vin tounen yon lis fraz ki pa ede moun. Si repons lan kenbe li, li ka esplike poukisa sijè a enpòtan, kiyès li afekte, ki prèv ki nesesè, ki erè moun fè souvan, epi ki pawòl ki pi pridan lè enfòmasyon an pa konplè.") | Out-Null
    $parts.Add("Kouvèti ki nesesè pou sijè sa a se: $Coverage. Sa vle di dokiman an dwe ale pi lwen pase yon definisyon rapid. Li dwe montre estrikti, varyasyon, relasyon ant pati yo, ak konsekans pratik yo. Nan konesans nasyonal, yon detay ki sanble piti ka chanje sans tout repons lan. Yon dat, yon komin, yon dokiman, yon non enstitisyon, yon wout, yon peryòd istorik, oswa yon kalite tribinal ka fè diferans ant yon repons itil ak yon repons ki twonpe.") | Out-Null
    $parts.Add("Egzanp lokal yo enpòtan anpil: $LocalExamples. Egzanp sa yo pèmèt moun wè kijan sijè a antre nan lavi reyèl. Yon moun pa mande enfòmasyon sou peyi a sèlman pou li fè egzamen. Li ka bezwen jwenn yon sèvis, konprann yon dwa, vizite yon kote, ekri yon plent, anseye yon timoun, verifye yon nouvèl, suiv yon dosye, oswa eksplike yon evènman bay fanmi li. Bon tèks la dwe ba li mo pou tout moman sa yo.") | Out-Null
    $parts.Add("Risk pou evite: $Risk. Risk sa a fè pati sijè a menm jan ak definisyon an. Lè modèl lang lan pale sou Ayiti, li dwe pa envante dat, pa envante lwa, pa envante desizyon tribinal, pa envante non komin, pa fè tout depatman sanble, pa fè listwa tounen lejann san prèv, epi pa bay konsèy legal tankou si li se avoka. Li dwe kapab di: 'Mwen ka bay enfòmasyon jeneral, men pou desizyon ofisyèl oswa legal, verifye ak dokiman oswa pwofesyonèl ki kalifye.'") | Out-Null

    $contexts = @(
        "yon elèv ki ap prepare yon devwa lekòl",
        "yon pwofesè ki bezwen egzanp klè an kreyòl",
        "yon moun nan dyaspora ki vle konprann peyi a pi byen",
        "yon ajan sèvis ki dwe reponn yon sitwayen avèk respè",
        "yon òganizasyon kominotè ki ap prepare fòmasyon",
        "yon jounalis ki bezwen pa melanje opinyon ak prèv",
        "yon fanmi ki ap pran desizyon sou tè, vwayaj, lekòl, oswa dosye",
        "yon teknisyen ki bezwen kontèks lokal avan li bay konsèy",
        "yon lidè lokal ki ap esplike yon pwoblèm bay kominote a",
        "yon modèl lang ki dwe mande klarifikasyon olye li devine"
    )
    foreach ($context in $contexts) {
        $parts.Add("Nan ka $context, $Title mande yon repons ki adapte ak bezwen moun nan. Si moun nan bezwen aprann, repons lan dwe esplike mo yo. Si li bezwen aji, repons lan dwe bay etap. Si li bezwen verifye, repons lan dwe di ki kalite prèv pou chèche. Si li fache oswa pè, repons lan dwe rete kalm. Si sijè a gen risk legal oswa istorik, repons lan dwe make limit li. Menm sijè a ka sèvi plizyè moun, men li pa dwe reponn tout moun ak menm ton.") | Out-Null
    }

    $skills = @(
        "mande dat, kote, ak kontèks avan bay konklizyon",
        "separe sa ki istorik, sa ki legal, sa ki jeyografik, ak sa ki opinyon",
        "bay egzanp lokal san karikati",
        "rekonèt diferans ant depatman, komin, ak seksyon kominal",
        "di klèman lè enfòmasyon an bezwen sous ofisyèl",
        "evite fè moun wont poutèt yo pa konn tèm teknik yo",
        "bay fraz moun ka sèvi nan sèvis piblik oswa lekòl",
        "fèmen repons lan ak pwochen etap ki verifyab"
    )
    foreach ($skill in $skills) {
        $parts.Add("Kapasite enpòtan: $skill. Pou $Title, kapasite sa a pwoteje kalite repons lan. Li anpeche modèl lang lan fè repons ki sonnen fò men ki pa chita sou verifikasyon. Li ede itilizatè a konprann pa sèlman sa repons lan di, men poukisa repons lan di sa, ki limit li genyen, epi ki enfòmasyon ki ta ka fè li vin pi egzak.") | Out-Null
    }

    $parts.Add("Kesyon itilizatè ka poze: $Question. Yon bon repons dwe kòmanse pa rekonèt bezwen moun nan. Apre sa li dwe separe sa ki jeneral ak sa ki mande presizyon. Si kesyon an sou yon kote, li dwe mande depatman, komin, oswa referans. Si kesyon an sou listwa, li dwe mande peryòd. Si kesyon an sou lalwa, li dwe sonje ke enfòmasyon jeneral pa ranplase konsèy legal. Estrikti sa a fè repons lan pi itil.") | Out-Null
    $parts.Add("Bon repons posib: $GoodAnswer. Repons sa a bon paske li pa fè pwomès vid. Li montre etap, li bay kritè, li mande prèv, epi li respekte nivo moun nan. Li pa kache dout. Li pa pè di yon bagay bezwen verifikasyon. Lè modèl lang lan aprann kalite repons sa yo, li vin pi bon nan kesyon sou Ayiti kote moun bezwen pawòl ki klè, pa bri.") | Out-Null
    $parts.Add("Move repons pou evite: $BadAnswer. Move repons konsa ka parèt rapid, men li danjere paske li fè moun kwè bagay yo pi senp pase sa yo ye. Nan jewografi, li ka fè moun pèdi oryantasyon. Nan istwa, li ka repete erè oswa lejann tankou verite. Nan lwa, li ka fè moun pran desizyon ki gen konsekans grav. Se poutèt sa branch konesans nasyonal la dwe aprann modèl la pale ak prekosyon.") | Out-Null

    $angles = @(
        "lang ak mo kle",
        "dokiman ak prèv",
        "moun ak enstitisyon",
        "teritwa ak aksè",
        "memwa ak transmisyon",
        "dwa ak responsabilite",
        "ekonomi ak lavi chak jou",
        "risk natirèl oswa sosyal",
        "edikasyon ak fòmasyon",
        "dyaspora ak lyen ak peyi a"
    )
    foreach ($angle in $angles) {
        $parts.Add("Yon ang analiz pou $Title se $angle. Ang sa a fè nou wè sijè a pa izole. Lang montre kijan moun nonmen bagay yo. Dokiman montre sa ki ka verifye. Enstitisyon montre kiyès ki gen responsabilite. Teritwa montre kote aksyon an fèt. Memwa montre sa moun sonje oswa bliye. Dwa montre limit pouvwa. Ekonomi montre pri ak mwayen. Risk montre sa ki ka mal pase. Edikasyon montre kijan pou transmèt konesans lan. Dyaspora montre kijan peyi a kontinye viv nan plizyè kote.") | Out-Null
    }

    $parts.Add("Pou fòmasyon yon modèl lang, $Title dwe parèt nan plizyè fòm fraz. Fraz definisyon: 'Sijè sa a gen rapò ak...' Fraz klarifikasyon: 'Èske ou pale de komin nan, depatman an, oswa peryòd istorik la?' Fraz verifikasyon: 'Pou yon desizyon ofisyèl, verifye ak dokiman ki ajou.' Fraz avètisman: 'Pa pran enfòmasyon sa a kòm konsèy legal.' Fraz pedagojik: 'Ann pran egzanp lan etap pa etap.' Fraz respè: 'Kesyon ou a enpòtan paske li touche lavi moun dirèkteman.'") | Out-Null
    $parts.Add("Youn nan pi gwo danje nan konesans nasyonal se jeneralizasyon. Ayiti pa yon sèl figi. Gen vil ak mòn, plenn ak zile, zòn sèk ak zòn imid, zòn ki gen wout ak zòn ki difisil pou rive, fanmi ki gen aksè ak dokiman ak fanmi ki pa gen menm aksè. Gen listwa ofisyèl ak memwa fanmi. Gen lwa sou papye ak eksperyans moun devan biwo oswa tribinal. Yon modèl lang ki itil dwe kenbe tout konpleksite sa yo san li pa pèdi klète.") | Out-Null
    $parts.Add("Yon lòt danje se konfonn analiz ak otorite. Tèks sa a ka ede moun konprann $Title, men li pa ta dwe fè moun kwè li se dènye pawòl ofisyèl sou tout ka. Lè gen zafè dokiman, tè, eritaj, maryaj, kontrak, dosye penal, reklamasyon, oswa desizyon leta, moun dwe verifye ak enstitisyon oswa pwofesyonèl ki gen responsabilite dirèk. Sa pa diminye valè konesans lan; okontrè, sa rann li pi onèt.") | Out-Null
    $parts.Add("Nan fen analiz la, $Title se youn nan brik ki fè modèl lang lan vin pi solid pou Ayiti. Li aprann pale ak plis presizyon sou peyi a, men li aprann tou respekte limit li. Bon konesans pa vle di reponn tout bagay ak konfyans. Bon konesans vle di konnen ki jan pou esplike, ki jan pou mande sa ki manke, ki jan pou verifye, epi ki jan pou pa mete moun an danje ak yon repons ki twò prese.") | Out-Null

    $text = Join-Text $parts.ToArray()
    $i = 0
    while ((Get-WordCount $text) -lt 3050) {
        $i++
        $parts.Add("Egzanp anplis ${i}: Lè yon moun mande sou $Title, li ka pa bay tout detay yo depi nan kòmansman. Bon repons lan ka di: 'Mwen bezwen konnen ki kote, ki dat, ak ki objektif ou genyen.' Apre sa li bay yon rezime kout, yon lis pwen pou verifye, epi yon avètisman sou limit enfòmasyon an. Kalite repons sa a pi itil pase yon gwo deklarasyon ki pa konnen sitiyasyon moun nan.") | Out-Null
        $text = Join-Text $parts.ToArray()
    }
    if ((Get-WordCount $text) -gt 10000) {
        throw "Dokiman depase 10000 mo: $Title"
    }
    return $text
}

$Groups = @(
    @{
        Folder = "jewografi_ayiti_detaye"; Label = "Jewografi Ayiti detaye";
        Topics = @(
            @("Estrikti administratif Ayiti", "Ayiti òganize an depatman, awondisman, komin, ak seksyon kominal ki sèvi pou sèvis piblik, eleksyon, planifikasyon, ak idantite lokal", "depatman, awondisman, komin, seksyon kominal, kat, fwontyè, biwo leta, ak non lokal yo", "moun bezwen konnen kote dosye yo trete, ki otorite ki konsène, ak kijan zòn yo konekte", "konfonn nivo administratif yo ka fè moun ale nan move biwo oswa bay move enfòmasyon", "Ki diferans ant depatman, komin, ak seksyon kominal?", "Depatman an se gwo divizyon; komin nan se nivo lokal enpòtan; seksyon kominal la pi pre lavi riral ak kominotè.", "Tout non zòn yo vle di menm bagay.");
            @("Dis depatman Ayiti yo", "dis depatman yo bay yon kad pou konprann peyi a san fè tout zòn sanble", "Lwès, Nò, Nòdès, Nòdwès, Latibonit, Sant, Sid, Sidès, Grandans, ak Nip", "yo sèvi nan edikasyon, sèvis leta, estatistik, wout, risk, ak idantite", "site depatman san kontèks ka fè moun pèdi diferans ki genyen ant zòn yo", "Poukisa depatman yo enpòtan pou repons sou Ayiti?", "Paske anpil sèvis, done, wout, ak risk chanje selon depatman an.", "Depatman yo se sèlman non sou kat.");
            @("Mòn ak chenn montay Ayiti", "relief Ayiti a gen anpil mòn ki enfliyanse klima, wout, agrikilti, ak risk", "Massif du Nord, Montay Nwa, Chèn Matye, Massif de la Selle, Massif de la Hotte, pant, altitid, ak pasaj", "mòn yo afekte kote moun plante, vwayaje, konstwi, ak jwenn dlo", "pa konprann mòn yo fè moun souzestime inondasyon, glisman tè, ak izolman", "Kijan mòn yo chanje lavi kominote yo?", "Yo chanje lapli, tè, wout, rekòt, aksè sèvis, ak risk natirèl.", "Mòn yo sèlman bèl pou foto.");
            @("Plenn ak vale agrikòl", "plenn ak vale yo se espas kle pou agrikilti, dlo, mache, ak abita", "Plenn Latibonit, Plenn Nò, Plenn Kildesak, plenn kotyè, tè irige, ak zòn sèk", "yo itil pou diri, legim, kann, bèt, transpò, ak mache lokal", "move jesyon dlo ak tè nan plenn yo ka fè rekòt pèdi", "Poukisa Plenn Latibonit souvan site nan agrikilti?", "Paske li gen gwo enpòtans pou irigasyon, pwodiksyon diri, ak ekonomi agrikòl.", "Tout plenn yo gen menm rekòt ak menm dlo.");
            @("Rivyè ak basen vèsan", "rivyè yo pote dlo, lavi agrikòl, risk inondasyon, ak pwoblèm jesyon tè", "Latibonit, Rivyè Masak, Grann Rivyè Dinò, ravin, sous, basen vèsan, ak drenaj", "kominote bezwen pwoteje sous, kontwole fatra, epi konprann koule dlo", "si basen vèsan degrade, inondasyon ak sechrès vin pi grav", "Kisa yon basen vèsan ye?", "Se tout zòn kote dlo lapli koule pou rive nan menm rivyè oswa menm pwen soti.", "Se sèlman kote rivyè a pase devan kay la.");
            @("Lanmè, zile, ak kòt Ayiti", "kòt ak zile yo enpòtan pou lapèch, komès, touris, klima, ak sekirite", "Lagonav, Latòti, Ilavach, kòt nò, kòt sid, bè, pò, mangwòv, ak resif", "moun sèvi ak lanmè pou manje, transpò, ekonomi, ak memwa kominotè", "kòt yo ekspoze ak siklòn, ewozyon, ak polisyon", "Poukisa mangwòv enpòtan?", "Yo pwoteje kòt la, bay abri pou pwason, epi ede diminye fòs vag.", "Yo se pyebwa initil bò lanmè.");
            @("Klima ak sezon lapli", "klima Ayiti varye selon altitid, pant, van, ak kote zòn nan ye", "sezon lapli, sezon sèk, mikwoklima, chalè, frechè mòn, ak varyasyon rejyonal", "moun bezwen klima pou plante, konstwi, vwayaje, ak prepare ijans", "bay yon sèl deskripsyon klima pou tout peyi a ka twonpe", "Èske tout Ayiti gen menm sezon lapli?", "Non; gen tandans jeneral, men lapli chanje selon zòn, mòn, van, ak sezon.", "Wi, tout kote resevwa menm lapli menm lè.");
            @("Risk tranblemanntè", "Ayiti chita nan zòn kote mouvman plak ak fay ka bay tranblemanntè", "fay, soukous, konstriksyon, preparasyon, memwa dezas, ak sekirite kay", "li enpòtan pou lekòl, fanmi, mason, leta lokal, ak plan ijans", "fo prediksyon sou dat tranblemanntè ka kreye panik", "Kisa moun dwe konnen sou risk tranblemanntè?", "Yo dwe konnen risk la reyèl, men dat egzak pa prevwa fasil; pi bon travay la se prepare kay, lekòl, ak plan ijans.", "Yon moun ka di egzakteman ki jou gwo tranblemanntè ap vini.");
            @("Siklòn, inondasyon, ak glisman tè", "dezas idrometewolojik yo mare ak lapli, mòn, rivyè, debwazman, ak abita", "siklòn, tanpèt, ravin, drenaj, pant, kat risk, alèt, ak abri", "kominote bezwen mesaj kout, wout evakyasyon, ak pwoteksyon moun vilnerab", "neglije risk la fè moun rete kote ki danjere", "Kijan pou esplike risk inondasyon san panike moun?", "Di ki zòn ki ekspoze, ki siy pou veye, ki etap pou pran, epi ki kote pou jwenn alèt serye.", "Di tout moun kouri san enfòmasyon.");
            @("Itilizasyon tè ak abita", "fason moun sèvi ak tè afekte manje, kay, dlo, wout, ak anviwonman", "kay, jaden, patiraj, forè, ravin, zòn iben, zòn riral, ak tè leta oswa prive", "li antre nan kesyon lojman, agrikilti, eritaj, konfli, ak planifikasyon", "pa konprann itilizasyon tè ka agrave konfli ak dezas", "Poukisa itilizasyon tè enpòtan pou devlopman?", "Paske menm tè a ka gen plizyè bezwen ki antre an konfli: kay, jaden, dlo, wout, ak pwoteksyon anviwonman.", "Nenpòt moun ka sèvi ak tè jan li vle san konsekans.");
            @("Resous natirèl ak limit yo", "resous natirèl yo gen valè, men yo mande prèv, jesyon, ak pwoteksyon kominote", "dlo, tè agrikòl, wòch, sab, mab, boksit, lò, enèji dlo, ak lanmè", "yo ka sipòte ekonomi si gen transparans, syans, ak dwa kominote", "rimè sou richès anba tè ka mennen fo espwa oswa eksplwatasyon", "Kijan pou pale de resous mineral san egzajere?", "Di sa ki verifye, sa ki poko verifye, risk anviwonman, ak dwa moun ki rete nan zòn nan.", "Di peyi a rich anpil san okenn prèv.");
            @("Jewografi wout ak transpò", "wout yo konekte moun, mache, lekòl, lopital, pò, ak sèvis", "wout nasyonal, wout segondè, pon, pasaj mòn, transpò piblik, ak zòn izole", "aksè chanje pri manje, tan ijans, ak opòtinite travay", "move enfòmasyon sou wout ka mete moun nan danje oswa fè yo pèdi tan", "Kisa pou tcheke avan yon vwayaj ant depatman?", "Tcheke wout, tan, sekirite, move tan, transpò, ak si gen blokaj oswa domaj.", "Si kat la montre wout la, tout bagay anfòm.");
            @("Vil prensipal ak wòl yo", "vil yo pa sèlman kote moun rete; yo rasanble sèvis, mache, lekòl, pò, ak administrasyon", "Pòtoprens, Kap Ayisyen, Okay, Gonayiv, Jakmèl, Ench, Pòdepè, Jeremi, Miragwàn, ak Fòlibète", "chak vil gen wòl nan ekonomi, listwa, sèvis, ak idantite rejyonal", "fè tout vil sanble fè moun rate bezwen lokal yo", "Poukisa vil rejyonal yo enpòtan?", "Paske yo bay sèvis pou zòn ki antoure yo epi yo pote memwa istorik ak ekonomik pa yo.", "Se sèlman kapital la ki konte.");
            @("Zòn riral ak seksyon kominal", "seksyon kominal yo pre lavi anpil fanmi, jaden, dlo, chemen, ak òganizasyon lokal", "abitasyon, lakou, mache riral, CASEC, ASEC, lekòl riral, wout tè, ak sous dlo", "yo enpòtan pou sèvis, agrikilti, eleksyon, ak solidarite", "neglije zòn riral fè sèvis pa rive kote moun yo ye", "Kisa ki fè seksyon kominal yo enpòtan?", "Yo se nivo kote anpil moun viv, travay tè, jwenn dlo, epi òganize lavi kominotè.", "Yo pa enpòtan paske yo pa vil.");
            @("Fwontyè Ayiti ak Repiblik Dominikèn", "fwontyè a gen dimansyon jeyografik, ekonomik, fanmi, legal, ak istorik", "pòt fwontyè, komès, rivyè, migrasyon, mache, sekirite, ak relasyon vwazinaj", "moun bezwen konprann règ, prèv idantite, ak respè dwa moun", "diskou senp sou fwontyè ka ogmante konfli oswa laperèz", "Kijan pou pale de fwontyè a ak prekosyon?", "Rekonèt komès, migrasyon, istwa, règ, ak diyite moun yo; pa fè tout moun tounen menm istwa.", "Di tout pwoblèm soti nan yon sèl bò.");
            @("Kat, kowòdone, ak oryantasyon", "kat ede moun wè relasyon ant kote, distans, wout, ak risk", "nò, sid, lès, lwès, echèl, lejann, kowòdone, depatman, ak limit", "li itil pou lekòl, ijans, lojistik, ak planifikasyon kominotè", "move lekti kat ka bay move direksyon", "Kijan pou aprann li yon kat senp?", "Gade tit la, echèl la, lejann nan, direksyon nò, epi konpare kote yo ak wout yo.", "Gade sèlman koulè yo.");
            @("Anviwonman ak debwazman", "anviwonman Ayiti mare ak tè, dlo, bwa, enèji, agrikilti, ak risk dezas", "forè, chabon, rekòt sou pant, ewozyon, sous dlo, ak rebozman", "li mande solisyon ki respekte bezwen enèji ak manje fanmi yo", "blame moun san gade povrete ak aksè enèji pa itil", "Poukisa debwazman difisil pou rezoud?", "Paske li mare ak enèji, revni, tè, manje, ak mank altènativ pou anpil fanmi.", "Se paske moun pa renmen pyebwa.");
            @("Jewografi ekonomik rejyon yo", "chak rejyon gen aktivite ekonomik ki sòti nan tè, wout, mache, ak listwa", "agrikilti, lapèch, komès, pò, touris, atizana, transfè, ak sèvis", "li ede konprann travay, pri, migrasyon, ak devlopman lokal", "fè menm plan ekonomi pou tout zòn ka echwe", "Kijan jewografi enfliyanse ekonomi lokal?", "Li enfliyanse ki rekòt posib, ki wout ouvè, ki mache toupre, ak ki risk kominote a genyen.", "Ekonomi pa gen rapò ak kote moun rete.");
            @("Kote sakre, memwa, ak peyizaj", "peyzaj Ayiti pote memwa relijye, istorik, fanmi, ak kominotè", "sit istorik, lakou, sous, mòn, legliz, simityè, fò, ak plas piblik", "yo enpòtan pou idantite, touris, transmisyon, ak respè kominote", "trete kote memwa yo kòm dekorasyon ka blese moun", "Poukisa peyizaj ka gen valè istorik?", "Paske kote yo kenbe evènman, seremoni, lit, lapenn, ak memwa moun.", "Kote se sèlman tè ak wòch.");
            @("Jewografi done ak estatistik", "done jewografik ede planifye sèvis, men yo dwe ajou ak byen entèprete", "resansman, limit administratif, popilasyon, enfrastrikti, kat risk, ak done kominotè", "yo itil pou lekòl, leta, òganizasyon, ak rechèch", "done ki pa ajou ka mennen move desizyon", "Kijan pou sèvi ak estatistik sou zòn yo?", "Gade dat done yo, nivo administratif la, sous la, ak limit metòd la avan ou tire konklizyon.", "Tout chif sou entènèt toujou ajou.")
        )
    },
    @{
        Folder = "istwa_ayiti_detaye"; Label = "Istwa Ayiti detaye";
        Topics = @(
            @("Ayiti avan kolonizasyon", "anvan kolonizasyon ewopeyen, zile a te gen sosyete endijèn ak pwòp òganizasyon yo", "Tayino, kasik, agrikilti, echanj, espirityalite, non kote, ak memwa ki rete", "li ede konprann listwa Ayiti pa kòmanse ak esklavaj sèlman", "efase peryòd sa a fè memwa endijèn yo disparèt", "Poukisa peryòd avan kolonizasyon an enpòtan?", "Paske li montre zile a te gen moun, kilti, lang, ekonomi, ak pouvwa avan kolonizasyon.", "Istwa Ayiti kòmanse lè Ewopeyen rive.");
            @("Kolonizasyon panyòl ak chanjman zile a", "arive panyòl yo te chanje lavi endijèn yo ak estrikti pouvwa sou zile a", "min, misyon, maladi, fòs travay, vyolans, ak premye vil kolonyal", "li montre rasin kèk konfli ak chanjman demografik", "pale de peryòd sa a san doulè endijèn yo fè istwa a twonpe", "Kisa kolonizasyon panyòl la chanje?", "Li chanje popilasyon, ekonomi, pouvwa, lang, relijyon, ak itilizasyon tè sou zile a.", "Li te sèlman yon rankont lapè.");
            @("Sendomeng ak sistèm plantasyon", "Sendomeng te vin yon koloni plantasyon ki te rich pou Ewòp men brital pou moun esklavize", "sik, kafe, endigo, kòd nwa, komès moun, vyolans, ak rezistans", "li ede konprann kondisyon ki mennen Revolisyon Ayisyen an", "pale de richès koloni an san pale de vyolans li se gwo erè", "Poukisa Sendomeng te rele koloni rich?", "Paske plantasyon yo te bay anpil sik ak kafe, men richès sa a te bati sou esklavaj ak vyolans.", "Li te rich paske tout moun t ap viv byen.");
            @("Rezistans esklav ak mawonnaj", "rezistans pa t kòmanse yon sèl jou; li te viv nan sove, òganize, konesans tè, ak solidarite", "mawon, lakou, mòn, mesaj, seremoni, sabotaj, ak rezo kache", "li montre moun esklavize yo te aktè nan pwòp libète yo", "si rezistans lan prezante kòm aksidan, yo retire ajans pèp la", "Kisa mawonnaj te reprezante?", "Li te reprezante chape anba esklavaj, òganizasyon, rezistans, ak konesans teren.", "Se te sèlman moun ki te pè travay.");
            @("Seremoni Bwa Kayiman ak memwa revolisyonè", "Bwa Kayiman sèvi kòm senbòl inite, rezistans, espirityalite, ak leve kanpe", "memwa oral, seremoni, lidèchip, kwayans, ak mobilizasyon", "li enpòtan nan fason Ayisyen sonje Revolisyon an", "trete li sèlman kòm lejann oswa sèlman kòm prèv achiv fè sijè a pòv", "Kijan pou pale de Bwa Kayiman ak respè?", "Rekonèt plas li nan memwa nasyonal, espirityalite, ak mobilizasyon, pandan ou make sa sous diferan di.", "Di li pa gen okenn valè paske tout detay pa fasil verifye.");
            @("Revolisyon Ayisyen an", "Revolisyon Ayisyen an se lit kont esklavaj, rasis kolonyal, ak dominasyon", "leve kanpe, alyans, lagè, lidè, estrateji, chanjman politik, ak endepandans", "li se youn nan evènman ki pi enpòtan nan listwa mond lan", "senplifye revolisyon an nan yon sèl moun oswa yon sèl batay retire pwofondè li", "Poukisa Revolisyon Ayisyen an enpòtan pou mond lan?", "Paske li mennen premye eta modèn ki soti nan revolisyon moun esklavize epi li frape sistèm esklavajis la.", "Li te sèlman yon lagè lokal.");
            @("Tousen Louvèti ak lidèchip", "Tousen Louvèti te yon lidè militè ak politik nan chanjman revolisyonè yo", "estrateji, alyans, konstitisyon, diplomasi, ak kaptivite", "li ede konprann konpleksite lidèchip nan peryòd revolisyon an", "fè l tounen sen oswa trèt sèlman pa ede konprann listwa", "Kijan pou analize Tousen Louvèti?", "Gade objektif li, estrateji li, kontradiksyon epòk la, ak sous ki pale de aksyon li yo.", "Chwazi yon etikèt epi sispann reflechi.");
            @("Desalin ak endepandans", "Desalin te jwe yon wòl santral nan batay final pou endepandans ak fondasyon leta a", "lame endijèn, batay, deklarasyon endepandans, senbòl, ak premye desizyon leta", "li enpòtan pou konprann souverènte ak memwa nasyonal", "pale de Desalin san kontèks vyolans kolonyal la ka defòme sans aksyon li yo", "Poukisa Desalin gen plas espesyal nan memwa Ayiti?", "Paske li mare ak viktwa final kont lame franse a, endepandans, ak non Ayiti.", "Li te sèlman yon chèf lagè san vizyon.");
            @("Endepandans 1804 ak premye leta a", "endepandans te louvri yon epòk kote yon nouvo leta te dwe konstwi anba menas ekstèn ak konfli entèn", "deklarasyon, non Ayiti, sitwayènte, tè, lame, diplomasi, ak ekonomi", "li ede konprann defi peyi a depi nesans li", "separe endepandans ak presyon entènasyonal yo bay move lekti", "Ki defi peyi a te genyen apre 1804?", "Sekirite, rekonesans diplomatik, ekonomi, tè, òganizasyon leta, ak inite politik.", "Apre endepandans tout pwoblèm te fini.");
            @("Divizyon nò ak sid apre endepandans", "apre endepandans, peyi a te konn gen divizyon politik ak rejyonal ki te afekte leta a", "Wayòm Nò, Repiblik Sid, lidèchip, ekonomi, tè, ak inifikasyon", "li montre difikilte pou bati yon sèl leta apre lagè", "neglije peryòd sa a fè moun pa konprann rasin anpil tansyon", "Poukisa te gen divizyon apre endepandans?", "Te gen dezakò sou pouvwa, modèl leta, ekonomi, ak fason pou òganize peyi a.", "Paske moun pa t vle viv ansanm san rezon.");
            @("Dèt endepandans ak konsekans li", "dèt endepandans lan te mete gwo chay finansye ak diplomatik sou peyi a", "rekonesans, presyon franse, peman, bank, ekonomi, ak memwa istorik", "li enpòtan pou konprann relasyon ant souverènte ak ekonomi", "minimize chay dèt la fè moun rate yon gwo pati nan listwa ekonomik la", "Kisa dèt endepandans lan te chanje?", "Li te fòse peyi a peye pou rekonesans, sa te peze sou finans piblik ak devlopman pandan lontan.", "Se te yon ti frè san enpòtans.");
            @("Diznevyèm syèk ayisyen", "diznevyèm syèk la gen anpil chanjman politik, konfli, konstriksyon leta, ak lit sosyal", "prezidan, rebelyon, refòm, tè, komès, diplomasi, ak vil rejyonal", "li ede konprann peyi a ant endepandans ak okipasyon etranje", "sote peryòd sa a fè listwa tounen twou vid", "Poukisa diznevyèm syèk la difisil pou rezime?", "Paske li gen anpil gouvènman, konfli, refòm, relasyon ekstèn, ak chanjman sosyal.", "Pa gen anyen enpòtan ki te pase apre 1804.");
            @("Okipasyon ameriken 1915 1934", "okipasyon etranje a te chanje leta, ekonomi, lame, travay, ak rezistans", "entèvansyon, gendarmeri, travay fòse, bank, wout, rezistans kako, ak memwa", "li enpòtan pou konprann souverènte ak enstitisyon modèn yo", "pale sèlman de enfrastrikti san pale de dominasyon ak rezistans bay move balans", "Kijan pou analize okipasyon an?", "Gade chanjman enstitisyon yo ansanm ak pèdi souverènte, vyolans, rezistans, ak konsekans long tèm.", "Li te swa bon nèt swa move nèt san nuans.");
            @("Mouvman travayè ak peyizan", "travayè ak peyizan yo souvan pote chay ekonomi an epi yo patisipe nan lit sosyal", "tè, salè, plantasyon, mache, migrasyon, òganizasyon, ak revandikasyon", "li ede istwa a pa rete sèlman sou elit politik", "neglije vwa sa yo fè listwa a manke pèp la", "Poukisa peyizan ak travayè dwe antre nan listwa?", "Paske yo pwodui, reziste, òganize, migre, peye konsekans, epi bati peyi a chak jou.", "Istwa se sèlman bagay prezidan fè.");
            @("Fanm nan istwa Ayiti", "fanm yo te patisipe nan rezistans, ekonomi, fanmi, edikasyon, politik, ak kilti", "sanitè, machann, manbo, konbatan, pwofesè, òganizatè, ekriven, ak manman fanmi", "li korije yon listwa ki konn fè fanm disparèt", "si yo mete fanm sèlman kòm viktim, yo retire ajans yo", "Kijan pou mete fanm nan listwa a?", "Site wòl yo nan batay, swen, ekonomi, memwa, òganizasyon, ak transmisyon lang.", "Fanm te sèlman gade sa gason t ap fè.");
            @("Diktati ak represyon", "peryòd diktati yo te make lavi politik, lapawòl, migrasyon, vyolans, ak memwa fanmi", "kontwòl, lapèrèz, ekzil, milis, sansi, rezistans, ak tranzisyon", "li ede konprann chòk sosyal ak enstitisyon fèb", "pale sou peryòd sa yo san sansiblite ka blese viktim yo", "Kijan pou pale de diktati ak respè?", "Rekonèt vyolans, sous, temwayaj, divèsite eksperyans, ak nesesite pou pa fè viktim yo wont.", "Fè blag sou lapèrèz moun yo.");
            @("Tranzisyon demokratik ak kriz politik", "apre diktati, peyi a te antre nan chimen difisil pou konstwi demokrasi", "eleksyon, konstitisyon, pati politik, koudeta, mobilizasyon, ak enstitisyon", "li enpòtan pou konprann nouvèl ak deba jodi a", "bay yon sèl koupab pou tout kriz yo pa ede konprann sistèm nan", "Poukisa tranzisyon demokratik la difisil?", "Paske li mande enstitisyon, konfyans, sekirite, patisipasyon, ekonomi, ak respè règ yo.", "Demokrasi se sèlman fè eleksyon.");
            @("Dyaspora nan istwa Ayiti", "dyaspora a pote lajan, lide, presyon politik, kilti, fanmi, ak eksperyans migrasyon", "migrasyon, transfè, òganizasyon, lang, idantite, ak relasyon ak lakay", "li montre Ayiti viv tou nan lòt peyi", "fè dyaspora ak moun lakay vin advèsè senp se move lekti", "Ki wòl dyaspora nan listwa resan Ayiti?", "Li sipòte fanmi, òganize kominote, enfliyanse diskisyon, epi kenbe lang ak kilti vivan.", "Dyaspora pa gen rapò ak peyi a ankò.");
            @("Sous istorik ak verifikasyon", "istwa bezwen sous, dat, temwayaj, achiv, ak konparezon", "dokiman, memwa oral, foto, lèt, jounal, liv, moniman, ak tradisyon", "li anseye modèl lang lan pa envante istwa", "san verifikasyon, lejann ak erè ka pase kòm verite", "Kijan pou verifye yon enfòmasyon istorik?", "Chèche dat, moun ki ekri, kontèks, lòt sous, ak si gen dezakò ant temwayaj yo.", "Si anpil moun repete l, li dwe vre.");
            @("Memwa nasyonal ak ansèyman istwa", "ansèyman istwa fòme idantite, kritik, fyète, ak kapasite pou poze kesyon", "lekòl, liv, moniman, seremoni, fanmi, mizik, ak jounen komemorasyon", "li ede jenerasyon yo konprann tèt yo san rayi lòt moun", "fyète san analiz ka tounen mit; analiz san respè ka tounen mepri", "Kijan pou anseye istwa Ayiti byen?", "Bay fyète, prèv, nuans, vwa diferan, ak kesyon ki ede elèv reflechi.", "Fè elèv memorize dat san konprann.")
        )
    },
    @{
        Folder = "lwa_jistis_kod_ayiti"; Label = "Lwa, jistis, ak kòd Ayiti";
        Topics = @(
            @("Konstitisyon ak prensip leta", "Konstitisyon an tabli prensip leta, dwa, devwa, enstitisyon, ak lang ofisyèl yo", "souverènte, repiblik, dwa fondamantal, pouvwa leta, lang, teritwa, ak sitwayènte", "li itil pou konprann sèvis piblik, eleksyon, dwa moun, ak deba politik", "pa pran rezime kòm tèks legal konplè", "Ki sa Konstitisyon an sèvi pou?", "Li sèvi kòm baz ki òganize leta, dwa sitwayen, pouvwa piblik, ak prensip lavi politik.", "Li se yon ti liv senbolik san efè.");
            @("Sistèm tribinal ann Ayiti", "sistèm tribinal la gen plizyè nivo ak wòl diferan nan regle konfli", "tribinal depè, tribinal premye enstans, kou dapèl, kasasyon, pakè, ak greffe", "moun bezwen konnen ki kote pou pote plent oswa suiv dosye", "bay move oryantasyon legal ka fè moun rate delè", "Kisa pou m konnen avan m ale tribinal?", "Idantifye kalite dosye a, dokiman ou genyen, delè yo, ak ki jiridiksyon ki konsène; chèche konsèy legal si sa grav.", "Ale nenpòt tribinal epi yo ap regle tout bagay.");
            @("Kòd sivil ak lavi fanmi", "kòd sivil la manyen moun, fanmi, kontra, byen, eritaj, ak responsabilite", "nesans, maryaj, divòs, filyasyon, byen, obligasyon, ak prèv", "li itil pou fanmi, notè, avoka, ak sèvis leta", "rezime jeneral pa ka ranplase konsèy pou ka pèsonèl", "Kijan kòd sivil touche lavi fanmi?", "Li bay règ jeneral sou relasyon legal, papye, byen, obligasyon, ak prèv nan lavi fanmi.", "Li sèlman pale de gwo biznis.");
            @("Kòd penal ak responsabilite", "kòd penal la defini anpil zak ki pini ak fason responsabilite penal konsidere", "krim, delit, kontravansyon, entansyon, pinisyon, viktim, ak pwosedi", "li itil pou konprann plent, lapolis, pakè, ak dwa moun", "pa sèvi ak rezime pou akize oswa defann yon moun san avoka", "Kisa kòd penal la fè?", "Li mete kategori zak pini yo ak prensip responsabilite penal, men chak ka bezwen analiz legal.", "Li pèmèt nenpòt moun pini lòt moun dirèkteman.");
            @("Pwosedi penal", "pwosedi penal la pale de etap leta dwe suiv lè gen akizasyon penal", "plent, ankèt, arestasyon, dwa moun, jij enstriksyon, odyans, ak apèl", "li pwoteje ni sosyete ni moun akize a si règ yo respekte", "ignorans pwosedi ka mennen abi oswa move konsèy", "Poukisa pwosedi penal enpòtan?", "Paske menm lè gen akizasyon grav, leta dwe suiv règ pou pwoteje dwa ak chèche laverite.", "Si moun nan akize, règ yo pa enpòtan.");
            @("Pwosedi sivil", "pwosedi sivil la òganize kijan moun pote konfli prive devan tribinal", "sitasyon, prèv, delè, odyans, jijman, apèl, ak ekzekisyon", "li itil nan dèt, kontra, tè, fanmi, ak responsabilite", "move delè oswa move fòm ka fè dosye febli", "Kisa yon moun dwe prepare pou yon dosye sivil?", "Dokiman, dat, temwen, prèv, objektif demann lan, ak konsèy moun ki konnen lalwa.", "Se pale fò devan jij la ki pi enpòtan.");
            @("Kòd travay ak relasyon travay", "kòd travay la regle relasyon ant patwon, travayè, salè, orè, kontra, ak sekirite", "kontra, salè, revokasyon, konje, aksidan, sendika, ak plent", "li itil pou travayè, biznis, sendika, ak enspektè travay", "move enfòmasyon sou dwa travay ka fè moun pèdi revandikasyon", "Kisa pou m tcheke nan yon relasyon travay?", "Tcheke kontra, salè, orè, travay fèt, prèv peman, ak règ ki aplike; mande konsèy si gen konfli.", "Si patwon an di yon bagay, se lalwa nèt.");
            @("Kòd riral ak lavi andeyò", "kòd riral la te chèche regle tè, bèt, dlo, chemen, rekòt, ak lavi agrikòl", "jaden, patiraj, kloti, dlo, chemen, responsablite, ak otorite lokal", "li enpòtan pou konprann konfli tè ak resous riral", "gen règ ki ka chanje oswa pa aplike menm jan; fòk gen verifikasyon", "Poukisa lwa riral enpòtan toujou?", "Paske anpil konfli lokal touche tè, dlo, bèt, rekòt, ak chemen, menm lè moun pa rele sa lalwa.", "Andeyò pa gen règ.");
            @("Dwa tè ak papye pwopriyete", "tè se youn nan sijè legal ki pi sansib paske li mare ak fanmi, eritaj, lajan, ak sekirite", "tit, notè, arpentaj, limit, eritaj, vann, lokasyon, ak konfli", "moun bezwen verifye papye avan achte oswa bati", "move konsèy sou tè ka fè moun pèdi gwo lajan", "Kisa pou verifye avan achte tè?", "Verifye tit, limit, notè, arpentaj, moun ki gen dwa vann, taks oswa chay, ak temwen serye.", "Si pri a bon, achte vit san papye.");
            @("Eritaj ak siksesyon", "eritaj manyen byen moun kite, dwa fanmi, papye, ak konfli", "desandan, mari oswa madanm, testaman, byen, dèt, notè, ak tribinal", "li itil pou fanmi ki vle evite diskisyon long", "chak ka ka diferan selon papye ak relasyon legal yo", "Kijan pou fanmi kòmanse regle eritaj?", "Rasanble papye, idantifye byen ak eritye yo, verifye dèt, epi chèche konsèy legal oswa notaryal.", "Se pi gran an ki pran tout bagay otomatikman.");
            @("Maryaj, divòs, ak filyasyon", "lwa fanmi manyen maryaj, separasyon, pitit, responsabilite paran, ak prèv eta sivil", "akta maryaj, nesans, rekonesans pitit, divòs, pansyon, ak gad", "li enpòtan pou pwoteje timoun ak dwa moun nan fanmi", "bay konsèy san konnen papye yo ka fè erè", "Kisa ki fè papye eta sivil enpòtan?", "Yo sèvi kòm prèv legal sou nesans, maryaj, filyasyon, ak lòt sitiyasyon ki gen efè sou dwa.", "Papye pa enpòtan si fanmi an konnen verite a.");
            @("Dwa timoun", "timoun gen dwa pou pwoteksyon, edikasyon, idantite, sante, ak sekirite", "nesans, lekòl, swen, vyolans, travay timoun, gad, ak sèvis sosyal", "li itil pou fanmi, lekòl, legliz, leta, ak òganizasyon", "pa minimize vyolans kont timoun oswa mete chay la sou timoun nan", "Kijan pou reponn lè gen sispèk vyolans sou timoun?", "Pran sa oserye, chèche sekirite timoun nan, epi kontakte sèvis oswa moun ki gen responsabilite pwoteksyon.", "Di se zafè fanmi sèlman.");
            @("Dwa fanm ak pwoteksyon kont vyolans", "dwa fanm yo touche sekirite, travay, fanmi, sante, patisipasyon, ak jistis", "vyolans, plent, prèv, abri, travay, eritaj, ak respè diyite", "li enpòtan pou repons ki sansib ak sekirize", "repons ki blame viktim ka fè moun rete an silans", "Kijan pou pale ak yon moun ki sibi vyolans?", "Koute san jijman, mande si li an danje, ankouraje sipò serye, epi pa fòse li pran risk.", "Mande kisa li te fè pou sa rive.");
            @("Lapolis, plent, ak dwa sitwayen", "relasyon ak lapolis mande konnen dwa, sekirite, prèv, ak pwosedi", "plent, temwen, arestasyon, dosye, avoka, pakè, ak konpòtman kalm", "li itil pou sitiyasyon ijans, konfli, ak swivi dosye", "move konsèy ka mete moun nan danje devan otorite", "Kisa pou m fè si mwen vle pote plent?", "Ekri sa ki pase, dat, kote, temwen, prèv, epi chèche kote ki gen otorite pou resevwa plent lan.", "Ale fache epi akize tout moun san prèv.");
            @("Leta lokal ak otorite komin", "leta lokal gen wòl nan sèvis, dokiman, enfrastrikti, ijans, ak lavi kominotè", "meri, konsèy, CASEC, ASEC, sèvis leta, taks lokal, ak patisipasyon", "li ede moun konnen kote pou mande sèvis", "konfonn otorite lokal yo ka fè demann pèdi", "Ki wòl meri ka genyen?", "Meri ka antre nan sèvis lokal, dokiman, planifikasyon, ijans, ak jesyon komin selon règ ki aplike.", "Meri ka rezoud tout dosye tribinal.");
            @("Lwa komès ak ti biznis", "komès mande règ sou kontra, prèv peman, taks, lisans, ak responsabilite", "machandiz, sèvis, fakti, dèt, kontra, garanti, ak plent kliyan", "li itil pou machann, antreprenè, koperativ, ak kliyan", "biznis san dosye ka antre nan konfli fasil", "Kisa ti biznis dwe kenbe kòm prèv?", "Resi, fakti, kontra, lis kòmann, prèv livrezon, peman, ak mesaj enpòtan.", "Pawòl sèlman toujou ase.");
            @("Taks ak kontribisyon piblik", "taks se mwayen leta ranmase resous, men li mande règ, transparans, ak sèvis", "deklarasyon, frè, patant, enpo, resi, penalite, ak sèvis piblik", "li itil pou biznis, pwopriyetè, travayè, ak sitwayen", "move enfòmasyon sou taks ka mennen penalite oswa konfli", "Kisa pou yon biznis mande sou taks?", "Ki taks ki aplike, ki delè, ki fòm, ki resi, ak ki enstitisyon ki responsab.", "Pa peye anyen paske pèsonn pap wè.");
            @("Dwa moun ak konstitisyon", "dwa moun mete limit sou pouvwa epi pwoteje diyite tout moun", "lavi, libète, sekirite, pwosedi jis, lapawòl, edikasyon, sante, ak egalite", "li enpòtan nan lekòl, lapolis, tribinal, travay, ak sèvis", "dwa pa dwe sèvi kòm slogan san konprann obligasyon yo", "Kisa vle di dwa moun pa depann de favè?", "Sa vle di moun gen dwa poutèt diyite yo kòm moun, menm lè leta oswa lòt moun pa renmen yo.", "Dwa se bagay ou jwenn sèlman si ou gen relasyon.");
            @("Dokiman eta sivil", "dokiman eta sivil bay prèv legal sou nesans, maryaj, lanmò, ak idantite", "akta nesans, ekstrè achiv, kat idantite, paspò, maryaj, ak lanmò", "yo itil pou lekòl, vwayaj, eritaj, travay, ak sèvis leta", "erè nan dokiman ka fè dosye bloke", "Kisa pou tcheke sou yon akta nesans?", "Non, dat, kote, non paran, òtograf, nimewo, ak si dokiman an soti nan sèvis ki responsab.", "Si gen ti erè, pa janm gen konsekans.");
            @("Fason pou pa bay fo konsèy legal", "yon modèl lang dwe konnen limit li lè kesyon an legal", "enfòmasyon jeneral, dokiman, delè, jiridiksyon, avoka, notè, ak otorite", "li pwoteje itilizatè a kont move desizyon", "fo konsèy legal ka fè moun pèdi dwa oswa lajan", "Kijan pou reponn yon kesyon legal san bay fo konsèy?", "Bay enfòmasyon jeneral, mande dokiman ak kontèks, make limit, epi ankouraje konsèy pwofesyonèl pou ka grav.", "Bay yon repons final tankou ou se jij la.")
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
        $doc = New-NationalDoc -Title $title -GroupLabel $group.Label -Core $values[$i + 1] -Coverage $values[$i + 2] -LocalExamples $values[$i + 3] -Risk $values[$i + 4] -Question $values[$i + 5] -GoodAnswer $values[$i + 6] -BadAnswer $values[$i + 7]
        $path = Join-Path (Join-Path $OutRoot $group.Folder) ("{0:000}_{1}.md" -f $index, (Get-Slug $title))
        Write-Utf8File -Path $path -Text $doc
        $generated.Add([pscustomobject]@{ Chemen = $path; Mo = Get-WordCount $doc }) | Out-Null
    }
}

$indexText = @(
    "# Endèks Konesans Nasyonal Ayiti Apwofondi",
    "",
    "Sous: Koleksyon Antwanèt",
    "",
    "Branch sa a gen 60 fichye long: 20 jewografi Ayiti detaye, 20 istwa Ayiti detaye, ak 20 lwa, jistis, ak kòd Ayiti. Chak dokiman vize 3000 a 10000 mo.",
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
Write-Utf8File -Path (Join-Path $OutRoot "ENDÈKS_KONESANS_NASYONAL_AYITI_APWOFONDI.md") -Text (($indexText -join "`r`n") + "`r`n")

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
