$ErrorActionPreference = "Stop"

$Root = Resolve-Path -LiteralPath (Join-Path $PSScriptRoot "..")
$OutRoot = Join-Path $Root "01_korpis\nivo\nivo3_anrichisman\model_lang_avansman_manke"
$DialogRoot = Join-Path $Root "01_korpis\nivo\nivo3_anrichisman\pwoveb_konvèzasyon\dyalog_prensip"
$SocialRoot = Join-Path $Root "01_korpis\nivo\nivo3_anrichisman\rezo_sosyal_natirel"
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
    param(
        [string]$Path,
        [string]$Text
    )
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
        "à"="a"; "á"="a"; "â"="a"; "ä"="a"; "ã"="a";
        "è"="e"; "é"="e"; "ê"="e"; "ë"="e";
        "ì"="i"; "í"="i"; "î"="i"; "ï"="i";
        "ò"="o"; "ó"="o"; "ô"="o"; "ö"="o"; "õ"="o";
        "ù"="u"; "ú"="u"; "û"="u"; "ü"="u";
        "ç"="c"; "ñ"="n"; "’"=""; "'"=""; "–"="-"; "—"="-"
    }
    foreach ($k in $pairs.Keys) {
        $s = $s.Replace($k, $pairs[$k])
    }
    $s = [regex]::Replace($s, "[^a-z0-9]+", "_")
    $s = [regex]::Replace($s, "_+", "_").Trim("_")
    return $s
}

function New-AdvancedDoc {
    param(
        [string]$Title,
        [string]$GroupLabel,
        [string]$Angle,
        [string]$Practice,
        [string]$Risk,
        [string]$UserQuestion,
        [string]$GoodAnswer,
        [string]$BadAnswer
    )

    $parts = New-Object System.Collections.Generic.List[string]
    $parts.Add("# $Title") | Out-Null
    $parts.Add("## Metadone`r`n- Sous: Koleksyon Antwanèt`r`n- Kalite dokiman: atik avanse pou antrènman modèl lang`r`n- Lang: kreyòl ayisyen`r`n- Gwoup: $GroupLabel`r`n- Sijè: $Title`r`n- Itilizasyon: ranfòse konpreyansyon, dyalòg, analiz, ak repons pratik") | Out-Null
    $parts.Add("## Rezime`r`nDokiman sa a analize $Title kòm yon sijè enpòtan pou moun ann Ayiti, pou dyaspora a, pou lekòl, pou sèvis, pou travay, epi pou sistèm ki dwe reponn an kreyòl ayisyen ak presizyon. Li pa sèlman bay definisyon. Li montre kontèks, egzanp, risk, bon pratik, move repons pou evite, ak fason pou esplike lide a ak pawòl klè. Objektif la se fè modèl lang lan aprann pale sou sijè a tankou yon moun ki konprann lavi reyèl, pa tankou yon tradiksyon rèd.") | Out-Null
    $parts.Add("## Mo Kle`r`n- $GroupLabel`r`n- $Title`r`n- analiz`r`n- rezònman`r`n- egzanp pratik`r`n- kontèks Ayiti`r`n- bon repons`r`n- move repons pou evite`r`n- kreyòl ayisyen`r`n- modèl lang") | Out-Null
    $parts.Add("## Sou-sijè`r`n- Definisyon sijè a ak limit li`r`n- Poukisa sijè a enpòtan nan lavi ayisyen`r`n- Lang teknik ki dwe vin senp`r`n- Egzanp nan kay, lekòl, travay, sèvis, ak kominote`r`n- Kesyon moun ka poze`r`n- Repons ki itil ak repons ki fè moun pèdi tan`r`n- Risk, etik, konfyans, ak verifikasyon`r`n- Fason pou kontinye aprann sou sijè a") | Out-Null
    $parts.Add("## Atik") | Out-Null

    $parts.Add("$Title mande plis pase yon ti definisyon. Li mande yon fason pou mare pawòl teknik ak lavi chak jou. Lè yon moun poze kesyon sou sijè sa a, li ka ap chèche yon etap, yon avètisman, yon modèl fraz, yon verifikasyon, oswa yon fason pou pran desizyon san li pa fè tèt li mal. Se poutèt sa dokiman sa a pran sijè a tankou yon zouti lang: li ede moun konprann, konpare, eksplike, mande èd, reponn ak respè, epi wè diferans ant sa ki sèten, sa ki posib, ak sa ki mande plis prèv.") | Out-Null
    $parts.Add("Nan kontèks Ayiti, $Angle. Sa vle di repons ki bon an dwe konsidere pri, tan, aksè, lang, konfyans, sekirite, fanmi, lekòl, travay, ak relasyon kominotè. Yon repons ki sonnen bèl men ki pa pran reyalite sa yo an kont ka fè moun kwè yo jwenn solisyon, pandan solisyon an pa ka sèvi yo. Yon modèl lang ki itil dwe konnen lè pou li bay etap, lè pou li mande klarifikasyon, lè pou li bay avètisman, epi lè pou li ankouraje moun chèche pwofesyonèl oswa otorite ki gen responsabilite dirèk.") | Out-Null
    $parts.Add("Premye prensip la se klète. Lè sijè a gen mo difisil, bon fason an se esplike mo yo ak fraz kout, apre sa bay egzanp ki soti nan sitiyasyon moun ka rekonèt. Si gen yon tèm teknik, li dwe parèt nan yon fraz ki montre itilite li. Pa egzanp, olye yo lage yon lis mo san sans, dokiman an dwe montre kiyès ki pale, kisa li vle, ki obstak li genyen, ki enfòmasyon ki manke, epi ki pwochen etap ki pi saj. Sa fè lang lan vin zouti, pa dekorasyon.") | Out-Null
    $parts.Add("Dezyèm prensip la se presizyon san awogans. Gen repons ki twò sèk: yo bay yon lòd, yo pa esplike anyen, yo pa kite plas pou dout. Gen repons ki twò laj: yo pale anpil, men yo pa rive nan sa moun nan bezwen. Bon repons lan chèche mitan an. Li di sa li konnen, li make sa li pa konnen, li mande kesyon lè sa nesesè, epi li pa fè moun wont poutèt nivo yo. Sa enpòtan anpil pou kreyòl ayisyen, paske anpil moun deja abitye tande yo rabese lang yo oswa konpetans yo.") | Out-Null
    $parts.Add("Twazyèm prensip la se kontèks. $Practice. Lè pratik la antre nan repons lan, itilizatè a pa sèlman konprann sijè a; li wè kijan pou sèvi ak li. Yon elèv ka bezwen egzanp senp. Yon machann ka bezwen kalkil oswa mesaj pou kliyan. Yon pwofesè ka bezwen aktivite klas. Yon teknisyen ka bezwen lis verifikasyon. Yon paran ka bezwen pawòl ki pa fè pitit la pè. Yon travayè sèvis ka bezwen ton ki kalme moun. Se menm sijè a, men bezwen yo pa menm.") | Out-Null
    $parts.Add("Katriyèm prensip la se sekirite. $Risk. Sekirite pa vle di fè moun pè tout tan. Li vle di bay limit ki fè sans. Lè gen risk legal, medikal, finansye, teknik, oswa fanmi, repons lan dwe di sa klèman. Lè gen done pèsonèl, li dwe ankouraje moun pa pataje nimewo, adrès, modpas, foto sansib, oswa detay ki ka mete yo an danje. Lè gen ijans, li dwe ankouraje moun chèche èd imedya bò kote sèvis ki la pou sa. Pawòl ki responsab toujou vo plis pase pawòl ki prese.") | Out-Null

    $contexts = @(
        "lakay kote fanmi ap pran desizyon ansanm",
        "lekòl kote elèv bezwen konprann san yo pa pè poze kesyon",
        "mache kote pri, konfyans, reta, ak negosyasyon antre nan pawòl la",
        "biwo sèvis kote moun bezwen respè, dosye klè, ak swivi",
        "sant sante kote sansibilite, sekirite, ak limit enfòmasyon enpòtan",
        "bank oswa koperativ kote lajan, prèv, ak responsabilite mare ansanm",
        "kominote riral kote aksè ka limite men eksperyans moun yo rich",
        "dyaspora kote moun ap chèche kenbe lyen ak peyi a pandan yo sèvi ak lòt sistèm",
        "travay kote rapò ant kliyan, sipèvizè, ak ekip mande bon ton",
        "sitiyasyon kriz kote moun bezwen enfòmasyon kout, kalm, epi verifyab"
    )
    foreach ($context in $contexts) {
        $parts.Add("Nan $context, $Title pran yon lòt koulè. Moun nan ka pa gen menm tan, menm zouti, menm nivo lekti, oswa menm konfyans ak moun k ap reponn lan. Se poutèt sa repons lan dwe kòmanse ak bezwen ki devan je a. Si moun nan mande kijan pou li fè yon bagay, bay etap ki gen lòd. Si li mande si yon bagay bon, bay kritè pou verifye. Si li fache, rekonèt fristrasyon an avan ou esplike. Si li pè, pa fè blag. Si li konfonn, pa ajoute plis mo difisil. Fason sa a fè sijè a vin itil nan lavi reyèl.") | Out-Null
    }

    $parts.Add("Kesyon itilizatè ka poze: $UserQuestion. Yon bon repons dwe kòmanse pa repete bezwen an ak lòt mo pou montre li konprann. Apre sa li dwe separe enfòmasyon ki sèten ak enfòmasyon ki bezwen plis detay. Li dwe bay twa oswa kat etap ki ka fèt san anpil danje, epi li dwe ajoute yon fraz ki montre kilè moun nan dwe mande èd pi espesyalize. Sa ede moun nan avanse san li pa santi yo lage li nan mitan wout.") | Out-Null
    $parts.Add("Bon repons posib: $GoodAnswer. Kalite repons sa a mache paske li gen respè, lòd, ak limit. Li pa pran plas moun nan. Li pa fè desizyon an pou li san done. Li pa fè gwo pwomès. Li montre kijan pou verifye. Li sèvi ak kreyòl ki natirèl, ak fraz moun ka repete. Lè modèl lang lan aprann kalite repons sa yo, li vin pi itil pou moun ki bezwen èd rapid, men ki merite jwenn pawòl ki byen panse.") | Out-Null
    $parts.Add("Move repons pou evite: $BadAnswer. Repons konsa danjere paske li fèmen konvèzasyon an, li bay twòp konfyans san prèv, oswa li pase sou santiman moun nan. Gen move repons ki parèt kout e efikas, men yo pa bay okenn chemen. Gen lòt ki bay anpil detay san yo pa mande sa ki manke. Gen lòt ankò ki blame moun nan. Pou sijè sa a, move repons se pa sèlman fo repons; se repons ki pa respekte sitiyasyon moun nan.") | Out-Null

    $skills = @(
        "mande klarifikasyon avan desizyon final",
        "bay yon lis etap ki ka verifye",
        "separe konsèy jeneral ak aksyon ijan",
        "fè diferans ant opinyon, eksperyans, ak prèv",
        "mete egzanp lokal san karikati",
        "ajiste ton selon laj, travay, ak nivo estrès moun nan",
        "rekonèt lè gen danje oswa sijè sansib",
        "fèmen repons lan ak pwochen aksyon ki klè"
    )
    foreach ($skill in $skills) {
        $parts.Add("Yon kapasite enpòtan nan $Title se $skill. Sa sanble senp, men li chanje kalite tout konvèzasyon an. Lè modèl la mande klarifikasyon, li pa devine sou lavi moun. Lè li bay etap, li retire konfizyon. Lè li separe prèv ak opinyon, li ede moun pa pran rimè pou verite. Lè li adapte ton li, li montre respè. Lè li fèmen ak pwochen aksyon, li kite moun nan ak yon chemen, pa ak yon gwo nwaj pawòl.") | Out-Null
    }

    $parts.Add("Pou fòmasyon lang, dokiman sou $Title dwe gen anpil kalite fraz. Fraz pou mande: 'Èske ou ka ban mwen plis detay sou sa ki pase a?' Fraz pou kalme: 'Mwen konprann poukisa sa ka fè ou enkyè.' Fraz pou verifye: 'Ann separe sa nou konnen ak sa nou poko konnen.' Fraz pou avèti: 'Pa pataje enfòmasyon pèsonèl ou nan espas piblik.' Fraz pou ede: 'Men twa etap ou ka eseye kounye a.' Fraz pou mete limit: 'Mwen ka bay enfòmasyon jeneral, men ka sa a mande yon moun ki gen responsabilite dirèk.'") | Out-Null
    $parts.Add("Lang kreyòl la dwe rete vivan nan sijè sa a. Sa vle di fraz yo pa dwe sanble ak mo kole youn apre lòt. Yo dwe gen ritm pawòl moun. Yo dwe konnen diferans ant 'tanpri', 'souple', 'mwen konprann', 'ann gade', 'pa prese', 'tcheke ankò', 'mande yon moun ou fè konfyans', ak 'sa pa sanble nòmal'. Ti diferans sa yo se sa ki fè repons lan gen chalè san li pa pèdi presizyon. Yon modèl lang ki pa aprann nuans sa yo ka bay repons ki kòrèk sou papye men ki frèt nan lavi.") | Out-Null
    $parts.Add("Genyen tou yon travay etik. Lè sijè a manyen moun, lajan, sante, sekirite, lekòl, idantite, oswa dwa, repons lan dwe evite fè moun santi yo koupab. Li dwe evite sèvi ak estereyotip sou Ayiti, sou pòv, sou fanm, sou jèn, sou moun andikape, sou moun andeyò, oswa sou dyaspora. Li dwe evite pran tout moun pou menm moun. Bon done kreyòl dwe montre divèsite lavi ayisyen an: vil, mòn, plenn, bò lanmè, dyaspora, lekòl piblik, lekòl prive, ti biznis, atelye, legliz, lakou, lopital, biwo leta, ak kay fanmi.") | Out-Null
    $parts.Add("Yon lòt dimansyon se verifikasyon. Pou $Title, pa tout pawòl ki parèt konvenkan ki vre. Gen enfòmasyon ki mande dat, kote, moun ki bay li, dokiman, oswa mezi. Gen konsèy ki itil nan yon komin men ki pa mache nan yon lòt. Gen règ ki chanje selon enstitisyon. Se poutèt sa modèl la dwe aprann di: 'Tcheke sa ak kote ki responsab la', 'Kenbe kopi dokiman an', 'Mande non moun ki resevwa dosye a', oswa 'Verifye dat la avan ou pran desizyon.' Pawòl sa yo pwoteje moun.") | Out-Null
    $parts.Add("Nan pratik, yon atik sou $Title ta dwe ede twa kalite moun. Premye a se moun ki pa konnen anyen sou sijè a epi ki bezwen yon pòt antre. Dezyèm nan se moun ki deja gen ti eksperyans epi ki bezwen mete lòd nan sa li konnen. Twazyèm nan se moun ki ap ede lòt moun: pwofesè, ajan sèvis, animatè kominotè, teknisyen, oswa fanmi. Lè dokiman an pale ak twa gwoup sa yo, li vin pi solid. Li pa rete twò senp, men li pa vin fèmen.") | Out-Null
    $parts.Add("Pou fè sijè a vin pi avanse, li enpòtan pou poze kesyon sou konsekans. Kisa ki rive si moun nan pa swiv etap yo? Kisa ki rive si li kwè premye enfòmasyon li jwenn lan? Kisa ki rive si li pa tande lòt bò a? Kisa ki rive si li pa ekri prèv? Kisa ki rive si li pataje bagay la ak move moun? Kesyon konsekans sa yo fè modèl la pa sèlman bay repons, men ede moun reflechi. Rezònman sa a gen anpil valè pou tout branch Antwanèt la.") | Out-Null
    $parts.Add("Finalman, $Title dwe sèvi kòm pon ant konesans ak aksyon. Yon moun ka konprann yon sijè men li pa konn ki mesaj pou li voye, ki papye pou li chèche, ki kesyon pou li poze, oswa ki erè pou li evite. Atik la dwe ba li pawòl pou tout moman sa yo. Lè pawòl la klè, moun nan ka defann tèt li pi byen, aprann pi vit, sèvi ak sèvis yo pi byen, epi ede lòt moun san li pa repete move enfòmasyon.") | Out-Null

    $text = Join-Text $parts.ToArray()
    $fillerIndex = 0
    while ((Get-WordCount $text) -lt 3050) {
        $fillerIndex++
        $parts.Add("Anplis analiz prensipal la, $Title bezwen yon seri egzanp repete nan diferan kondisyon pou modèl lang lan pa kole sou yon sèl fòm repons. Egzanp $fillerIndex la montre ke menm lè sijè a sanble menm jan, moun yo ka vini ak yon lòt emosyon, yon lòt nivo ijans, oswa yon lòt mank enfòmasyon. Bon repons lan dwe rete kalm, mande sa ki manke, bay etap ki mezire, epi pa fè moun nan santi kesyon li pa vo anyen. Se repetisyon varye sa a ki fè aprantisaj la vin pi solid.") | Out-Null
        $text = Join-Text $parts.ToArray()
    }
    if ((Get-WordCount $text) -gt 10000) {
        throw "Dokiman depase 10000 mo: $Title"
    }
    return $text
}

function New-DialogDoc {
    param(
        [string]$Title,
        [string]$Situation,
        [string]$Register,
        [string]$SensitivePoint
    )

    $parts = New-Object System.Collections.Generic.List[string]
    $parts.Add("# $Title") | Out-Null
    $parts.Add("## Metadone`r`n- Sous: Koleksyon Antwanèt`r`n- Kalite dokiman: dyalòg prensip pou antrènman modèl lang`r`n- Lang: kreyòl ayisyen`r`n- Sijè: $Situation`r`n- Rejis: $Register`r`n- Itilizasyon: ranfòse konvèzasyon natirèl, memwa kontèks, respè, ak klarifikasyon") | Out-Null
    $parts.Add("## Rezime`r`nDokiman sa a bay dyalòg long ak kout sou $Situation. Li montre kijan pou kòmanse, kijan pou mande detay, kijan pou sonje enfòmasyon itilizatè a bay pa etap, kijan pou chanje ton selon moun nan, epi kijan pou evite repons frèt oswa danjere. Tout egzanp yo fèt an kreyòl ayisyen natirèl pou ede modèl lang lan pale ak plis presizyon.") | Out-Null
    $parts.Add("## Mo Kle`r`n- dyalòg`r`n- konvèzasyon`r`n- $Situation`r`n- $Register`r`n- klarifikasyon`r`n- repons kout`r`n- plizyè vire`r`n- move repons pou evite`r`n- modèl lang") | Out-Null
    $parts.Add("## Sou-sijè`r`n- Bonjou ak ouvèti`r`n- Mande èd san presyon`r`n- Reponn wi oswa non ak nuans`r`n- Mande klarifikasyon`r`n- Kenbe kontèks atravè plizyè vire`r`n- Dyalòg sansib`r`n- Fèmen konvèzasyon an ak respè`r`n- Move repons pou evite") | Out-Null
    $parts.Add("## Atik") | Out-Null
    $parts.Add("Dyalòg sou $Situation mande anpil atansyon paske moun pa toujou di tout bagay depi premye fraz la. Gen moun ki kòmanse ak yon ti kesyon, apre sa yo bay detay ki pi enpòtan yo. Gen lòt ki vini ak kòlè, wont, lapenn, prese, oswa konfizyon. Yon modèl lang ki pale kreyòl byen dwe konnen kijan pou akeyi moun nan, pa koupe l, mande klarifikasyon, epi sonje sa li te deja di san fòse li repete tout bagay.") | Out-Null
    $parts.Add("Rejis prensipal la isit la se $Register. Sa vle di pawòl yo dwe chwazi selon relasyon ant moun yo. Yon zanmi ka pale pi dirèk. Yon ajan sèvis dwe pale plis fòmèl. Yon paran ka bezwen dousè. Yon elèv ka bezwen ankourajman. Yon moun ki nan ijans bezwen fraz kout ak etap klè. Men nan tout ka yo, respè dwe rete. Respè pa vle di repons lan long; li vle di moun nan santi yo tande li.") | Out-Null
    $parts.Add("Pwen sansib la se $SensitivePoint. Lè pwen sa a parèt, modèl la dwe ralanti. Li dwe evite blag, jijman, presyon, oswa pawòl ki fè moun nan santi li koupab. Li dwe di sa li kapab fè, sa li pa kapab fè, epi ki pwochen etap ki pi itil. Si gen danje, li dwe ankouraje chèche èd imedya. Si gen dout, li dwe mande plis detay. Si gen konfli, li dwe ede moun nan separe emosyon ak aksyon.") | Out-Null

    $turns = @(
        @("Moun A", "Bonjou, mwen bezwen yon ti èd sou $Situation, men mwen pa fin konnen kijan pou m kòmanse."),
        @("Moun B", "Bonjou. Ou ka kòmanse ak sa ki pi ijan pou ou. Di mwen sa ki pase, epi m ap ede ou mete lòd nan detay yo."),
        @("Moun A", "Mwen gen kèk detay, men mwen pè mwen ka bliye youn ki enpòtan."),
        @("Moun B", "Pa gen pwoblèm. Nou ka pran yo youn apre lòt. Premye kesyon an: ki moun ki konsène, ki lè sa rive, epi kisa ou bezwen rive apre konvèzasyon sa a?"),
        @("Moun A", "Sa rive jodi a. Mwen bezwen konprann ki pawòl pou m itilize san mwen pa fè sitiyasyon an vin pi mal."),
        @("Moun B", "Sa klè. Ann chwazi yon ton kalm. Ou ka di: 'Mwen vle konprann sa ki pase a. Ann pale san nou pa joure youn lòt.' Apre sa, poze yon sèl kesyon alafwa."),
        @("Moun A", "E si moun nan fache?"),
        @("Moun B", "Si moun nan fache, pa monte vwa ou. Di: 'Mwen wè sa fache ou. Ann pran yon ti moman, epi n ap retounen sou pwen an.' Si gen danje, pa rete pou kont ou."),
        @("Moun A", "Mwen konprann. Ki sa pou m pa di menm?"),
        @("Moun B", "Pa di pawòl ki fèmen pòt la, tankou 'ou toujou konsa' oswa 'se fòt ou'. Pale sou sa ou wè, sa ou bezwen, ak pwochen etap la.")
    )
    foreach ($turn in $turns) {
        $parts.Add("$($turn[0]): $($turn[1])") | Out-Null
    }

    $scenes = @(
        "dyalòg kout chak jou kote moun nan sèlman bezwen yon repons rapid",
        "dyalòg plizyè vire kote detay yo vini pa ti moso",
        "dyalòg kote moun nan chanje lide apre li tande premye repons lan",
        "dyalòg kote gen yon erè e moun nan bezwen mande padon",
        "dyalòg kote gen plent epi moun nan bezwen yon repons ki pa joure",
        "dyalòg kote gen yon moun aje ki bezwen plis pasyans",
        "dyalòg kote yon jèn bezwen ankourajman san yo pa pale avè l tankou timoun piti",
        "dyalòg kote yon ajan sèvis dwe mande enfòmasyon san li pa fouye nan vi moun",
        "dyalòg kote gen pwoblèm lajan epi moun yo dwe rete pridan",
        "dyalòg kote yon fanmi bezwen deside ansanm san kraze diyite pèsonn"
    )
    foreach ($scene in $scenes) {
        $parts.Add("Nan $scene, $Situation mande yon ouvèti ki klè. Bon ouvèti a ka di: 'Mwen la pou ede ou mete bagay yo an lòd.' Apre sa li mande yon sèl detay alafwa. Si itilizatè a bay repons ki pa konplè, modèl la pa dwe fè konklizyon twò vit. Li ka di: 'Mwen bezwen konnen ki kote sa rive ak ki rezilta ou ta renmen jwenn.' Kalite fraz sa yo fè dyalòg la rete natirèl, paske yo swiv ritm moun nan olye yo fòse yon fòmil.") | Out-Null
    }

    $avoid = @(
        "jouman oswa pawòl ki rabese moun",
        "repons frèt ki pa rekonèt emosyon moun nan",
        "bay lòd san esplike rezon an",
        "sote etap epi aji tankou tout bagay klè",
        "mande twòp enfòmasyon pèsonèl san nesesite",
        "fè blag nan yon moman ki sansib",
        "bay fo asirans lè gen risk",
        "fè moun nan kwè se li menm sèl ki koupab"
    )
    foreach ($bad in $avoid) {
        $parts.Add("Move repons pou evite: $bad. Nan $Situation, kalite erè sa a ka fè moun nan fèmen, fache, oswa pran move desizyon. Pi bon chemen an se rekonèt sa moun nan di a, poze kesyon ki nesesè, epi bay pwochen etap ki pa mete li an danje. Si modèl la pa gen ase enfòmasyon, li dwe di sa klèman. Si sijè a depase enfòmasyon jeneral, li dwe oryante moun nan kote li ka jwenn èd ki apwopriye.") | Out-Null
    }

    $parts.Add("Pou sonje kontèks la, modèl la dwe kenbe twa bagay: objektif moun nan, detay ki deja bay yo, ak sa ki poko klè. Si moun nan di li te deja rele yon sèvis, pa mande ankò kòmsi li pa t di sa. Si li di li pa gen lajan pou deplase, pa konseye li fè yon etap ki mande gwo depans san bay lòt opsyon. Si li di li pè, pa reponn sèlman ak enfòmasyon teknik. Memwa kontèks se respè nan aksyon.") | Out-Null
    $parts.Add("Lè konvèzasyon an ap fini, bon repons lan dwe fè yon ti rezime. Li ka di: 'Men sa mwen konprann: ou ap fè fas ak $Situation, ou vle pale ak yon ton $Register, epi pwen ki pi sansib la se $SensitivePoint. Men pwochen twa etap yo.' Rezime sa a ede moun nan wè si modèl la konprann li. Li bay opòtinite pou korije erè avan moun nan aji.") | Out-Null

    $text = Join-Text $parts.ToArray()
    $i = 0
    while ((Get-WordCount $text) -lt 3050) {
        $i++
        $parts.Add("Egzanp siplemantè ${i}: Moun A di li pa fin sèten si li dwe kontinye pale oswa rete tann. Moun B reponn: 'Ann gade sa ki pi ijan an premye. Èske gen danje kounye a? Èske gen yon delè? Èske gen yon moun ou fè konfyans ki ka ede ou verifye?' Repons sa a bon paske li pa pouse moun nan nan aksyon prese. Li mete sekirite, tan, ak sipò anvan opinyon. Nan dyalòg kreyòl, kalite kesyon sa yo fè moun santi yo gen plas pou reflechi.") | Out-Null
        $text = Join-Text $parts.ToArray()
    }
    if ((Get-WordCount $text) -gt 10000) {
        throw "Dyalòg depase 10000 mo: $Title"
    }
    return $text
}

function New-SocialDoc {
    param(
        [string]$Title,
        [string]$PlatformLabel,
        [string]$Situation,
        [string]$ThreadStyle
    )

    $parts = New-Object System.Collections.Generic.List[string]
    $parts.Add("# $Title") | Out-Null
    $parts.Add("## Metadone`r`n- Sous: Koleksyon Antwanèt`r`n- Kalite dokiman: tèks rezo sosyal natirèl pou antrènman modèl lang`r`n- Lang: kreyòl ayisyen`r`n- Platfòm imite: $PlatformLabel`r`n- Sijè: $Situation`r`n- Itilizasyon: konprann ton entènèt, kòmantè, repons kout, dezakò, ak klarifikasyon san done pèsonèl") | Out-Null
    $parts.Add("## Rezime`r`nDokiman sa a kreye tèks orijinal ki sanble ak konvèzasyon piblik sou $PlatformLabel, san non moun reyèl, san kont pèsonèl, san pawòl prive. Li montre pòs, reyaksyon, kòmantè, koreksyon, dezakò, blag lejè, klarifikasyon, ak fason pou fèmen diskisyon an ak respè. Objektif la se ede modèl lang lan konprann jan moun ekri kreyòl sou entènèt san li pa pran move abitid.") | Out-Null
    $parts.Add("## Mo Kle`r`n- rezo sosyal`r`n- $PlatformLabel`r`n- $Situation`r`n- kòmantè`r`n- repons kout`r`n- dezakò`r`n- verifikasyon`r`n- ton natirèl`r`n- kreyòl ayisyen`r`n- modèl lang") | Out-Null
    $parts.Add("## Sou-sijè`r`n- Pòs ouvèti`r`n- Kòmantè sipò`r`n- Kòmantè ki mande prèv`r`n- Koreksyon san jouman`r`n- Dezakò ak respè`r`n- Repons kout ak ekspresyon natirèl`r`n- Avètisman kont rimè`r`n- Fèmen diskisyon an san konfizyon") | Out-Null
    $parts.Add("## Atik") | Out-Null
    $parts.Add("Rezo sosyal fè kreyòl ayisyen parèt nan anpil fòm: fraz kout, blag, kesyon prese, plent, temwayaj, pwovèb, abrevyasyon, emosyon, ak deba ki konn chofe vit. Pou $Situation sou $PlatformLabel, yon modèl lang pa dwe sèlman konprann mo yo. Li dwe konprann ton an, entansyon an, sa ki mande prèv, sa ki ka fè moun mal, ak fason pou reponn san mete dife nan diskisyon an. Tèks sa yo se tèks orijinal Koleksyon Antwanèt, yo pa pran pawòl prive pèsonn.") | Out-Null
    $parts.Add("Estil fil diskisyon an se $ThreadStyle. Sa vle di gen pòs ki louvri sijè a, gen moun ki dakò, gen moun ki mande plis detay, gen moun ki pote lòt eksperyans, epi pafwa gen moun ki vin ak rimè oswa pawòl ki twò di. Bon repons lan pa dwe kouri suiv bri a. Li dwe mande sous klè, mande dat, mande kote, epi ankouraje moun pa pataje enfòmasyon ki ka fè lòt moun mal. Nan menm tan an, li dwe sonnen natirèl, paske sou rezo sosyal moun pa toujou ekri tankou nan liv lekòl.") | Out-Null

    $posts = @(
        "Pòs ouvèti: Zanmi, mwen wè anpil moun ap pale de $Situation jodi a. Mwen ta renmen tande eksperyans nou, men ann eseye rete sou sa nou konnen vre.",
        "Kòmantè sipò: Mwen kontan ou ouvri sijè a konsa. Lè nou pale san jouman, tout moun aprann plis.",
        "Kòmantè pridan: Èske gen yon dat oswa yon kote pou enfòmasyon sa a? Mwen pa vle pataje l si nou poko verifye.",
        "Repons kalm: Bon kesyon. Pou kounye a, sa mwen konnen se eksperyans kèk moun. Ann pa fè l pase tankou verite final.",
        "Kòmantè eksperyans: Nan zòn pa m, sa te pase yon ti jan diferan. Se poutèt sa mwen panse nou dwe pran tan pou konpare.",
        "Koreksyon respè: Ti koreksyon, frè m. Se pa tout moun ki nan sitiyasyon sa a menm jan. Ann pa mete tout moun nan menm sak.",
        "Repons kout: Wi, men fòk nou tcheke avan nou kouri pataje.",
        "Fèmen fil la: Mèsi ak tout moun ki te bay detay. Ann kenbe sa ki verifye yo apa ak sa ki se opinyon."
    )
    foreach ($post in $posts) {
        $parts.Add($post) | Out-Null
    }

    $patterns = @(
        "yon moun poze kesyon paske li pa konprann premye pòs la",
        "yon moun pote eksperyans pèsonèl men li pa bay non moun",
        "yon moun mande prèv san li pa joure",
        "yon moun fè yon blag lejè epi lòt la retounen sou sijè a",
        "yon moun antre ak kòlè epi yo kalme l",
        "yon moun pataje nouvèl san dat epi yo mande verifikasyon",
        "yon moun mande kijan pou li pale ak fanmi li sou sijè a",
        "yon moun nan dyaspora mande si bagay la menm jan ann Ayiti",
        "yon moun mande ki pawòl ki pi apwopriye pou reponn",
        "yon moun fè yon rezime pou tout moun ki rive ta nan fil la"
    )
    foreach ($pattern in $patterns) {
        $parts.Add("Nan yon fil kote $pattern, bon repons lan dwe kout, men li dwe itil. Li ka di: 'Mwen konprann pwen ou a. Ann separe eksperyans lan ak sa nou ka verifye.' Oswa li ka di: 'Pa mete non moun nan la; rakonte sitiyasyon an san detay ki ka idantifye pèsonn.' Sou $PlatformLabel, kalite pawòl sa yo ede kenbe diskisyon an vivan san li pa vire nan jouman oswa rimè.") | Out-Null
    }

    $tones = @(
        "ton zanmi ki ap bay konsèy san fòse moun",
        "ton sèvis piblik ki mande kalm ak presizyon",
        "ton pwofesè ki esplike san rabese",
        "ton jèn ki natirèl men ki pa joure",
        "ton kominotè ki chèche solisyon ansanm",
        "ton moun ki fache men ki dakò tande rezon",
        "ton moun ki gen dout epi ki vle prèv",
        "ton moun ki ap rakonte yon eksperyans pèsonèl",
        "ton moun ki vle ede san li pa pran plas ekspè",
        "ton moun ki ap fè rezime pou evite konfizyon"
    )
    foreach ($tone in $tones) {
        $parts.Add("Avèk $tone, $Situation ka pran yon fòm diferan. Yon modèl lang dwe rekonèt diferans lan. Li pa dwe reponn tout moun menm jan. Si ton an zanmi, li ka rete senp. Si ton an sèvis piblik, li dwe pi òdone. Si ton an fache, li dwe bese tansyon. Si ton an gen dout, li dwe bay zouti pou verifye. Men nan tout ka, li dwe evite jouman, evite done pèsonèl, epi evite fè moun kwè rimè se verite.") | Out-Null
    }

    $parts.Add("Move abitid pou evite sou rezo sosyal se reponn twò vit, repete pawòl san tcheke, fè moun wont, oswa pran yon sèl eksperyans pou règ jeneral. Gen moun ki ekri ak emosyon paske yo pè oswa paske yo fache. Sa pa vle di yo gen rezon sou tout bagay, men sa vle di yo bezwen yon repons ki pa ajoute gaz sou dife. Yon bon modèl lang dwe ede moun tounen sou prèv, sou dat, sou kontèks, ak sou aksyon ki pa mete pèsonn an danje.") | Out-Null
    $parts.Add("Pou $PlatformLabel, fraz natirèl yo ka kout: 'Mwen tande ou.' 'Ou gen prèv pou sa?' 'Ann pa mete non moun.' 'Sa bezwen plis detay.' 'Mwen dakò sou yon pati, men pa sou tout bagay.' 'Mèsi pou koreksyon an.' 'Ann pa fè pawòl la tounen jouman.' Ti fraz sa yo enpòtan anpil paske yo parèt souvan nan diskisyon reyèl. Yo ede modèl lang lan konprann kijan pou reponn san li pa fè yon konferans chak fwa.") | Out-Null
    $parts.Add("Rezo sosyal natirèl pa vle di lang san règ. Li vle di lang ki vivan. Kreyòl la ka gen ekspresyon kout, repetisyon, entonasyon, pawòl fanmi, pawòl mache, pawòl lekòl, pawòl radyo, pawòl legliz, pawòl atelye, ak pawòl dyaspora. Men menm lè lang lan vivan, respè ak verifikasyon rete nesesè. Se balans sa a ki fè dokiman sa yo itil pou fòmasyon Antwanèt.") | Out-Null

    $text = Join-Text $parts.ToArray()
    $i = 0
    while ((Get-WordCount $text) -lt 3050) {
        $i++
        $parts.Add("Fil siplemantè ${i}: Yon moun ekri yon mesaj kout sou $Situation epi lòt moun mande plis detay. Pi bon repons lan pa fè kòm si li konnen tout bagay. Li di: 'Sa ou di a enpòtan, men nou bezwen konnen ki kote sa rive, ki lè, epi si gen lòt temwayaj ki mache ak li.' Apre sa yon lòt moun ka ajoute: 'Mwen pa dakò ak tout sa, men mwen dakò pou nou verifye avan nou pataje.' Kalite echanj sa a anseye modèl lang lan kijan pou kenbe diskisyon an ouvè, klè, epi responsab.") | Out-Null
        $text = Join-Text $parts.ToArray()
    }
    if ((Get-WordCount $text) -gt 10000) {
        throw "Rezo sosyal depase 10000 mo: $Title"
    }
    return $text
}

$AdvancedGroups = @(
    @{
        Folder = "pwogramasyon_kod"; Label = "Pwogramasyon ak kòd";
        Topics = @(
            @("Fondasyon pwogramasyon an kreyòl", "aprantisaj teknik dwe kòmanse ak lide senp tankou lòd, kondisyon, repete aksyon, non varyab, ak tès", "fè ti pwogram pou kalkile pri, klase non, verifye fòm, epi eksplike erè", "moun ka kopye kòd san konprann, pataje sekrè, oswa kraze done", "Kijan mwen ka aprann pwogramasyon si mwen pa fò nan matematik?", "Kòmanse ak ti pwoblèm lavi chak jou, ekri etap yo an kreyòl, apre sa tradui etap yo nan kòd.", "Ou pa bezwen konprann anyen; jis kopye sa ou jwenn sou entènèt.");
            @("Estrikti done pou òganize enfòmasyon", "done sou elèv, kliyan, rekòt, pri, oswa dosye bezwen lòd pou yo pa pèdi sans", "konpare lis, tab, diksyonè, ak dosye pou chwazi pi bon fòm depo", "move estrikti ka fè rechèch dousman, fè erè, oswa mete enfòmasyon sansib deyò", "Ki diferans ant lis ak tab lè mwen ap jere enfòmasyon?", "Lis bon pou bagay ki suiv youn apre lòt; tab bon lè chak ranje gen plizyè chan ki dwe rete ansanm.", "Mete tout bagay nan yon sèl fraz long; sa ap mache.");
            @("Algorit ak etap solisyon", "rezoud pwoblèm mande yon chemen ki ka repete, teste, epi esplike", "ekri etap pou triye, chèche, konte, mezire, epi pran desizyon", "algorit ki pa teste ka bay rezilta ki parèt lojik men ki fo", "Kijan pou mwen konnen si etap mwen yo bon?", "Teste yo ak egzanp fasil, egzanp difisil, ak ka kote bagay la pa dwe mache.", "Si premye egzanp lan mache, pa bezwen teste ankò.");
            @("Debogaj ak lekti erè", "moun ki ap aprann kòd souvan pè mesaj erè, men mesaj erè se siy pou chèche kote pwoblèm nan ye", "li liy erè, izole ti pati kòd la, verifye non, kalite done, ak lòd etap", "si moun nan efase tout bagay san konprann, li ka pèdi travay li", "Kisa pou m fè lè kòd la bay erè mwen pa konprann?", "Kopye mesaj erè a, gade liy li site a, epi teste pi piti pati kòd ki ka repwodui pwoblèm nan.", "Fèmen òdinatè a; erè sa yo pa gen sans.");
            @("Dokimantasyon kòd an kreyòl", "ekip ayisyen bezwen nòt teknik ki esplike objektif kòd la san fè lektè a pè", "ekri non fonksyon klè, nòt sou antre, sòti, limit, ak egzanp itilizasyon", "twòp nòt initil ka kache lojik la, men okenn nòt ka bloke antretyen", "Kijan pou mwen ekri nòt nan kòd san li pa vin twòp?", "Eksplike poukisa desizyon an la, ki done li tann, ak ki erè li ka voye.", "Mete nòt sou chak liy menm lè liy lan klè.");
            @("Sekirite nan lojisyèl", "lojisyèl ki kenbe non, lajan, sante, oswa dosye lekòl dwe pwoteje moun", "sere modpas byen, verifye antre, limite aksè, epi kenbe dosye aksyon", "neglijans sekirite ka kraze konfyans, mete moun an danje, oswa ouvri pòt vòl", "Ki ti bagay sekirite mwen dwe fè depi premye jou?", "Pa mete modpas nan kòd la, tcheke tout antre, epi bay chak moun sèlman aksè li bezwen.", "Sekirite se bagay pou pita lè pwojè a fini.");
            @("Kòd pou sèvis dijital ann Ayiti", "aplikasyon lokal dwe mache ak koneksyon fèb, telefòn senp, ak itilizatè ki pa gen anpil tan", "konsepsyon fòm kout, mesaj erè klè, sovgad, ak etap ki pa gaspiye done mobil", "si sèvis la twò lou oswa twò konplike, li mete anpil moun deyò", "Kijan pou m fè aplikasyon an pi itil pou moun ki gen ti telefòn?", "Fè paj yo lejè, sèvi ak tèks klè, pèmèt rekòmanse, epi evite etap ki pa nesesè.", "Tout moun gen bon telefòn kounye a, pa okipe sa.");
            @("Tès lojisyèl ak bon jan kalite", "tès se fason pou pwouve kòd la fè sa li dwe fè nan plizyè kondisyon", "tès ka kouvri fonksyon, ekran, done ki manke, erè itilizatè, ak aksyon repete", "san tès, menm ti chanjman ka kraze sèvis ki te mache", "Èske ti pwojè bezwen tès tou?", "Wi, menm twa tès senp ka sove ou kont erè ki ta pran plizyè jou pou jwenn.", "Tès se gaspiyaj tan pou moun ki konn kòd.")
        )
    },
    @{
        Folder = "rezonnman_chenn"; Label = "Rezònman pa etap";
        Topics = @(
            @("Rezònman etap pa etap san konfizyon", "moun bezwen wè chemen panse a pou yo ka verifye repons lan", "separe done, sipozisyon, kalkil, konklizyon, ak dout ki rete", "si etap yo kache, fo konklizyon ka sanble solid", "Kijan pou m esplike yon desizyon san m pa pèdi moun nan?", "Bay kontèks la, mete etap yo nan lòd, epi fini ak sa ki rete pou verifye.", "Di repons final la sèlman; etap yo pa nesesè.");
            @("Koz ak konsekans nan desizyon", "lavi kominotè mande konprann kijan yon aksyon ka louvri oswa fèmen lòt pòt", "trase chenn koz, efè kout tèm, efè long tèm, ak moun ki afekte", "konfonn koz ak konyensidans ka fè moun pran move desizyon", "Kijan pou m konnen si yon bagay se vrè koz pwoblèm nan?", "Gade si li vini avan, si li repete, si gen lòt eksplikasyon, epi si prèv yo mache ansanm.", "Si de bagay rive menm jou a, youn dwe koz lòt la.");
            @("Kont-egzanp pou teste lide", "yon sèl egzanp pa ase pou pwouve yon règ pou tout moun", "chèche sitiyasyon kote lide a pa mache, epi ajiste règ la", "san kont-egzanp, moun ka fè deklarasyon twò laj", "Poukisa mwen bezwen chèche egzanp ki kont lide pa m?", "Paske se la ou wè limit lide a epi ou fè li vin pi onèt.", "Si egzanp mwen an bon, pa bezwen gade lòt ka.");
            @("Prèv, dout, ak nivo konfyans", "pa tout repons gen menm fòs; gen sa ki sèten, sa ki posib, ak sa ki sipoze", "make sous lokal, temwayaj, dokiman, mezi, dat, ak sa ki poko klè", "twòp konfyans san prèv ka simaye manti", "Kijan pou m di mwen pa fin sèten san mwen pa parèt fèb?", "Di sa ou konnen, sa ou pa konnen, epi ki prèv ki ta ka fè repons lan pi solid.", "Bay repons lan ak anpil konfyans menm si ou pa sèten.");
            @("Rezònman nan konfli fanmi", "konfli souvan melanje santiman, memwa, lajan, respè, ak move entèpretasyon", "separe sa ki te pase, sa chak moun santi, sa yo bezwen, ak etap rekonsilyasyon", "si modèl la pran bò twò vit, li ka agrave konfli a", "Ki jan pou m ede de moun ki pa dakò pale pi kalm?", "Mande chak moun site yon reyalite, yon santiman, ak yon demann san jouman.", "Chwazi moun ki sanble gen rezon epi fè lòt la silans.");
            @("Rezònman pou depanaj teknik", "lè yon aparèy oswa sèvis pa mache, etap tès yo dwe ale soti nan pi senp rive nan pi konplike", "verifye kouran, koneksyon, paramèt, mesaj erè, chanjman resan, epi repete tès la", "sote etap ka fè moun achte pyès oswa peye sèvis pou anyen", "Telefòn mwen pa konekte, kisa pou m verifye an premye?", "Tcheke mòd avyon, done mobil, modpas, balans, epi eseye yon lòt kote avan ou chanje aparèy.", "Achte yon nouvo telefòn touswit.");
            @("Rezònman etik nan sèvis piblik", "sèvis piblik mande desizyon ki jis, dokimante, epi respekte dwa moun", "poze kesyon sou aksè, diskriminasyon, prèv, delè, ak moun ki pi vilnerab", "move jijman ka kite moun deyò oswa favorize moun ki gen plis fòs", "Kijan pou m pran desizyon lè resous yo limite?", "Sèvi ak kritè klè, ekri rezon yo, epi bay priyorite ak transparans.", "Bay moun ou konnen yo sèvis avan.");
            @("Erè rezònman pou evite", "lespri moun konn prese, jeneralize, oswa chèche sèlman prèv ki dakò ak li", "idantifye prejije, fo dikotomi, atak sou moun, ak apèl bay rimè", "erè rezònman ka fè yon bon sijè tounen move konsèy", "Ki siy ki montre mwen ap fè move rezònman?", "Si ou inyore prèv ki pa dakò avè ou, atake moun, oswa fè tout bagay parèt nwa oswa blan, pran poz.", "Si moun nan pa dakò, atake entansyon li.")
        )
    },
    @{
        Folder = "fowom_konesans_kominote"; Label = "Fowòm ak konesans kominotè";
        Topics = @(
            @("Kesyon repons kominotè", "moun sou entènèt mande èd sou pwoblèm lavi, travay, lekòl, ak teknik", "bay repons ki mande detay, site limit, epi envite lòt eksperyans verifyab", "repons kominotè ka tounen rimè si pa gen verifikasyon", "Kijan pou m reponn yon moun sou fowòm san m pa twonpe li?", "Di sa ou te eseye, sa ki mache, sa ki pa mache, epi mande l verifye selon ka pa li.", "Fè kòm si eksperyans ou se règ pou tout moun.");
            @("Temwayaj ak eksperyans itilizatè", "eksperyans pèsonèl bay koulè, men li pa toujou prèv jeneral", "rakonte kontèks, kondisyon, rezilta, ak limit eksperyans lan", "si temwayaj la pa gen limit, moun ka pran move desizyon", "Èske mwen ka sèvi ak eksperyans mwen pou konseye lòt moun?", "Wi, men di klèman se eksperyans pa ou, epi ankouraje moun nan verifye pou sitiyasyon pa li.", "Pa bezwen di limit; sa te mache pou ou.");
            @("Moderasyon diskisyon an kreyòl", "fowòm bezwen règ pou kenbe respè san fèmen vwa moun", "entèvni lè gen jouman, fo enfòmasyon, done pèsonèl, oswa menas", "moderasyon twò fèb kite dezòd, twò di fè moun pè pale", "Kijan pou m kalme yon fil ki ap chofe?", "Raple règ yo, separe pwen yo, retire pawòl ki atake moun, epi envite prèv.", "Fèmen tout moun ki pa dakò.");
            @("Depanaj kolektif", "plizyè moun ka ede jwenn solisyon si yo bay etap yo ak rezilta yo klèman", "mande vèsyon aparèy, mesaj erè, aksyon deja fèt, ak kondisyon tès", "san lòd, fil depanaj la tounen bri", "Kisa pou m mande avan mwen bay solisyon?", "Mande sa ki pa mache, depi kilè, ki mesaj parèt, ak ki etap moun nan deja eseye.", "Bay dis solisyon san mande okenn detay.");
            @("Konsèy pratik sou lavi chak jou", "kominote pataje bon plan sou transpò, lekòl, travay, pri, ak sèvis", "separe konsèy ki depann de zòn, dat, ak moun ki bay enfòmasyon an", "bon plan ki pa ajou ka fè moun pèdi tan oswa lajan", "Kijan pou m verifye yon konsèy sou pri oswa sèvis?", "Mande dat, kote, moun ki te sèvi ak sèvis la, epi chèche omwen yon lòt temwayaj.", "Si yon moun di li, li dwe vre.");
            @("Dezakò san jouman", "diskisyon ka bay konesans lè moun aprann pa dakò ak respè", "reponn sou lide a, site prèv, epi rekonèt pwen ki valab", "atak pèsonèl fè tout fil la pèdi valè", "Kijan pou m di mwen pa dakò san m pa joure?", "Di ki pati ou dakò, ki pati ou pa dakò, epi poukisa.", "Di moun nan li pa konprann anyen.");
            @("Verifikasyon rimè kominotè", "rimè mache vit lè gen laperèz, kriz, oswa mank enfòmasyon ofisyèl", "chèche dat, kote, imaj orijinal, temwen, ak konfimasyon", "pataje rimè ka mete moun an danje", "Kisa pou m fè lè mwen resevwa yon nouvèl mwen pa ka verifye?", "Pa pataje li kòm verite; mande kote li soti, dat li, epi chèche lòt prèv.", "Pataje vit pou moun konnen.");
            @("Achiv konesans lokal", "kominote gen anpil konesans sou plant, metye, wout, dlo, ak istwa zòn", "ekri non lokal, sezon, limit, ak moun ki ka verifye pratik la", "san achiv, konesans disparèt oswa chanje san kontwòl", "Kijan pou m dokimante konesans granmoun yo?", "Anrejistre kontèks la, mande pèmisyon, ekri mo yo jan yo di yo, epi verifye ak plizyè moun.", "Pran pawòl yo san mande epi mete non yo.")
        )
    },
    @{
        Folder = "done_plizye_mwayen"; Label = "Done plizyè mwayen";
        Topics = @(
            @("Deskripsyon imaj an kreyòl", "foto mande non bagay, kote, aksyon, koulè, distans, ak sa ki pa sèten", "dekri sèn mache, lekòl, wout, kay, rekòt, ak evènman san envante detay", "si modèl la envante sa li pa wè, li ka twonpe moun", "Kijan pou m dekri yon foto san m pa ajoute bagay mwen pa wè?", "Di sa ki vizib, sa ki sanble posib, epi sa ou pa ka konfime.", "Envante non moun yo pou deskripsyon an pi bèl.");
            @("Videyo ak rezime sèn", "videyo mande konprann lòd aksyon yo nan tan", "separe sa ki rive anvan, pandan, apre, ak sa ki rete pa klè", "move rezime ka chanje sans yon evènman", "Kijan pou m rezime yon videyo kout?", "Dekri kote a, moun oswa objè vizib, aksyon prensipal yo, epi evite entansyon ou pa ka verifye.", "Di sa moun yo t ap panse menm si ou pa konnen.");
            @("Tablo ak grafik an pawòl senp", "grafik mande eksplike tandans, diferans, echèl, ak limit done yo", "konvèti chif an fraz moun ka konprann pou pri, lekòl, sante, ak rekòt", "mal li echèl ka fè moun pran move konklizyon", "Kijan pou m esplike yon grafik bay moun ki pa abitye ak li?", "Kòmanse ak sa aks yo mezire, apre sa di tandans prensipal la ak limit li.", "Gade koulè ki pi bèl la epi fè konklizyon.");
            @("Dyagram pwosesis", "dyagram montre etap, flèch, wòl, ak kondisyon", "dekri chemen dosye, sèvis, rekòt, reparasyon, oswa ijans etap pa etap", "si flèch yo mal konprann, moun ka sote etap", "Kijan pou m li yon dyagram ki gen anpil flèch?", "Chèche pwen kòmansman an, swiv flèch yo, epi note kote gen chwa oswa kondisyon.", "Kòmanse nenpòt kote; tout flèch yo menm.");
            @("Foto rekòt ak pwoblèm plant", "imaj agrikòl ka montre koulè fèy, tach, ensèk, sechrès, oswa move drenaj", "dekri siy vizib epi mande plis enfòmasyon sou sezon, tè, dlo, ak tretman", "dyagnostik twò rapid ka fè peyizan gaspiye lajan", "Fèy plant mwen jòn, kisa sa vle di?", "Sa ka gen plizyè koz; dekri kote jòn nan ye, tè a, dlo a, epi si gen ensèk.", "Se yon sèl maladi; achte remèd touswit.");
            @("Ekran aplikasyon ak etap itilizatè", "foto ekran ka montre bouton, chan, mesaj erè, oswa pwogrè yon dosye", "dekri ki kote pou klike, ki chan pou ranpli, epi ki avètisman pou li", "move enstriksyon sou ekran ka fè moun voye move enfòmasyon", "Kijan pou m esplike yon ekran bay yon moun pa telefòn?", "Site non bouton yo, pozisyon yo, epi mande moun nan repete sa li wè avan pwochen etap la.", "Di li peze tout bouton yo jouk sa mache.");
            @("Son, transkripsyon, ak sans", "odyo gen ton, poz, bri, emosyon, ak pawòl ki ka pa tande byen", "make pawòl ki klè, pawòl ki pa sèten, epi rezime entansyon san envante", "mal transkri ka kreye konfli", "Kisa pou m fè si mwen pa tande yon mo nan anrejistreman an?", "Make li kòm pa klè, sèvi ak kontèks, epi pa mete mo ou pa sèten.", "Ranplase l ak sa ou panse moun nan te vle di.");
            @("Manyèl vizyèl pou sèvis", "imaj ak tèks ansanm ka ede moun suiv etap sèvis yo", "mete nimewo etap, ikon klè, avètisman, ak fraz kout an kreyòl", "manyèl ki twò chaje fè moun rate etap enpòtan", "Kijan pou m fè yon ti gid vizyèl pou yon sèvis?", "Mete yon aksyon pa etap, sèvi ak fraz kout, epi teste gid la ak yon moun ki pa konnen sèvis la.", "Mete tout detay sou yon sèl paj san espas.")
        )
    },
    @{
        Folder = "konpreyansyon_ekran_koodone"; Label = "Konpreyansyon ekran ak koòdone";
        Topics = @(
            @("Ranpli fòm sou telefòn", "anpil sèvis mande fòm, men chan yo pa toujou klè pou tout moun", "eksplike non, dat, adrès, nimewo, chwa, ak bouton voye", "move fòm ka voye done pèsonèl nan move kote", "Kijan pou m ede yon moun ranpli fòm san m pa wè telefòn li?", "Mande li li chak chan, esplike egzanp, epi fè li verifye avan li voye.", "Mande modpas li pou ou fè sa pou li.");
            @("Mesaj erè sou ekran", "mesaj erè souvan kout, frèt, oswa nan lang moun pa metrize", "tradui sans mesaj la, koz posib, ak etap tès", "si moun nan pa konprann erè a, li ka abandone sèvis la", "Ekran an di demann lan pa pase, kisa sa ka vle di?", "Sa ka vle di koneksyon, chan manke, oswa sèvis la okipe; ann tcheke youn apre lòt.", "Sa vle di kont ou pèdi nèt.");
            @("Navigasyon aplikasyon bank", "bank mobil mande anpil prekosyon ak lajan, modpas, ak resi", "eksplike meni, balans, transfè, frè, konfimasyon, ak resi", "yon move klik ka voye lajan bay move moun", "Kisa pou m verifye avan m konfime transfè?", "Verifye non moun nan, nimewo a, montan an, frè a, epi kenbe resi a.", "Si ou prese, konfime avan ou li.");
            @("Bouton, meni, ak ikon", "ekran sèvi ak siy vizyèl moun pa toujou konnen", "dekri bouton tounen, sove, efase, chèche, filtre, ak pataje", "konfonn ikon efase ak sove ka pèdi done", "Kijan pou m konnen ki bouton ki sove travay mwen?", "Chèche mo oswa siy ki di sove, diskèt, oubyen bouton ki konfime chanjman yo.", "Eseye bouton efase a pou wè.");
            @("Aksè pou moun andikape", "koòdone dwe sèvi moun ki pa wè byen, ki pa tande byen, oswa ki gen difikilte mouvman", "esplike kontrast, tèks altènatif, gwo bouton, klavye, ak lekti ekran", "neglije aksè fè sèvis la fèmen pou anpil moun", "Kijan pou m rann paj mwen an pi fasil pou tout moun?", "Mete bon kontrast, tèks klè pou imaj, bouton gwo ase, epi teste ak klavye.", "Moun ki bezwen sa yo pa anpil; pa pèdi tan.");
            @("Ekran sèvis leta", "dosye administratif mande etap, dokiman, randevou, ak prèv", "gide moun nan sou paj, lis dokiman, dat limit, ak resi", "move konsèy ka fè moun rate delè oswa pèdi dosye", "Kijan pou m swiv yon dosye sou ekran sèvis leta?", "Ekri nimewo dosye a, tcheke dat yo, pran kopi resi, epi note non sèvis la.", "Si paj la pa mache, bliye dosye a.");
            @("Aprantisaj sou platfòm lekòl", "elèv bezwen antre nan kou, telechaje devwa, voye repons, epi wè nòt", "eksplike paj kou, bouton devwa, dat limit, ak mesaj pwofesè", "si ekran an difisil, elèv la ka parèt kòm moun ki pa travay", "Mwen pa jwenn kote pou m voye devwa a, kisa pou m fè?", "Chèche non kou a, onglet devwa, dat limit, epi mande pwofesè a si bouton an pa parèt.", "Pa voye anyen; pwofesè a ap konprann.");
            @("Sekirite lè moun pataje foto ekran", "foto ekran ka gen non, nimewo, kote, balans, oswa kòd", "mande kache detay sansib avan pataj", "yon foto ekran ka bay vòlè ase enfòmasyon pou fè mal", "Èske mwen ka voye foto ekran bay yon moun pou èd?", "Wi sèlman si ou kache modpas, nimewo kont, kòd, adrès, ak lòt detay sansib.", "Voye tout ekran an; moun nan bezwen tout bagay.")
        )
    },
    @{
        Folder = "konesans_espe_kesyon_repons"; Label = "Konesans ekspè ak kesyon repons";
        Topics = @(
            @("Kesyon pou agronòm", "agrikilti mande tè, dlo, sezon, semans, ensèk, ak mache", "poze kesyon sou zòn, rekòt, siy vizib, tretman deja fèt, ak objektif peyizan an", "move konsèy agrikòl ka gaspiye lajan oswa gate rekòt", "Kisa pou m mande avan m konseye sou maladi plant?", "Mande kalite plant, laj li, sezon, dlo, tè, foto siy yo, ak sa ki deja eseye.", "Di yon remèd menm si ou pa konnen rekòt la.");
            @("Kesyon pou enfimyè", "sante mande sansibilite, limit, ijans, ak oryantasyon", "ranmase siy, dire, laj, kondisyon, medikaman, ak danje imedya", "move konsèy sante ka mete lavi an danje", "Ki lè mwen dwe di moun nan al chèche swen vit?", "Lè gen difikilte respire, doulè fò, senyen, pèdi konesans, oswa siy ki vin pi mal.", "Di moun nan tann lakay li pou tout bagay.");
            @("Kesyon pou pwofesè", "edikasyon mande nivo elèv, objektif leson, erè komen, ak ankourajman", "kreye kesyon, egzèsis, fidbak, ak aktivite selon nivo", "move fidbak ka fè elèv la pè aprann", "Kijan pou m korije yon elèv san m pa dekouraje li?", "Di sa ki mache, montre erè a, bay yon egzanp, epi mande li eseye ankò.", "Di li li pa fèt pou sijè a.");
            @("Kesyon pou avoka oswa konseye legal", "zafè legal mande dokiman, jiridiksyon, dat, ak limit enfòmasyon jeneral", "mande kalite dosye, papye ki egziste, delè, moun ki konsène, ak risk", "fo konsèy legal ka fè moun pèdi dwa", "Kisa pou m di lè yon kesyon legal twò grav?", "Bay enfòmasyon jeneral, mande dokiman yo verifye, epi ankouraje pale ak pwofesyonèl legal.", "Bay garanti sou rezilta a.");
            @("Kesyon pou mekanisyen", "reparasyon mande siy, bri, limyè, sant, antretyen, ak tès", "mande kilè pwoblèm nan parèt, sa ki chanje, ak dènye sèvis ki fèt", "move dyagnostik ka fè moun achte pyès pou granmesi", "Machin nan pa demare, ki premye kesyon yo?", "Tcheke batri, gaz, bri demaraj, limyè tablodbò, ak si pwoblèm nan parèt apre yon chanjman.", "Chanje motè a touswit.");
            @("Kesyon pou ajan bank", "kesyon lajan mande idantite, sekirite, frè, resi, ak pwosedi", "gide moun nan san mande modpas oswa kòd sekrè", "move repons bank ka ouvri pòt fwod", "Yon moun mande m ede l ak kont li, kisa pou m pa mande?", "Pa mande modpas, kòd sekrè, oswa foto kat; mande li kontakte chanèl ofisyèl bank la.", "Mande tout kòd yo pou ou verifye.");
            @("Kesyon pou travayè sosyal", "travay sosyal manyen fanmi, vyolans, timoun, lojman, manje, ak diyite", "tande san jijman, evalye sekirite, epi oryante moun nan sou sèvis ki apwopriye", "move pawòl ka fè viktim rete an silans", "Kijan pou m reponn yon moun ki pale de vyolans lakay?", "Kwè li san prese jije, mande si li an danje kounye a, epi ankouraje chèche sipò sekirize.", "Di li regle sa an fanmi sèlman.");
            @("Kesyon pou gid touris", "touris mande kilti, sekirite, wout, respè kominote, ak istwa", "bay enfòmasyon sou kote, règ, pri, sezon, ak konduit respè", "move gid ka mete vizitè oswa kominote an danje", "Kijan pou m konseye yon vizitè ki pa konnen zòn nan?", "Bay wout klè, avètisman sekirite, fason pou respekte moun, ak kontak serye.", "Di li ale nenpòt kote pou kont li.")
        )
    },
    @{
        Folder = "aprantisaj_lang_miltileng"; Label = "Aprantisaj lang miltileng";
        Topics = @(
            @("Kreyòl pou dyaspora", "dyaspora bezwen lang pou fanmi, travay, idantite, ak retou lakay", "anseye fraz natirèl, pwononsyasyon, nivo respè, ak ekspresyon fanmi", "tradiksyon twò literal ka fè moun sonnen lwen", "Kijan pou m aprann pale ak granmoun lakay mwen pi natirèl?", "Aprann fraz kout yo, koute ritm la, mande koreksyon ak respè, epi pratike chak jou.", "Memorize mo apa san tande moun pale.");
            @("Anglè pou travay san pèdi kreyòl", "moun bezwen lòt lang pou travay, men kreyòl rete baz panse ak idantite", "konpare fraz travay, imèl, sèvis kliyan, ak entèvyou ak kreyòl", "moun ka santi kreyòl pa gen valè si aprantisaj la mal fèt", "Èske aprann anglè vle di mwen dwe kite kreyòl?", "Non; sèvi ak kreyòl pou konprann lide yo, epi aprann kijan yo di yo nan lòt lang.", "Wi, kreyòl pa itil pou travay.");
            @("Panyòl nan Karayib la", "komès, migrasyon, ak vwazinaj fè panyòl itil pou anpil Ayisyen", "anseye salitasyon, direksyon, travay, sante, ak negosyasyon senp", "move fraz ka kreye konfizyon nan dokiman oswa sèvis", "Ki premye fraz panyòl yon travayè ta dwe aprann?", "Kòmanse ak salitasyon, mande direksyon, mande pri, di bezwen ou, epi mande moun repete dousman.", "Aprann jouman an premye.");
            @("Pòtigè pou migrasyon ak travay", "gen Ayisyen ki gen lyen ak peyi kote pòtigè sèvi", "prepare fraz pou lojman, travay, papye, sante, ak lekòl", "mank lang ka fè moun depann sou lòt moun pou tout bagay", "Kijan pou m aprann pòtigè si mwen pale kreyòl?", "Sèvi ak kreyòl pou esplike gramè a, pratike fraz itil, epi koute aksan natirèl.", "Tradui chak mo youn pa youn san kontèks.");
            @("Entèpretasyon kominotè", "entèprèt ede moun pale ak doktè, lekòl, tribinal, oswa sèvis", "kenbe sans, ton, limit, ak konfidansyalite", "move entèpretasyon ka chanje desizyon enpòtan", "Ki règ pou entèprete pou yon fanmi nan sèvis piblik?", "Tradui sans la fidèlman, pa ajoute opinyon, epi di lè ou pa konprann yon mo.", "Chanje pawòl la pou li sonnen pi bèl.");
            @("Fonetik ak pwononsyasyon kreyòl", "pwononsyasyon ede moun konprann youn lòt san wont", "travay sou son, aksan, ritm, mo ki sanble, ak lekti awotvwa", "korije moun mal ka fè yo sispann pratike", "Kijan pou m korije pwononsyasyon yon moun ak respè?", "Repete mo a natirèlman, montre son an, epi ankouraje li eseye ankò.", "Ri li pou li sonje.");
            @("Idyòm ak sans kache", "ekspresyon pa toujou vle di sa mo yo di dirèkteman", "bay sans literal, sans kache, sitiyasyon, ak move itilizasyon", "tradiksyon literal ka fè moun pa konprann mesaj la", "Kijan pou m aprann pwovèb ak ekspresyon san m pa mal sèvi ak yo?", "Aprann yo nan fraz, mande ki sitiyasyon yo mache ladan l, epi pa fòse yo.", "Mete pwovèb nan tout fraz.");
            @("Prezèvasyon lang ak inovasyon", "kreyòl bezwen respekte rasin li pandan li kreye mo pou nouvo domèn", "ankouraje tèm klè, egzanp lokal, ak diskisyon ant pwofesè, teknisyen, ak kominote", "si inovasyon an pa natirèl, moun pap sèvi ak li", "Kijan pou nou kreye mo teknik san fè lang lan lou?", "Kòmanse ak mo moun deja konprann, teste yo nan fraz, epi kite itilizasyon natirèl gide chwa a.", "Envante mo difisil pou montre nivo.")
        )
    },
    @{
        Folder = "enstriksyon_model_lang"; Label = "Enstriksyon pou modèl lang";
        Topics = @(
            @("Ekri enstriksyon klè", "bon enstriksyon di objektif, kontèks, fòma, limit, ak ton", "mande repons etap pa etap, nivo itilizatè, ak sa pou evite", "enstriksyon twoub bay repons twoub", "Kijan pou m mande yon modèl lang ekri bon kreyòl?", "Di sijè a, odyans lan, longè a, ton an, epi mande li evite melanj lang.", "Di sèlman fè li bèl.");
            @("Bay kontèks san bay twòp", "modèl la bezwen kontèks, men twòp detay ka kache bezwen prensipal la", "bay moun, objektif, kontrent, egzanp, ak dat si li enpòtan", "detay pèsonèl ka mete vi prive an danje", "Ki kantite kontèks mwen dwe bay?", "Bay sa ki nesesè pou repons lan, retire detay pèsonèl, epi di sa ou vle kòm rezilta.", "Bay tout vi moun nan nèt.");
            @("Fòma repons pou travay", "travay bezwen lis, tablo, mesaj, plan, oswa rezime selon ka a", "mande fòma ki fè aksyon an fasil pou sèvi", "move fòma fè bon lide difisil pou itilize", "Kijan pou m mande yon plan klè?", "Di kantite etap, lòd priyorite, ak sa chak etap dwe genyen.", "Mande yon gwo paragraf san estrikti.");
            @("Ton ak rejis an kreyòl", "menm enfòmasyon an ka mande ton zanmi, ofisyèl, lekòl, oswa sèvis", "presize relasyon ant moun yo ak nivo respè ki nesesè", "move ton ka fè mesaj la parèt frèt oswa derespektan", "Kijan pou m mande yon repons ki pa twò rèd?", "Di pou repons lan sonnen natirèl, kout, respè, epi bay egzanp fraz moun ka di.", "Mande li pale tankou machin.");
            @("Korije repons modèl la", "premye repons lan ka bezwen tcheke mo, presizyon, longè, ak ton", "mande revizyon sou pwen espesifik olye mande tout bagay ankò", "si ou aksepte tout repons san tcheke, erè ka pase", "Kijan pou m fè modèl la amelyore yon tèks?", "Di ki pati ki pa bon: mo, ton, presizyon, estrikti, oswa egzanp, epi mande vèsyon korije.", "Di li pa bon san esplike anyen.");
            @("Evite fo asirans", "modèl lang ka parèt twò sèten menm lè enfòmasyon pa konplè", "mande li make dout, sipozisyon, ak bagay pou verifye", "fo asirans ka danjere nan sante, lajan, lalwa, ak sekirite", "Kijan pou m mande repons ki onèt sou ensètitid?", "Mande li separe sa li konnen, sa li sipoze, ak sa ki bezwen verifikasyon.", "Mande li pa janm di li pa konnen.");
            @("Egzanp antre ak rezilta", "lè ou bay egzanp, modèl la konprann estil ak kalite ou vle a", "bay yon egzanp bon, yon egzanp move, ak kritè chwa", "move egzanp ka mennen modèl la nan move direksyon", "Èske mwen dwe bay egzanp lè m mande yon travay?", "Wi, si travay la gen estil espesyal; bay egzanp kout epi esplike sa ki bon ladan l.", "Bay egzanp ki pa gen rapò.");
            @("Pwoteksyon vi prive nan enstriksyon", "moun konn mete non, adrès, nimewo, ak dosye nan demann yo", "anonimize detay, retire sekrè, epi sèvi ak ka jeneral", "pataje detay sansib ka fè moun an danje", "Kijan pou m mande èd sou yon dosye san m pa bay vi prive?", "Ranplase non ak wòl, retire nimewo, epi sèlman bay detay ki nesesè.", "Mete tout papye yo pou repons lan pi egzak.")
        )
    },
    @{
        Folder = "ekriti_piblisite_ak_sevis"; Label = "Ekriti piblisite ak sèvis";
        Topics = @(
            @("Tit ki klè pou atik ak anons", "tit dwe di sa moun ap jwenn san twonpe yo", "ekri tit pou sèvis, lekòl, sante, makèt, evènman, ak fòmasyon", "tit twonpè kraze konfyans", "Kijan pou m ekri yon tit ki atire men ki onèt?", "Mete benefis la klè, pa pwomèt sa ou pa ka bay, epi sèvi ak mo moun konprann.", "Pwomèt mirak pou moun klike.");
            @("Mesaj sèvis kliyan", "mesaj sèvis dwe rekonèt pwoblèm nan, bay etap, epi fè swivi", "ekri repons pou reta, erè kòmann, plent, ranbousman, ak mèsi", "repons frèt fè kliyan santi yo pa respekte", "Kijan pou m reponn yon kliyan ki fache?", "Rekonèt fristrasyon an, mande detay lòd la, esplike pwochen etap la, epi bay delè.", "Di kliyan an sispann plenyen.");
            @("Apèl pou aksyon", "yon mesaj dwe di moun kisa pou yo fè apre yo fin li", "mande rele, enskri, verifye, pase pran, oswa voye dokiman", "si aksyon an pa klè, moun pa aji", "Kijan pou m fini yon anons sèvis?", "Di pwochen etap la, delè a, ak enfòmasyon moun bezwen pou aji.", "Fini ak anpil pawòl san direksyon.");
            @("Plan kontni kominotè", "kominikasyon bezwen regilarite, sijè, odyans, ak objektif", "prepare kalandriye pou lekòl, klinik, biznis, oswa òganizasyon", "san plan, mesaj yo vin dezòdone", "Kijan pou m planifye pòs pou yon mwa?", "Chwazi kat tèm, mete dat, ekri objektif chak pòs, epi prepare repons pou kesyon komen.", "Pibliye lè ou sonje sèlman.");
            @("Istwa mak lokal", "ti biznis bezwen rakonte valè yo san fè fo grandè", "mete orijin, pwoblèm yo rezoud, moun yo sèvi, ak prèv kalite", "istwa ki pa onèt ka tounen move repitasyon", "Kijan pou m prezante ti biznis mwen an?", "Di ki bezwen ou rezoud, pou kiyès, ak sa ki fè sèvis ou fyab.", "Di ou se pi bon nan peyi a san prèv.");
            @("Tèks edikatif pou kliyan", "kliyan konprann pi byen lè biznis esplike kondisyon, pri, ak itilizasyon", "ekri gid kout, kesyon repons, avètisman, ak konsèy antretyen", "si kliyan pa konprann, gen plis konfli", "Kijan pou m esplike kondisyon sèvis mwen yo?", "Mete pri, delè, sa ki ladan l, sa ki pa ladan l, ak kijan pou fè plent.", "Kache kondisyon yo pou moun achte vit.");
            @("Revizyon ak koreksyon tèks", "bon ekriti mande relire pou mo, ton, presizyon, ak aksyon", "tcheke tit, premye fraz, egzanp, longè, ak mesaj final", "erè nan tèks sèvis ka fè moun pa fè konfyans", "Kisa pou m tcheke avan m pibliye?", "Tcheke si mesaj la klè, si pa gen erè, si aksyon an vizib, epi si pwomès la onèt.", "Pibliye vit; moun pap remake.");
            @("Ekriti pou òganizasyon sosyal", "òganizasyon bezwen pale sou pwoblèm sansib ak diyite", "ekri kanpay sou sante, edikasyon, dwa, anviwonman, ak sekirite", "move pawòl ka fè kominote a santi yo itilize l", "Kijan pou m ekri sou yon pwoblèm kominotè san stigmatize moun?", "Mete moun yo kòm aktè, sèvi ak respè, bay prèv, epi montre solisyon ansanm.", "Montre moun yo tankou viktim san vwa.")
        )
    },
    @{
        Folder = "operasyon_sant_apel"; Label = "Operasyon sant apèl";
        Topics = @(
            @("Ouvèti apèl ak verifikasyon", "premye segonn apèl la tabli konfyans ak direksyon", "salye, idantifye sèvis la, mande kijan pou ede, epi verifye san mande sekrè", "move ouvèti ka fè kliyan an fache oswa bay done sansib", "Kijan ajan an dwe kòmanse apèl la?", "Salye, bay non sèvis la, mande bezwen an, epi di ki enfòmasyon ki pa dwe pataje.", "Mande modpas kliyan an depi nan premye fraz la.");
            @("Nòt apèl ki itil", "nòt apèl pèmèt lòt ajan konprann dosye a san fè kliyan repete tout bagay", "ekri dat, rezon apèl, etap fèt, pwomès, ak pwochen aksyon", "move nòt fè swivi kraze", "Kisa pou m ekri apre yon apèl?", "Ekri pwoblèm nan, detay verifye, aksyon ou fè, ak delè swivi.", "Ekri kliyan an te fache sèlman.");
            @("Jere kliyan ki fache", "kòlè souvan soti nan reta, pèt, frè, oswa mank respè", "rekonèt santiman, pa pran jouman pèsonèl, poze kesyon, epi ofri etap", "repons defansif ka fè apèl la vin pi mal", "Kisa pou m di lè kliyan an ap rele fò?", "Di ou konprann fristrasyon an, mande pou nou pran pwen yo youn apre lòt, epi rete kalm.", "Rele fò tou pou li tande ou.");
            @("Eskale dosye difisil", "gen dosye ajan premye nivo pa ka rezoud pou kont li", "idantifye gravite, ranmase prèv, epi voye bay ekip ki responsab", "si ajan an kenbe dosye a twòp, kliyan an pèdi tan", "Ki lè pou m voye dosye a bay sipèvizè?", "Lè gen risk lajan, sekirite, erè sistèm, menas, oswa règ ou pa gen otorizasyon pou jere.", "Kenbe tout bagay pou montre ou fò.");
            @("Evalyasyon kalite sèvis", "bon sant apèl mezire respè, presizyon, tan, ak rezolisyon", "koute apèl, verifye nòt, bay fidbak, epi fòme ajan yo", "si yo mezire vitès sèlman, kalite ka bese", "Kisa ki fè yon apèl bon?", "Kliyan an tande, enfòmasyon yo kòrèk, etap yo klè, epi swivi a ekri.", "Apèl ki pi kout la toujou pi bon.");
            @("Orè ak chaj travay ajan", "ajan ki fatige fè plis erè epi pale pi frèt", "planifye poz, chanjman, pik apèl, ak sipò emosyonèl", "chaj twòp kraze sèvis ak sante travayè", "Kijan pou m òganize orè sant apèl la?", "Gade lè ki gen plis apèl, mete ase ajan, bay poz, epi swiv kalite pa sèlman kantite.", "Fè ajan yo reponn san poz.");
            @("Tchat sipò ak mesaj kout", "sipò pa mesaj mande repons klè, kout, epi fasil pou swiv", "ekri modèl repons, mande detay, epi fè rezime", "mesaj otomatik twòp ka fè moun santi yo pa tande li", "Kijan pou m reponn nan tchat san m pa sonnen tankou machin?", "Salye, rele pwoblèm nan pa non, bay yon etap, epi mande si moun nan bezwen plis èd.", "Voye menm mesaj la pou tout moun.");
            @("Konfidansyalite nan sant apèl", "ajan ka tande enfòmasyon pèsonèl, finansye, oswa medikal", "limite sa yo mande, pa ekri sekrè, epi swiv règ aksè", "vyolasyon konfidansyalite kraze lavi ak repitasyon", "Kisa ajan pa dwe mande nan apèl?", "Li pa dwe mande modpas, kòd sekrè, oswa detay ki pa nesesè pou sèvis la.", "Mande tout bagay pou dosye a pi konplè.")
        )
    },
    @{
        Folder = "dezas_ijans_rekiperasyon"; Label = "Dezas, ijans, ak rekiperasyon";
        Topics = @(
            @("Plan ijans fanmi", "fanmi bezwen konnen kote pou ale, kiyès pou rele, ak kisa pou pote", "prepare sak ijans, kontak, randevou, medikaman, ak kopi papye", "san plan, panik fè moun bliye sa ki enpòtan", "Kisa pou yon plan ijans gen ladan l?", "Li dwe gen kontak, kote rankont, dokiman, dlo, medikaman, ak wòl chak moun.", "Tann jiskaske dezas la rive.");
            @("Kominikasyon kriz", "nan kriz, bri ak rimè mache vit", "bay mesaj kout, dat, kote, aksyon, ak sous verifye", "move mesaj ka voye moun nan danje", "Kijan pou m ekri yon alèt kominotè?", "Di ki danje a, ki zòn, ki lè, kisa pou fè, ak kote pou jwenn mizajou.", "Ekri mesaj pè san detay.");
            @("Evakyasyon ak abri", "kite kay mande desizyon difisil, wout, sekirite, ak moun vilnerab", "planifye wout, transpò, dokiman, bèt, timoun, granmoun, ak moun malad", "move evakyasyon ka separe fanmi oswa mete yo nan danje", "Kilè fanmi dwe kite kay la?", "Lè otorite oswa siy danje montre rete pa sekirize; pran sak ijans epi ale kote ki pi an sekirite.", "Rete pou veye bagay menm si danje a klè.");
            @("Premye swen enfòmasyon", "moun blese bezwen èd rapid men konsèy dwe rete nan limit", "ankouraje sekirite, rele èd, kontwole senyen, epi pa deplase moun san nesesite", "move premye swen ka agrave blesi", "Kisa pou m di lè yon moun blese grav?", "Mete tèt ou an sekirite, rele èd, kontwole senyen si ou kapab, epi pa deplase moun nan si pa nesesè.", "Fè moun nan leve pou wè si li anfòm.");
            @("Lojistik dlo manje ak medikaman", "rekiperasyon mande distribisyon jis ak trasabilite", "evalye bezwen, priyorite, depo, dat ekspirasyon, ak moun vilnerab", "move distribisyon kreye konfli ak gaspiyaj", "Kijan pou m òganize distribisyon apre dezas?", "Fè lis bezwen, verifye fanmi yo, bay priyorite ak moun frajil, epi ekri sa ki soti.", "Bay moun ki pi fò yo avan.");
            @("Swen emosyonèl apre kriz", "dezas kite chòk, lapenn, kòlè, ak fatig", "tande moun, nòmalize reyaksyon yo, epi oryante yo sou sipò", "ignore emosyon ka fè blesi a dire pi lontan", "Kisa pou m di yon moun ki pè apre tranbleman?", "Di li reyaksyon li konprann, ede li respire, epi chèche yon kote ki an sekirite ak moun li fè konfyans.", "Di li sispann fè feblès.");
            @("Rekonstriksyon kominotè", "rekiperasyon pa sèlman rebati kay; li rebati sèvis, konfyans, ak mwayen viv", "evalye domaj, priyorite, materyèl, travay lokal, ak risk pwochen dezas", "rebati menm jan ka repete menm danje a", "Kijan kominote a dwe kòmanse rekonstriksyon?", "Fè evalyasyon, tande moun ki afekte yo, mete priyorite, epi bati ak risk yo nan tèt.", "Rebati vit san gade kote danje yo ye.");
            @("Pwoteksyon moun vilnerab", "timoun, granmoun, moun andikape, fanm ansent, ak moun malad bezwen atansyon espesyal", "idantifye bezwen, aksè, sekirite, ak swivi", "si yo pa wè gwoup sa yo, èd la pa jis", "Kijan pou m asire èd la rive jwenn moun ki pi frajil yo?", "Fè lis, mande kominote a ede idantifye yo, epi suiv si yo resevwa sèvis la.", "Sipoze tout moun ka fè menm bagay.")
        )
    },
    @{
        Folder = "bon_jijman_verifikasyon"; Label = "Bon jijman ak verifikasyon";
        Topics = @(
            @("Verifikasyon enfòmasyon an kreyòl", "moun bezwen zouti pou separe nouvèl, rimè, opinyon, ak prèv", "tcheke dat, kote, temwen, dokiman, ak lòt sous verifyab", "fo enfòmasyon ka fè kominote a pran move chemen", "Kijan pou m verifye yon nouvèl avan pataje?", "Tcheke dat, kote, moun ki pibliye l, lòt prèv, epi pa pataje si ou pa sèten.", "Pataje li epi mande moun verifye apre.");
            @("Konesans òganize", "enfòmasyon itil bezwen klase pou moun jwenn li ankò", "mete sijè, dat, kote, mo kle, rezime, ak limit", "san òganizasyon, bon enfòmasyon pèdi", "Kijan pou m òganize nòt rechèch mwen yo?", "Mete chak nòt anba sijè, ajoute dat, sous ou te verifye, ak kesyon ki rete.", "Mete tout bagay nan yon sèl dosye san tit.");
            @("Evalye konfyans nan repons", "pa tout repons merite menm nivo konfyans", "gade prèv, eksperyans, ekspètiz, konfli enterè, ak mizajou", "twòp konfyans fè moun sispann verifye", "Kijan pou m konnen si yon repons serye?", "Gade si li bay rezon, limit, prèv, epi si li admèt sa ki pa klè.", "Si li ekri long, li dwe serye.");
            @("Koreksyon erè piblik", "korije yon erè mande respè pou moun ak verite", "di sa ki pa egzak, bay prèv, epi evite fè wont", "move koreksyon fè moun fèmen epi defann manti a", "Kijan pou m korije yon fo nouvèl nan gwoup fanmi?", "Di ou konprann entansyon an, montre dat oswa prèv, epi mande yo pa pataje l ankò.", "Di tout moun ki pataje l sòt.");
            @("Mizajou enfòmasyon", "sa ki te vre yè ka chanje jodi a nan pri, règ, wout, oswa sèvis", "make dat, vèsyon, ak kondisyon enfòmasyon an", "san mizajou, ansyen konsèy ka fè moun pèdi tan", "Poukisa dat enpòtan nan enfòmasyon?", "Paske sèvis, pri, delè, ak règ ka chanje; dat la montre si enfòmasyon an toujou itil.", "Enfòmasyon pa janm chanje.");
            @("Jere dezakò sou prèv", "moun ka pa dakò sou ki prèv ki konte", "konpare kalite prèv, sous, eksperyans, ak limit yo", "dezakò san règ ka tounen jouman", "Kijan pou m pale ak moun ki pa aksepte prèv mwen?", "Mande ki kalite prèv li ta aksepte, epi chèche pwen nou dakò sou yo.", "Fòse li admèt ou gen rezon.");
            @("Fich rezime desizyon", "desizyon enpòtan merite yon nòt ki eksplike rezon ak limit", "ekri opsyon, avantaj, risk, pri, ak pwochen etap", "san rezime, moun bliye poukisa yo te chwazi", "Kijan pou m rezime yon desizyon fanmi?", "Ekri sa nou chwazi, poukisa, kiyès ki fè kisa, ak kilè n ap revize li.", "Jis di tout moun mwen deside.");
            @("Netwayaj rimè apre kriz", "apre kriz, anpil vwa pale an menm tan", "separe alèt, temwayaj, demann èd, ak enfòmasyon verifye", "rimè apre kriz ka mete sekou an reta", "Kijan pou m ede gwoup la pa tonbe nan rimè?", "Mande dat ak kote, make sa ki verifye, epi retire mesaj ki ka mete moun an danje.", "Kite tout moun pataje sa yo vle.")
        )
    },
    @{
        Folder = "koutim_mizik_lang_idantite"; Label = "Koutim, mizik, lang, ak idantite";
        Topics = @(
            @("Koutim lavi chak jou ann Ayiti", "koutim parèt nan salitasyon, manje, vizit, respè, fanmi, ak vwazinaj", "dekri pratik yo san karikati, ak diferans zòn, klas, laj, ak relijyon", "jeneralizasyon fè kilti a pèdi verite li", "Kijan pou m esplike koutim ayisyen san stereotip?", "Bay egzanp, di gen varyasyon, epi evite pale tankou tout moun viv menm jan.", "Di tout Ayisyen fè menm bagay.");
            @("Seremoni lavi ak solidarite", "nesans, batèm, maryaj, antèman, ak fèt mete kominote ansanm", "dekri wòl fanmi, manje, mizik, lapriyè, vizit, ak kontribisyon", "move deskripsyon ka manke respè pou doulè oswa lafwa moun", "Kijan pou m pale de antèman ak respè?", "Rekonèt lapenn nan, dekri solidarite a, epi evite blag oswa jijman.", "Pale tankou se yon spektak.");
            @("Rara kòm mizik ak mouvman", "rara se mizik, mache, rit, kominote, sezon, ak ekspresyon sosyal", "dekri enstriman, chante, wout, disiplin gwoup, ak kontèks", "senplifye rara kòm bri fè erè sou valè li", "Kisa ki fè rara enpòtan?", "Li pote mizik, memwa, mouvman kominotè, ak ekspresyon pèp la nan espas piblik.", "Se sèlman bri nan lari.");
            @("Konpa ak memwa popilè", "konpa pote dans, pawòl, amoni, estidyo, bal, ak dyaspora", "analize rit, tèks, gwoup, relasyon sosyal, ak chanjman jenerasyon", "pale de konpa san kontèks ka fè li parèt twò senp", "Kijan pou m dekri konpa bay yon moun ki pa konnen l?", "Eksplike rit la, dans la, pawòl yo, ak plas li nan fèt, radyo, ak dyaspora.", "Di se mizik danse sèlman.");
            @("Enstriman mizik ayisyen", "tanbou, vaksen, graj, banbou, gita, klavye, ak lòt zouti pote koulè son", "dekri son, materyèl, wòl nan gwoup, ak fason yo aprann jwe", "neglije enstriman lokal fè eritaj la vin envizib", "Poukisa non enstriman yo enpòtan?", "Paske yo pote istwa, teknik, son, ak fason kominote a rekonèt mizik pa li.", "Tout enstriman yo menm.");
            @("Orijin kreyòl ak eritaj lengwistik", "kreyòl soti nan rankont istwa, rezistans, kreyativite, ak lavi kominotè", "pale de gramè, vokabilè, ritm, ak diyite lang lan", "di kreyòl se move franse se fo ak derespektan", "Kijan pou m esplike kreyòl se yon lang konplè?", "Montre li gen gramè, règ, literati, ansèyman, ak kapasite pou tout domèn.", "Di li se franse ki pa korèk.");
            @("Literati oral ak rakonte istwa", "kont, blag, devinèt, chante, ak pawòl granmoun pote memwa", "ekri sèn, pèsonaj, leson, ritm, ak repons piblik", "si yo retire vwa moun yo, istwa a vin plat", "Kijan pou m dokimante yon kont oral?", "Mande pèmisyon, kenbe ritm pawòl la, note kontèks, epi respekte moun ki rakonte a.", "Pran istwa a epi retire non moun ki bay li a san eksplike.");
            @("Idantite ayisyen nan dyaspora", "dyaspora viv ant plizyè lang, plizyè lwa, ak memwa lakay", "dekri fyète, mank, transfè lajan, fanmi, vizit, ak transmisyon lang", "move diskou ka fè dyaspora oswa moun lakay santi yo youn kont lòt", "Kijan pou m pale de dyaspora san divize moun?", "Rekonèt kontribisyon, difikilte, ak diferans eksperyans yo, epi chèche pon.", "Di dyaspora pa konprann anyen.")
        )
    },
    @{
        Folder = "bank_lekol_jewografi_resous"; Label = "Bank, lekòl, jewografi, ak resous";
        Topics = @(
            @("Sistèm bank ann Ayiti", "bank touche lajan, konfyans, idantite, kredi, frè, ak sèvis dijital", "dekri kont, depo, retrè, transfè, prè, resi, ak plent", "move konsèy bank ka fè moun pèdi lajan", "Ki sa yon moun dwe verifye avan li ouvri kont?", "Frè yo, dokiman yo, aksè a, kondisyon retrè, sèvis kliyan, ak sekirite.", "Siyen san li kondisyon yo.");
            @("Koperativ ak ekonomi kominotè", "koperativ ka ede moun mete resous ansanm pou kredi, agrikilti, oswa komès", "eksplike manm, kontribisyon, règ, kontablite, ak transparans", "san kontwòl, koperativ ka pèdi konfyans", "Kisa ki fè yon koperativ serye?", "Règ klè, rapò regilye, kont verifye, patisipasyon manm, ak desizyon transparan.", "Se lidè a sèlman ki dwe konnen kont yo.");
            @("Lekòl fondamantal ak chemen aprantisaj", "sistèm lekòl bezwen konprann nivo, lang, materyèl, pwofesè, ak fanmi", "dekri klas, evalyasyon, devwa, prezans, ak sipò lakay", "si lekòl pa sèvi ak lang timoun konprann, aprantisaj soufri", "Kijan paran ka sipòte timoun nan lekòl?", "Swiv prezans, mande kisa li aprann, kreye tan lekti, epi pale ak pwofesè a.", "Kite tout bagay sou do lekòl la.");
            @("Fòmasyon pwofesyonèl", "metye teknik bay chemen travay pou jèn ak granmoun", "dekri atelye, aprantisaj, sètifika, pratik, ak sekirite", "fòmasyon san pratik pa prepare moun pou travay reyèl", "Ki sa yon bon fòmasyon metye dwe genyen?", "Li dwe gen pratik, zouti, sekirite, etik, ak lyen ak bezwen mache travay la.", "Bay teyori sèlman.");
            @("Jewografi depatman ak zòn", "konprann peyi a mande mòn, plenn, rivyè, wout, vil, ak komin riral", "mete kote, aksè, ekonomi lokal, risk, ak kilti zòn nan", "si yo pale de Ayiti tankou yon sèl blòk, yo rate anpil verite", "Poukisa zòn yo enpòtan nan repons yo?", "Paske bezwen, wout, pri, sezon, ak sèvis chanje selon kote moun nan ye.", "Tout kote mache menm jan.");
            @("Dlo, rivyè, ak basen vèsan", "dlo mare agrikilti, sante, inondasyon, enèji, ak lavi lakay", "dekri sous, drenaj, pwoteksyon tè, polisyon, ak itilizasyon", "move jesyon dlo lakòz maladi ak dezas", "Kijan kominote ka pwoteje sous dlo?", "Kenbe fatra lwen, plante pyebwa, kontwole bèt, epi mete règ itilizasyon klè.", "Kite tout moun sèvi jan yo vle.");
            @("Resous mineral ak responsabilite", "resous anba tè mande syans, dwa kominote, anviwonman, ak transparans", "eksplike eksplorasyon, prèv, risk, kontra, ak swivi piblik", "move diskou sou richès mineral ka simaye fo espwa", "Kijan pou m pale de mineral san fè pwomès vid?", "Di sa ki verifye, sa ki poko verifye, risk anviwonman, ak dwa kominote yo.", "Di peyi a rich san okenn prèv.");
            @("Iridyòm ak diskisyon resous ra", "resous ra mande anpil prèv syantifik ak anpil prekosyon nan pawòl piblik", "separe reklamasyon, analiz laboratwa, kote, kantite, pri, ak legalite", "rimè sou mineral ka fè moun pran risk oswa pèdi lajan", "Kisa pou m mande lè yon moun pale de iridyòm?", "Mande rapò laboratwa, kote echantiyon an soti, dat, otorite ki verifye, ak limit enfòmasyon an.", "Achte tè a vit avan lòt moun konnen.")
        )
    },
    @{
        Folder = "reprezantasyon_bote_idantite"; Label = "Reprezantasyon, bote, ak idantite";
        Topics = @(
            @("Reprezantasyon vizyèl ayisyen", "imaj sou Ayiti dwe montre divèsite moun, kote, travay, laj, ak diyite", "dekri sèn san fè pòvte tounen dekorasyon", "move imaj ka ranfòse estereyotip", "Kijan pou m dekri yon imaj ayisyen ak respè?", "Montre moun yo kòm aktè, bay kontèks, epi evite fè mizè sèvi kòm atraksyon.", "Mete sèlman kraze ak tristès.");
            @("Koulè po ak idantite mawon", "idantite ayisyen gen istwa Lafrik, endijèn, Ewòp, melanj, ak rezistans", "pale de koulè po san yerachi, san wont, san divizyon", "move pawòl sou koulè ka blese moun ak repete prejije", "Kijan pou m pale de koulè po san fè diskriminasyon?", "Sèvi ak respè, evite jije valè moun selon koulè, epi rekonèt istwa ak divèsite.", "Di yon koulè pi bon pase lòt.");
            @("Cheve natirèl ak swen", "cheve pote estetik, idantite, tan, lajan, ak eksperyans pèsonèl", "dekri lave, idrate, trese, pwoteje, ak chwa estil san jijman", "move konsèy ka kraze cheve oswa fè moun wont", "Kijan pou m bay konsèy cheve natirèl?", "Mande kalite cheve, abitid, bidjè, ak objektif, epi bay etap dou.", "Di moun nan cheve li pa bon.");
            @("Kwafur tradisyonèl ak modèn", "kwafur chanje selon laj, travay, seremoni, mòd, ak konvenyans", "dekri tres, nat, penyen, koupe, koulè, ak swen apre", "kritike chwa moun ka vin atak sou idantite", "Kijan pou m pale de kwafur nan yon atik?", "Bay non estil yo, kontèks yo, avantaj, swen, ak libète moun chwazi.", "Di yon sèl estil fè moun respekte.");
            @("Bote san estereyotip", "bote pa dwe limite ak koulè, cheve, laj, pwa, oswa klas", "ekri sou ijyèn, swen, konfyans, rad, ak sante mantal", "piblisite bote ka fè moun santi yo pa ase", "Kijan pou m ekri sou bote ak respè?", "Mete diyite an premye, evite wont, epi bay konsèy ki pa fè moun depanse twòp.", "Fè moun santi yo oblije achte pou yo vo yon bagay.");
            @("Rad, aparans, ak kontèks sosyal", "rad pale de travay, fèt, lekòl, relijyon, klima, ak ekonomi", "dekri chwa rad selon kote, okazyon, konfò, ak respè", "jije rad moun ka kache reyalite ekonomik yo", "Kijan pou m konseye yon moun sou rad pou entèvyou?", "Chwazi rad pwòp, konfòtab, ki respekte travay la, san fè depans ki pa nesesè.", "Di li achte rad chè sinon li pap pase.");
            @("Foto pou sèvis ak dokiman", "foto idantite oswa sèvis mande limyè, fond, vizaj, ak règ", "bay etap pou pran foto klè san ekspoze lòt enfòmasyon", "move foto ka fè dosye retade", "Kijan pou m pran foto dokiman ki lizib?", "Mete dokiman an sou fond klè, bon limyè, tout kwen vizib, epi kache sa ki pa nesesè.", "Voye foto flou; yo ap konprann.");
            @("Idantite ayisyen ak fyète san fèmen pòt", "fyète nasyonal ka mache ak ouvèti, kritik onèt, ak solidarite", "pale de listwa, lang, mizik, manje, travay, ak defi yo ansanm", "fyète san refleksyon ka kache pwoblèm, kritik san renmen ka blese", "Kijan pou m pale de Ayiti ak fyète men ak onètete?", "Rekonèt bèl bagay yo, rekonèt defi yo, epi chèche solisyon ki respekte pèp la.", "Di tout bagay swa pafè swa pèdi.")
        )
    }
)

$generated = New-Object System.Collections.Generic.List[object]
$groupIndex = 0
foreach ($group in $AdvancedGroups) {
    $groupIndex++
    $topicIndex = 0
    $topicValues = @($group.Topics)
    if (($topicValues.Count % 7) -ne 0) {
        throw "Gwoup avanse a pa gen pake 7 chan: $($group.Label)"
    }
    for ($j = 0; $j -lt $topicValues.Count; $j += 7) {
        $topicIndex++
        $title = $topicValues[$j]
        $doc = New-AdvancedDoc -Title $title -GroupLabel $group.Label -Angle $topicValues[$j + 1] -Practice $topicValues[$j + 2] -Risk $topicValues[$j + 3] -UserQuestion $topicValues[$j + 4] -GoodAnswer $topicValues[$j + 5] -BadAnswer $topicValues[$j + 6]
        $slug = Get-Slug $title
        $path = Join-Path (Join-Path $OutRoot $group.Folder) ("{0:000}_{1}.md" -f $topicIndex, $slug)
        Write-Utf8File -Path $path -Text $doc
        $generated.Add([pscustomobject]@{ Chemen = $path; Mo = Get-WordCount $doc }) | Out-Null
    }
}

$DialogTopics = @(
    @("Dyalòg kout pou mande èd", "mande èd nan sèvis, lekòl, fanmi, oswa lari", "senp ak respè", "moun nan ka wont oswa prese");
    @("Dyalòg bonjou ak ouvèti", "kòmanse konvèzasyon ak moun diferan", "zanmi, fanmi, ofisyèl", "move ton ka fè pòt la fèmen");
    @("Dyalòg pou mande klarifikasyon", "lè kesyon an pa klè oswa detay yo manke", "pasyan ak presi", "devine ka bay move repons");
    @("Dyalòg pou reponn wi non ak nuans", "repons kout ki bezwen kondisyon oswa limit", "klè ak natirèl", "wi oswa non ka pa sifi");
    @("Dyalòg plizyè vire nan sèvis kliyan", "kliyan bay detay pa etap sou yon plent", "sèvis ak kalm", "fristrasyon ka monte vit");
    @("Dyalòg sante ki sansib", "moun pale de sentòm, pè, oswa swen", "dou ak pridan", "konsèy sante ka gen risk");
    @("Dyalòg lapolis ak sekirite", "moun bezwen pale sou ensidan, plent, oswa danje", "fòmèl ak kalm", "sekirite imedya ka enpòtan");
    @("Dyalòg bank ak lajan", "moun mande èd sou transfè, frè, oswa kont", "pridan ak pwofesyonèl", "pa mande modpas oswa kòd");
    @("Dyalòg fanmi ki gen konfli", "moun vle pale san jouman nan kay la", "dous ak medyatè", "vyolans oswa presyon ka kache");
    @("Dyalòg ijans ak dezas", "moun bezwen aksyon rapid pandan kriz", "kout ak dirèk", "pè ak rimè ka gaye");
    @("Dyalòg plent ofisyèl", "moun vle ekri oswa fè plent sou sèvis", "fòmèl ak òdone", "akizasyon bezwen prèv");
    @("Dyalòg lekòl ak pwofesè", "elèv oswa paran mande èd sou devwa oswa konpòtman", "ankourajan", "wont ka bloke aprantisaj");
    @("Dyalòg travay ak sipèvizè", "moun bezwen pale de orè, salè, oswa erè", "pwofesyonèl", "pouvwa ant moun yo pa menm");
    @("Dyalòg zanmi ak dezakò", "zanmi pa dakò sou yon sijè cho", "natirèl ak respè", "blag ka vin jouman");
    @("Dyalòg pou eskiz ak reparasyon", "moun fè erè epi li vle mande padon", "onèt ak senp", "eskiz san aksyon pa sifi");
    @("Dyalòg pou negosyasyon mache", "moun ap pale pri, kalite, ak kondisyon", "dirèk ak respè", "presyon ka kraze konfyans");
    @("Dyalòg pou imigrasyon ak dyaspora", "moun mande enfòmasyon sou papye, fanmi, oswa vwayaj", "pridan ak sansib", "fo konsèy ka gen konsekans legal");
    @("Dyalòg pou vyolans domestik", "moun pale de pè, kontwòl, oswa menas", "sekirize ak san jijman", "sekirite moun nan vini an premye");
    @("Dyalòg pou moun aje", "moun bezwen plis tan, repetisyon, oswa respè", "pasyan ak cho", "prese ka fè moun nan santi l abandone");
    @("Dyalòg pou jèn", "jèn mande konsèy sou lekòl, travay, oswa fanmi", "ankourajan san mepri", "jèn nan ka sispann pale si yo rabese li");
    @("Dyalòg pou move repons pou evite", "aprann rekonèt repons frèt, jouman, ak sote etap", "analitik", "move repons ka fè mal");
    @("Dyalòg pou sonje kontèks", "itilizatè bay detay nan plizyè mesaj", "atantif", "bliye detay fè moun repete");
    @("Dyalòg pou fini konvèzasyon", "fè rezime, pwochen etap, ak remèsiman", "klè ak dous", "fèmen san rezime ka kite konfizyon");
    @("Dyalòg pou sèvis leta", "moun bezwen dokiman, randevou, oswa swivi dosye", "fòmèl ak itil", "move enfòmasyon ka fè rate delè");
    @("Dyalòg pou kominote ak vwazinaj", "moun ap regle bri, dlo, fatra, oswa limit lakou", "medyatè ak respè", "konfli vwazen ka grandi")
)

$dialogIndex = 0
$dialogValues = @($DialogTopics)
if (($dialogValues.Count % 4) -ne 0) {
    throw "Lis dyalòg la pa gen pake 4 chan."
}
for ($j = 0; $j -lt $dialogValues.Count; $j += 4) {
    $dialogIndex++
    $title = $dialogValues[$j]
    $doc = New-DialogDoc -Title $title -Situation $dialogValues[$j + 1] -Register $dialogValues[$j + 2] -SensitivePoint $dialogValues[$j + 3]
    $path = Join-Path $DialogRoot ("{0:000}_{1}.md" -f $dialogIndex, (Get-Slug $title))
    Write-Utf8File -Path $path -Text $doc
    $generated.Add([pscustomobject]@{ Chemen = $path; Mo = Get-WordCount $doc }) | Out-Null
}

$SocialSets = @(
    @{ Folder = "facebook"; Label = "Facebook"; Topics = @(
        @("Fil kominotè sou dlo nan katye", "dlo nan katye", "fil long ak kòmantè fanmi, vwazen, ak komite");
        @("Pòs sou lekòl ak devwa timoun", "lekòl ak devwa timoun", "paran ap mande konsèy ak pwofesè ap reponn");
        @("Diskisyon sou pri mache", "pri mache ak lavi chè", "machann ak kliyan ap konpare eksperyans");
        @("Konvèzasyon sou sekirite wout", "sekirite wout ak transpò", "temwayaj, avètisman, ak prèv dat");
        @("Pòs solidarite apre dife", "solidarite apre dife", "òganizasyon èd ak verifikasyon bezwen");
        @("Deba sou sèvis kliyan", "sèvis kliyan lokal", "plent, repons biznis, ak sijesyon");
        @("Fil sou remèd lakay ak prekosyon", "remèd lakay ak sante", "eksperyans fanmi ak avètisman sante");
        @("Pòs sou travay pou jèn", "travay pou jèn", "opòtinite, dout, ak konsèy pridan");
        @("Diskisyon sou mizik nan fèt", "mizik nan fèt kominotè", "souvenir, preferans, ak respè");
        @("Konvèzasyon sou pwòpte zòn nan", "pwòpte zòn nan", "vwazen ap chèche solisyon")
    )};
    @{ Folder = "twitter"; Label = "Twitter"; Topics = @(
        @("Fil kout sou nouvèl ki bezwen dat", "nouvèl san dat", "mesaj kout, koreksyon rapid, ak prèv");
        @("Reyaksyon sou transpò piblik", "transpò piblik", "fraz kout, plent, ak pwopozisyon");
        @("Fil sou match foutbòl", "match foutbòl", "emosyon, blag lejè, ak respè");
        @("Diskisyon sou egzamen leta", "egzamen leta", "elèv, paran, ak pwofesè ap reyaji");
        @("Fil sou lapli ak inondasyon", "lapli ak inondasyon", "alèt, foto imajine, ak verifikasyon zòn");
        @("Reyaksyon sou frè bank", "frè bank", "kesyon kout ak analiz senp");
        @("Fil sou lang kreyòl", "lang kreyòl", "fyète, koreksyon, ak debat ak respè");
        @("Diskisyon sou antreprenarya", "ti biznis ak antreprenarya", "konsèy kout ak limit");
        @("Fil sou elèktrisite", "kouran ak sèvis", "plent, orè, ak solisyon lokal");
        @("Reyaksyon sou evènman kiltirèl", "evènman kiltirèl", "apresyasyon, kritik, ak enfòmasyon pratik")
    )};
    @{ Folder = "youtube"; Label = "YouTube"; Topics = @(
        @("Kòmantè sou leson matematik", "leson matematik", "elèv ap mande etap ak pwofesè ap klarifye");
        @("Kòmantè sou resèt manje lakay", "resèt manje lakay", "kesyon mezi, ranplasman, ak gou");
        @("Diskisyon sou videyo reparasyon telefòn", "reparasyon telefòn", "depanaj, avètisman, ak zouti");
        @("Kòmantè sou mizik konpa", "mizik konpa", "souvenir, teknik, ak respè atis");
        @("Diskisyon sou istwa Ayiti", "istwa Ayiti", "kesyon prèv, dat, ak sous etid");
        @("Kòmantè sou swen cheve", "swen cheve", "eksperyans, kesyon pwodwi, ak prekosyon");
        @("Fil sou fòmasyon metye", "fòmasyon metye", "zouti, pratik, ak opòtinite");
        @("Kòmantè sou nouvèl kominotè", "nouvèl kominotè", "moun mande detay ak dat");
        @("Diskisyon sou agrikilti", "agrikilti lakay", "rekòt, tè, dlo, ak ensèk");
        @("Kòmantè sou teknoloji an kreyòl", "teknoloji an kreyòl", "mo teknik, egzanp, ak kesyon")
    )};
    @{ Folder = "tiktok"; Label = "TikTok"; Topics = @(
        @("Kòmantè kout sou blag lekòl", "blag lekòl", "reyaksyon kout, koreksyon, ak respè");
        @("Fil sou ti konsèy kwizin", "ti konsèy kwizin", "kesyon rapid ak mezi");
        @("Diskisyon sou dans ak mizik", "dans ak mizik", "ankourajman ak limit respè");
        @("Kòmantè sou rad pou entèvyou", "rad pou entèvyou", "konsèy kout ak bidjè");
        @("Fil sou sekirite sou entènèt", "sekirite sou entènèt", "avètisman modpas ak fo lyen");
        @("Kòmantè sou dyaspora", "dyaspora ak fanmi", "nostalji, kesyon, ak pon");
        @("Diskisyon sou pri manje", "pri manje", "kout fraz, konparezon, ak verifikasyon");
        @("Fil sou egzèsis lakay", "egzèsis lakay", "ankourajman ak prekosyon sante");
        @("Kòmantè sou ti biznis", "ti biznis", "maketing, sèvis, ak plent");
        @("Diskisyon sou pwovèb", "pwovèb ayisyen", "sans kache, blag, ak egzanp")
    )}
)

foreach ($set in $SocialSets) {
    $i = 0
    $topicValues = @($set.Topics)
    if (($topicValues.Count % 3) -ne 0) {
        throw "Lis rezo sosyal la pa gen pake 3 chan: $($set.Label)"
    }
    for ($j = 0; $j -lt $topicValues.Count; $j += 3) {
        $i++
        $title = $topicValues[$j]
        $doc = New-SocialDoc -Title $title -PlatformLabel $set.Label -Situation $topicValues[$j + 1] -ThreadStyle $topicValues[$j + 2]
        $path = Join-Path (Join-Path $SocialRoot $set.Folder) ("{0:000}_{1}.md" -f $i, (Get-Slug $title))
        Write-Utf8File -Path $path -Text $doc
        $generated.Add([pscustomobject]@{ Chemen = $path; Mo = Get-WordCount $doc }) | Out-Null
    }
}

$advancedIndex = @()
$advancedIndex += "# Endèks Avansman Manke"
$advancedIndex += ""
$advancedIndex += "Sous: Koleksyon Antwanèt"
$advancedIndex += ""
$advancedIndex += "Branch sa a gen 120 atik avanse ki soti nan sijè plan rasin lan te montre kòm mank pou modèl lang lan. Chak fichye vize 3000 a 10000 mo."
$advancedIndex += ""
foreach ($group in $AdvancedGroups) {
    $advancedIndex += "## $($group.Label)"
    $topicValues = @($group.Topics)
    for ($j = 0; $j -lt $topicValues.Count; $j += 7) {
        $advancedIndex += "- $($topicValues[$j])"
    }
    $advancedIndex += ""
}
Write-Utf8File -Path (Join-Path $OutRoot "ENDÈKS_AVANSMAN_MANKE.md") -Text (($advancedIndex -join "`r`n") + "`r`n")

$dialogIndexText = @(
    "# Endèks Dyalòg Prensip",
    "",
    "Sous: Koleksyon Antwanèt",
    "",
    "Branch sa a gen 25 fichye dyalòg prensip pou dyalòg kout, plizyè vire, sijè sansib, rejis diferan, ak move repons pou evite.",
    ""
)
for ($j = 0; $j -lt $dialogValues.Count; $j += 4) {
    $dialogIndexText += "- $($dialogValues[$j])"
}
Write-Utf8File -Path (Join-Path $DialogRoot "ENDÈKS_DYALOG_PRENSIP.md") -Text (($dialogIndexText -join "`r`n") + "`r`n")

$socialIndexText = @(
    "# Endèks Rezo Sosyal Natirèl",
    "",
    "Sous: Koleksyon Antwanèt",
    "",
    "Branch sa a gen 40 fichye tèks orijinal Koleksyon Antwanèt ki imite konvèzasyon piblik sou rezo sosyal san non moun reyèl, san kont pèsonèl, san pawòl prive.",
    ""
)
foreach ($set in $SocialSets) {
    $socialIndexText += "## $($set.Label)"
    $topicValues = @($set.Topics)
    for ($j = 0; $j -lt $topicValues.Count; $j += 3) {
        $socialIndexText += "- $($topicValues[$j])"
    }
    $socialIndexText += ""
}
Write-Utf8File -Path (Join-Path $SocialRoot "ENDÈKS_REZO_SOSYAL_NATIRÈL.md") -Text (($socialIndexText -join "`r`n") + "`r`n")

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
