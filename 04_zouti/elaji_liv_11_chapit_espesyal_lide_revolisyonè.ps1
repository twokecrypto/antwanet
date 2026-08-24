$ErrorActionPreference = "Stop"

$bookDir = [System.IO.Path]::GetFullPath((Join-Path $PSScriptRoot "..\01_korpis\liv\liv_11_gran_istwa_ayiti_kolonizasyon_rezistans_revolisyon"))

function Add-Section {
    param(
        [string]$File,
        [string]$Text
    )
    $path = Join-Path $bookDir $File
    $current = Get-Content -Raw -LiteralPath $path
    if ($current -notmatch "<!-- CHAPIT_ESPESYAL_ELAJISMAN_START -->") {
        $encoding = New-Object System.Text.UTF8Encoding($false)
        [System.IO.File]::WriteAllText($path, ($current.TrimEnd() + "`n`n" + $Text.Trim() + "`n"), $encoding)
    }
}

Add-Section "chapit_61_toussaint_louverture_ak_entelijans_disiplin.md" @"
<!-- CHAPIT_ESPESYAL_ELAJISMAN_START -->
## Etid Pwofon Sou Entèlijans Toussaint
Entèlijans Toussaint Louverture parèt pi klè lè nou gade jan li te konn fè plizyè bagay an menm tan. Li pa t sèlman dirije sòlda; li te dirije tan. Li te konnen ki moman pou fè yon atak, ki moman pou rale kò l, ki moman pou pale ak komisyonè franse yo, ki moman pou sèvi ak drapo Lafrans, epi ki moman pou mete bezwen ansyen esklav yo devan tout lòt bagay. Nan yon revolisyon, anpil moun ka gen kouraj. Men lidè ki gen entèlijans se moun ki konnen kijan pou kouraj la pa gaspiye.

Li te konprann tou ke lènmi an pa t yon sèl blòk. Kolon blan yo pa t toujou dakò ak komisyonè franse yo. Lafrans revolisyonè pa t menm bagay ak Lafrans Napoléon. Espay te gen enterè pa li. Angletè te vle pwofi pa li. Moun lib koulè yo te gen revandikasyon pa yo. Ansyen esklav yo te gen rèv pa yo. Toussaint te mache nan mitan tout fòs sa yo tankou yon moun ki ap travèse yon rivyè ak anpil kouran. Li pa t ka fè tankou tout dlo a soti nan menm sous. Li te oblije konnen ki kouran ki ka pouse l, ki kouran ki ka trennen l, ki kouran ki ka nwaye mouvman an.

Nan administrasyon, entèlijans li te parèt nan efò pou fè peyi a fonksyone. Li te konnen si ansyen esklav yo sèlman pran zam epi pa gen manje, pa gen rekòt, pa gen lòd, pa gen wout, pa gen relasyon komès, lènmi an ap sèvi ak feblès sa yo pou retounen. Se la anpil tansyon parèt nan politik li. Li te mande travay sou plantasyon yo kontinye anba lòt fòm, paske li te pè ekonomi an tonbe. Pou anpil moun ki te soti anba chenn, sa te fè mal. Men pou Toussaint, kesyon an se te kijan pou kenbe libète a viv nan yon mond kote tout gwo pouvwa yo ap tann yon feblès.

Lè nou di li te entèlijan anpil, nou pa vle di li pa t fè erè. Yon gwo lidè ka fè erè paske sitiyasyon an difisil, paske enfòmasyon yo pa konplè, paske lènmi an twonpe, oswa paske bezwen yo frape youn kont lòt. Erè Toussaint yo dwe etidye, men yo pa dwe fè nou bliye fòs li: li te fè yon sosyete esklavajis kwè li te gen tout pouvwa, epi li leve yon lòd kote ansyen esklav yo te vin jeneral, administratè, negosyatè, ak moun ki ekri lwa. Sa se yon ranvèsman entelektyèl ak politik.

Yon lòt pwen enpòtan se fason li te sèvi ak imaj li. Toussaint te parèt kòm moun ki gen relijyon, lòd, disiplin, ak gravite. Sa te ede l pale ak diferan gwoup. Pou ansyen esklav yo, li te ka reprezante libète ak pwoteksyon. Pou kèk komèsan, li te ka reprezante lòd. Pou Lafrans, li te ka parèt kòm yon moun yo dwe pran oserye. Pou lènmi li yo, li te yon obstak ki pa fasil kraze. Imaj sa a pa t senp dekorasyon; se te pati nan diplomasi li.

Lè Napoléon fè arete l, sa montre jan entèlijans kolonyal la souvan sèvi ak trayizon. Yo pa t bat Toussaint sèlman sou chan batay; yo sèvi ak pawòl, envitasyon, manti, ak depòtasyon. Men menm lè yo retire li, sistèm li te ede bati a pa disparèt. Jeneral li yo, sòlda li yo, eksperyans li kite a, ak lide abolisyon an kontinye viv. Se sa ki fè fraz sou pyebwa libète a gen anpil fòs nan memwa a: yo koupe kò lidè a, men rasin mouvman an te deja antre nan tè a.

Pou liv sa a, Toussaint se egzanp lidè ki montre libète bezwen entèlijans frèt ansanm ak dife nan kè. Li pa t sèlman yon moun ki goumen kont esklavaj; li te fòse lemonn wè ansyen esklav yo kòm moun ki kapab bati pouvwa. Sa se youn nan pi gwo viktwa moral ak politik Revolisyon Ayisyen an.
"@

Add-Section "chapit_62_mackandal_ak_entelijans_mawonaj.md" @"
<!-- CHAPIT_ESPESYAL_ELAJISMAN_START -->
## Etid Pwofon Sou Entèlijans Mackandal
Mackandal enpòtan paske li fè nou konprann entèlijans revolisyonè a te kòmanse lontan anvan gwo non yo parèt nan dokiman diplomatik yo. Li reprezante yon kalite panse ki pa t bezwen biwo, inifòm, oswa tit ofisyèl pou egziste. Nan sistèm esklavajis la, anpil bagay fèt anba je mèt la, men anpil lòt fèt kote mèt la pa ka rive: nan memwa, nan relijyon, nan chimen mòn, nan konesans plant, nan chante, nan veye lannuit, nan ti pawòl moun pa ekri. Mackandal se figi entèlijans sa a.

Yon mawon pa ka viv san kalkil. Li dwe konnen ki lè pou deplase, ki kote dlo ye, ki moun ki ka fè konfyans, ki kote chen ka pran sant, ki lè patwouy pase, ki plant ki ka manje, ki plant ki ka geri, ki gwoup ki bezwen avètisman. Tout sa se syans pratik. Kolon yo te konn rele moun Afriken yo sovaj, men se moun sa yo ki te gen konesans pou siviv kote sistèm nan te vle fè yo mouri. Mackandal montre konesans siviv ka tounen konesans politik.

Pati espirityèl la enpòtan tou. Nan yon mond kote kolon yo te sèvi ak relijyon pou jistifye dominasyon, moun ki esklavize yo te sèvi ak pwòp lang espirityèl yo pou kenbe diyite ak koneksyon. Mackandal vin chaje ak sans paske li pa sèlman yon kò ki chape; li vin yon pawòl ki sikile. Lè yon non sikile nan mitan moun k ap soufri, li ka bay fòs, li ka bay kouraj, li ka fè moun kwè chenn yo pa natirèl. Laperèz kolon yo montre yo te konprann pouvwa sa a.

Genyen tou yon entèlijans nan fason Mackandal vin mare ak rimè. Rimè nan yon koloni esklavajis pa sèlman bri. Li se yon sistèm kominikasyon kote moun ki pa gen jounal, lekòl, oswa tribinal pa yo fè nouvèl mache. Kolon yo te pè rimè paske yo pa t ka verifye tout bagay. Yo pa t konnen ki moun ki nan rezo a, ki kote plan an rive, ki bitasyon ki deja tande pawòl la. Sa fè yo santi tè a ap glise anba pye yo.

Mackandal fè nou wè tou ke kolonizasyon pa t sèlman batay ant zam. Se te batay ant fason pou konprann mond lan. Kolon an wè tè a kòm pwofi; Mackandal wè tè a kòm refij, remèd, chemen, ak zam. Kolon an wè plant la kòm rekòt oswa dekorasyon; Mackandal wè plant la kòm konesans. Kolon an wè moun ki esklavize a kòm zouti; Mackandal wè moun nan kòm aktè ki ka fè plan. Se diferans sa a ki fè li tounen yon predesesè revolisyon an.

Lè otorite yo egzekite Mackandal, yo vle fè yon leson. Yo vle di: tout moun ki leve ap boule. Men memwa pèp la pran menm zak la epi li fè yon lòt leson: menm dife pa ka boule lide libète a. Se poutèt sa Mackandal rete vivan nan istwa Ayiti. Li montre entèlijans ki pa ekri nan liv kolon yo men ki ekri nan pratik pèp la. Li montre anvan Dessalines fè rupture politik la, anvan Toussaint bati lame ak administrasyon, te deja gen moun ki ap fann sistèm nan anba tè.

Pou konprann Mackandal byen, nou dwe evite de erè. Premye erè a se fè l tounen sèlman lejann san kontèks. Dezyèm erè a se fè l tounen yon dosye polis kolonyal sèlman. Li pi gwo pase akizasyon kolon yo, men li bezwen plis pase imajinasyon. Li se yon pwen kote achiv, pè kolon, memwa popilè, ak reyalite mawonaj rankontre. Se la entèlijans li ye: nan kapasite pou fè yon sistèm ki kwè li gen tout pouvwa santi gen yon fòs li pa ka mezire.
"@

Add-Section "chapit_63_dessalines_ak_entelijans_milite.md" @"
<!-- CHAPIT_ESPESYAL_ELAJISMAN_START -->
## Etid Pwofon Sou Entèlijans Militè Dessalines
Dessalines te konprann yon prensip fondamantal: yon lame ki ap goumen kont retou esklavaj pa ka mezire viktwa menm jan ak yon lame ki ap chèche glwa pou yon wa. Pou li, objektif la pa t pran yon drapo pou fè bèl seremoni. Objektif la se te kraze kapasite Lafrans pou retounen kòm mèt. Sa fè entèlijans militè li vin trè dirèk, trè sevè, epi trè konsantre sou rezilta.

Li te wè ke franse yo te gen gwo fòs sou papye: bon fòmasyon, anpil ofisye, eksperyans batay Ewòp, bato, zam, ak konfyans. Men papye pa goumen pou kont li. Yon sòlda ki soti Ewòp bezwen manje. Li bezwen repo. Li bezwen konnen wout. Li bezwen pa tonbe anba lafyèv. Li bezwen kwè lidè li yo konnen sa y ap fè. Dessalines te frape moral ak lojistik an menm tan. Lè li koupe manje, boule sa lènmi an bezwen, fè retrè taktik, epi retounen frape, li fè fòs franse yo vin lou pou yo pote.

Gen yon entèlijans espesyal nan konnen ki lè pou pa chèche batay frontal. Kolon ak anpi yo renmen fè batay parèt tankou yon teyat kote de lame kanpe fas a fas. Men moun ki soti anba esklavaj pa t oblije respekte teyat lènmi an. Yo te gen dwa chwazi tèren pa yo, ritm pa yo, ak fason pa yo. Dessalines te konprann sa. Li pa t bay lènmi an kalite lagè lènmi an te pi alèz ladan.

Li te gen entèlijans pou li sèvi ak pè tou. Lame franse a te sèvi ak pè pandan plizyè jenerasyon: bat, pann, boule, nwaye, chen, prizon, ak imilyasyon. Dessalines te konprann yon pèp ki toujou ap resevwa pè dwe rive fè lènmi an pè tou. Sa pa fè istwa a dous. Men nan kontèks lagè rasyal kolonyal la, kote Lafrans te vle retabli esklavaj, kapasite pou fè lènmi an pèdi konfyans te yon zam. Entèlijans li pa t nan mechanste pou mechanste; li te nan konprann moral lènmi an kòm yon chan batay.

Nan zafè kòmandman, li te ka rasanble moun ki pa t gen menm orijin sosyal. Ansyen esklav, moun lib koulè, ofisye ki te pase nan diferan kan, sòlda ki te swiv Toussaint, moun ki te pè trayizon Lafrans: tout fòs sa yo te ka kraze youn lòt. Dessalines fè kesyon an vin pi gwo pase rivalite yo. Li fè tout moun wè ke si Lafrans genyen, anpil diskisyon ap fini anba chenn. Sa se lidèchip militè ki konn senplifye sitiyasyon an san pèdi gravite li.

Crête-à-Pierrot, kanpay kont Leclerc, rezistans apre arestasyon Toussaint, epi Vètyè tout montre yon chèn entèlijans. Dessalines pa t envante tout bagay pou kont li; li te aprann nan eksperyans kolektif revolisyon an. Men li te gen kapasite pou pran eritaj sa a epi fè l vin yon dènye kou. Li te pran konesans Toussaint, fòs sòlda yo, kòlè kont Rochambeau, eksperyans mawonaj, epi li mete yo nan yon direksyon: endepandans nèt.

Lè nou pale de Dessalines kòm jeni militè, nou dwe sonje jeni sa a te fèt nan yon lekòl mechan: plantasyon, chenn, pinisyon, lagè, trayizon, ak obsèvasyon. Li pa t gen liks pou fè teyori vid. Chak move kalkil te ka louvri pòt pou retou esklavaj. Se poutèt sa li te tèlman deside. Se poutèt sa chapit sa a mete aksan sou entèlijans militè li kòm yon entèlijans pou sove lavi yon pèp.
"@

Add-Section "chapit_64_dessalines_ak_entelijans_politik_endepandans.md" @"
<!-- CHAPIT_ESPESYAL_ELAJISMAN_START -->
## Etid Pwofon Sou Panse Politik Dessalines
Panse politik Dessalines lan pa t fèt nan salon kote moun ap diskite san danje. Li fèt nan yon peyi kote pawòl Lafrans te deja twonpe moun anpil fwa. Lè yon pouvwa di libète men li voye bato pou retabli dominasyon, yon lidè ki entèlijan pa ka pran pawòl la pou garanti. Dessalines te aprann sa nan sò Toussaint. Yo envite Toussaint, yo arete l, yo voye l mouri nan frèt Lafrans. Leson an te klè: yon pèp ki chape anba esklavaj pa dwe mete lavi li nan men pwomès ansyen mèt li.

Se la endepandans lan vin gen sans politik pwofon. Li pa t sèlman di Ayiti se yon peyi. Li te di okenn palman franse, okenn jeneral franse, okenn wa, okenn anperè, okenn kolon ki fè presyon lòt bò lanmè pa gen dwa deside si moun Ayiti ap rete lib. Endepandans se te koupe kòd legal ki te ka sèvi pou mare peyi a ankò. Sa montre Dessalines te konprann lwa kolonyal yo menm jan li te konprann zam yo: toude ka sèvi pou mete moun anba kontwòl.

Ak Endepandans lan gen pawòl ki fò anpil paske li soti nan yon moman kote modere lang lan te ka danjere. Si deklarasyon an te kite yon pòt ouvè pou rekonsilyasyon ak ansyen mèt yo san jistis, kolon yo te ka sèvi ak sa. Dessalines te vle fè bagay la san retou. Li te vle pèp la sèmante nan tèt li ke pa gen okenn nostalgie pou Saint-Domingue. Saint-Domingue te non richès kolon; Ayiti dwe non libète pèp la.

Entèlijans politik li parèt tou nan jan li sèvi ak memwa krim yo. Li pa kite kolonizasyon an pase tankou yon move epizòd ki fini. Li mete san, chenn, masak, ak trayizon nan sant pawòl politik la. Sa enpòtan paske tout sistèm opresyon renmen mande viktim yo bliye vit. Dessalines pa t dakò ak bliye sa a. Li te konprann memwa se yon zouti defans. Yon pèp ki bliye kijan yo te mete l nan chenn ka pa wè chenn yo lè yo retounen ak lòt non.

Men panse politik Dessalines lan te gen yon defi: kijan pou fè rupture a pa fè peyi a izole nèt? Apre 1804, anpil pouvwa te pè Ayiti paske Ayiti te prèv esklavaj ka pèdi. Izolasyon sa a te gen konsekans ekonomik ak diplomatik. Dessalines te ka konnen danje a, men li te bay sekirite libète a premye plas. Pou li, yon peyi izole men lib te pi bon pase yon koloni ki gen komès men ki anba menas chenn.

Lè nou di Dessalines te entèlijan anpil, nou dwe wè kijan li te sezi sans moman 1804 la. Gen moman nan listwa kote yon pèp pa ka rete nan mitan. Swa li pale klè, swa lènmi an pran ezitasyon an pou feblès. Dessalines te chwazi klète. Li fè non Ayiti, Ak Endepandans lan, lame endijèn nan, ak memwa viktim yo vin tounen yon sistèm siy ki di: peyi sa a fèt nan refi esklavaj, e li pap mande pèmisyon pou viv.

Panse sa a toujou enpòtan jodi a. Li fè nou konprann souverènte pa yon mo vid. Li mande memwa, ekonomi, defans, lang, ak kapasite pou di laverite sou krim pouvwa yo. Dessalines pa t sèlman koupe lyen ak Lafrans; li te koupe manti ki te di moun nwa pa ka fonde yon peyi. Se sa ki fè politik li a rete yon gwo leson.
"@

Add-Section "chapit_65_dessalines_ak_entelijans_leta_memwa.md" @"
<!-- CHAPIT_ESPESYAL_ELAJISMAN_START -->
## Etid Pwofon Sou Leta Dessalines Te Vle Bati
Apre endepandans, Dessalines te antre nan pati ki pi difisil la: fè viktwa a vin lavi chak jou. Yon peyi pa viv sèlman ak deklarasyon. Li bezwen manje, lame, wout, pò, rapò ak lòt peyi, règleman sou tè, jistis, ak otorite ki ka pran desizyon. Men Ayiti te soti nan yon lagè ki kraze anpil bagay. Moun yo te fatige. Ansyen esklav yo te vle tè ak repo. Ofisye yo te vle rekonpans. Ansyen mèt yo te vle tounen oswa fè lòt pouvwa pini Ayiti. Sa te mete Dessalines devan yon pwoblèm prèske san solisyon fasil.

Entèlijans leta li te nan konprann ke yon peyi ki fèk lib men ki san defans ka pèdi tout bagay. Se poutèt sa li te bay lame ak sekirite anpil enpòtans. Li te konnen si Lafrans tounen, li pap tounen pou fè diskisyon filozofik. Li t ap tounen ak bato, zam, kòd, ak kolera moral esklavaj la. Nan je Dessalines, leta dwe pare anvan danje a parèt sou rivaj la. Sa se yon panse defans ki soti dirèkteman nan eksperyans revolisyon an.

Kesyon tè a te pi difisil toujou. Si tout gwo tè yo kraze an ti moso, èske peyi a ka pwodwi ase pou achte zam ak machandiz li bezwen? Si leta kenbe gwo pwodiksyon an, èske ansyen esklav yo ap santi yo lib vre? Dessalines te eseye reponn kesyon sa yo ak yon otorite fò. Li te vle anpeche yon ti gwoup pran tout richès la, men li te vle pwodiksyon kontinye tou. Tansyon sa a pa t rezoud fasil. Li vin youn nan gwo batay politik Ayiti apre li.

Memwa se yon lòt pati nan leta li a. Dessalines te vle pèp la sonje poukisa peyi a egziste. Li pa t vle ansyen non kolonyal yo kontinye bay sans lavi nasyonal la. Li te fè Ayiti vin tounen yon non politik, yon non istorik, yon non ki konekte viktwa nwa yo ak memwa endijèn yo. Sa montre li konprann leta pa sèlman sòlda ak taks; leta se senbòl tou. Yon pèp bezwen konnen ki istwa ki mete l ansanm.

Men menm jan ak tout gwo lidè, Dessalines gen limit. Otorite fò ki te ka sanble nesesè pou defans la te ka fè opozan yo pè. Politik travay la te ka fè peyizan yo santi rèv yo pa respekte. Rivalite ant elit militè ak gwoup sosyal yo te ka vin pi fò. Se pa yon siy feblès pou admèt sa. Okontrè, se konsa nou pran li oserye. Yon lidè ki bati yon peyi apre yon revolisyon esklav ap fè fas ak pwoblèm pifò teyori politik Ewòp pa t menm imajine, paske teyori sa yo souvan te viv ansanm ak esklavaj san wont.

Lanmo Dessalines an 1806 montre jan fondasyon leta a te frajil. Lè li tonbe, peyi a divize. Men menm divizyon sa a pa efase sa li te reyalize: li te fè premye etap ki pi danjere a. Li te mennen peyi a soti nan lagè pou rive nan yon non, yon drapo, yon deklarasyon, yon lide souverènte, ak yon memwa ki pa kite kolonyalis ekri istwa a pou kont li.

Pou kòpis la, chapit sa a enpòtan paske li anseye yon bagay ki depase lavi Dessalines: entèlijans leta se pa sèlman fè lwa. Se konnen ki menas ki devan peyi a, ki memwa ki dwe pwoteje, ki richès ki dwe òganize, ki gwoup ki dwe tande, epi ki jan pou libète pa tounen yon pawòl bèl san manje, tè, ak sekirite. Dessalines te wè anpil nan bagay sa yo. Se rezon ki fè non li toujou tounen nan tout gwo diskisyon sou Ayiti.
"@

Add-Section "chapit_66_christophe_ak_entelijans_bati_peyi.md" @"
<!-- CHAPIT_ESPESYAL_ELAJISMAN_START -->
## Etid Pwofon Sou Entèlijans Christophe
Christophe te konprann yon bagay ki fè li diferan: apre yon pèp kraze chenn li, li dwe bati prèv libète li. Pou anpil moun nan mond esklavajis la, Ayiti te dwe echwe. Yo te vle peyi a parèt tankou dezòd pou yo ka di esklavaj te nesesè. Christophe reponn ak wòch, fò, lekòl, lame, seremoni, rekòt, ak administrasyon. Li vle montre peyi nwa a pa sèlman ka bat Lafrans; li ka bati enstitisyon tou.

Citadelle la se pi gwo egzanp entèlijans sa a. Li se defans, men li se mesaj tou. Defans lan klè: si bato franse yo retounen, peyi a bezwen kote pou reziste. Mesaj la pi fon: moun ki te soti anba chenn yo kapab òganize yon travay jeyan, leve miray, pote kanon, bati sou tèt mòn, epi kite yon siy ki pi dirab pase pawòl rasis yo. Chak wòch di kolon yo te bay manti lè yo te di Afriken ak pitit Afriken pa gen kapasite pou gran pwojè.

Christophe te sèvi ak edikasyon ak disiplin kòm zouti leta. Li te konnen yon peyi pa ka viv sèlman sou memwa lagè. Li bezwen moun ki li, moun ki konte, moun ki fè administrasyon, moun ki konn teknik, moun ki ka kenbe lòd nan pò ak nan jaden. Sa montre li te gen yon vizyon ki depase batay. Men jan li fè disiplin lan te sevè. Se la nou wè fòs li ak limit li: li te konprann nesesite òganizasyon, men li te konn mete lòd la anlè souf moun.

Nan monachi Nò a, gen yon kalkil senbolik. Christophe pran fòm wa, noblès, palè, ak seremoni pou fè Ayiti pale ak mond lan nan yon lang mond lan te konnen. Li te ka panse: si Ewòp respekte kouwòn, n ap montre yo yon kouwòn nwa; si yo respekte palè, n ap bati palè; si yo respekte lame, n ap gen lame. Sa se yon estrateji. Men li pote yon kesyon danjere tou: èske sèvi ak fòm pouvwa ansyen mond lan ka ede peyi a, oswa èske li ka fè distans ant pèp ak leta grandi?

Christophe pa dwe redui ni a yon wa komik jan kèk Ewopeyen te vle prezante l, ni a yon ewo san okenn pwoblèm. Li te yon moun ki te eseye reponn yon kesyon difisil: kijan pou yon peyi ki pa rekonèt pa anpil pouvwa fè tèt li respekte? Li chwazi konstriksyon, lòd, edikasyon, ak defans. Li fè gwo bagay, men chay la te lou sou popilasyon an. Se poutèt sa etidye li mande balans.

Entèlijans li te nan wè ke libète bezwen materyèl. Yon pèp lib bezwen mi, lekòl, zouti, depo, rekòt, ak memwa. Men listwa li montre tou libète bezwen patisipasyon ak jistis. Si leta mande twòp san li pa tande, li ka fè moun santi yo lwen pwojè a. Se pa pou nou meprize Christophe; se pou nou konprann gwo leson li kite.

Lè nou mete Christophe bò kote Toussaint, Mackandal, ak Dessalines, nou wè kat fòm entèlijans revolisyonè. Mackandal se rezo anba tè ak konesans mawon. Toussaint se disiplin, diplomasi, ak administrasyon revolisyonè. Dessalines se rupture, lagè final, ak fondasyon souverènte. Christophe se defans, konstriksyon, ak senbòl leta. Ansanm, yo montre Revolisyon Ayisyen an pa t yon aksidan. Se te yon laboratwa politik kote moun ki te anba pi gwo opresyon an envante fason pou viv lib.
"@

$chapterFiles = Get-ChildItem -LiteralPath $bookDir -Filter "chapit_*.md" | Sort-Object Name
$wordCounts = $chapterFiles | ForEach-Object {
    $txt = Get-Content -Raw -LiteralPath $_.FullName
    [pscustomobject]@{ Name = $_.Name; Words = ([regex]::Matches($txt, "\S+")).Count }
}

[pscustomobject]@{
    Chapters = $chapterFiles.Count
    TotalWords = ($wordCounts | Measure-Object Words -Sum).Sum
    MinWords = ($wordCounts | Measure-Object Words -Minimum).Minimum
    MaxWords = ($wordCounts | Measure-Object Words -Maximum).Maximum
    AverageWords = [math]::Round((($wordCounts | Measure-Object Words -Average).Average), 2)
}
