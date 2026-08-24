$ErrorActionPreference = "Stop"

$bookDir = Join-Path $PSScriptRoot "..\01_korpis\liv\liv_11_gran_istwa_ayiti_kolonizasyon_rezistans_revolisyon"
$bookDir = [System.IO.Path]::GetFullPath($bookDir)

function Write-Utf8NoBom {
    param(
        [Parameter(Mandatory=$true)][string]$Path,
        [Parameter(Mandatory=$true)][string]$Text
    )
    $encoding = New-Object System.Text.UTF8Encoding($false)
    [System.IO.File]::WriteAllText($Path, $Text, $encoding)
}

function New-SpecialChapter {
    param(
        [int]$Number,
        [string]$Slug,
        [string]$Title,
        [string]$Figure,
        [string]$Period,
        [string]$Thesis,
        [string[]]$Angles,
        [string]$Body
    )

    $anglesText = ($Angles | ForEach-Object { "- $_" }) -join "`n"
    $text = @"
# Chapit $Number - $Title

## Metadone
- Sous: Koleksyon Antwanèt
- Kalite dokiman: chapit espesyal liv istwa long
- Liv: Gran Istwa Ayiti, Kolonizasyon, Rezistans, ak Revolisyon
- Pèsonaj santral: $Figure
- Epòk: $Period
- Lang: kreyòl ayisyen
- Rejis: istorik, pedagojik, klè, ak respè pou konpleksite listwa
- Objektif: montre entèlijans revolisyonè a san fè lidè yo tounen lejann vid

## Rezime
$Thesis

## Ang Analiz
$anglesText

$Body

## Kesyon Pou Etidye
- Ki kalite entèlijans chapit sa a mete devan: militè, politik, espirityèl, òganizasyonèl, ekonomik, oswa diplomatik?
- Ki feblès sistèm kolonyal la lidè a te rive wè pi klè pase lènmi li yo?
- Ki kote nou dwe fè diferans ant kouraj, severite, estrateji, ak memwa?
- Ki leson chapit sa a bay pou konprann Revolisyon Ayisyen an kòm travay yon pèp antye?

## Konklizyon
$Title montre ke entèlijans revolisyonè ayisyen an pa t yon aksidan. Li te grandi nan obsèvasyon, doulè, disiplin, konesans tèren, memwa Afriken, eksperyans plantasyon, konpreyansyon politik, ak volonte pou libète pa janm tounen machandiz ankò. Lè liv la bay $Figure yon chapit espesyal, objektif la se pa mete yon sèl moun pi wo pase pèp la; se montre kijan yon lidè ka ranmase fòs pèp la, li sistèm lènmi an, epi fè moman listwa a pran yon lòt direksyon.
"@

    $path = Join-Path $bookDir ("chapit_{0:00}_{1}.md" -f $Number, $Slug)
    Write-Utf8NoBom -Path $path -Text $text
    return [pscustomobject]@{ Number = $Number; Title = $Title; File = [System.IO.Path]::GetFileName($path) }
}

$chapters = @()

$chapters += New-SpecialChapter -Number 61 -Slug "toussaint_louverture_ak_entelijans_disiplin" -Title "Toussaint Louverture ak entèlijans disiplin" -Figure "Toussaint Louverture" -Period "1743-1803, sitou 1791-1802" -Thesis "Chapit sa a montre Toussaint Louverture kòm yon lidè ki te konprann ke libète pa ka rete sèlman nan kòlè oswa bravou. Li te fè yon soulèvman tounen yon sistèm militè, yon sistèm administratif, yon diplomasi, epi yon pwojè politik ki te fòse Lafrans, Espay, Angletè, kolon, ak ansyen mèt yo kalkile avè l." -Angles @(
    "li te li feblès anpi Ewopeyen yo youn kont lòt",
    "li te fè disiplin vin zam pou ansyen esklav yo pa tounen dezòd fasil",
    "li te itilize diplomasi san pèdi sant batay la: abolisyon esklavaj",
    "li te konprann enpòtans lwa, travay, lame, ak administrasyon"
) -Body @"
## Entèlijans Ki Soti Nan Obsèvasyon
Toussaint Louverture pa antre nan listwa tankou yon moun ki te sèlman gen fòs bra. Fòs li te nan kapasite pou li moun, li moman, li pouvwa, epi li konprann kijan sistèm kolonyal la fonksyone. Nan Saint-Domingue, kolon yo te kwè moun yo te esklavize yo pa t ka gouvène tèt yo. Yo te panse laterè, chenn, pinisyon, ak mizè te sifi pou kraze panse moun. Toussaint demanti yo. Li montre ke moun ki pase nan plantasyon an kapab konnen plantasyon an pi byen pase mèt la. Li konnen kijan travay la òganize, kijan lòd yo pase, kijan manje sikile, kijan zam rive, kijan chwal sèvi, kijan sezon ak wout chanje batay.

Entèlijans Toussaint la te gen yon pati ki trankil anpil. Li pa t oblije fè bri pou tout moun konprann li. Li te koute, li te tann, li te fè alyans lè alyans lan itil, li te chanje pozisyon lè gwo objektif la mande sa. Gen moun ki gade chanjman alyans sa yo kòm konfizyon. Men nan yon lagè kote Lafrans, Espay, Angletè, kolon blan, moun lib koulè, ansyen esklav, ak komisyonè revolisyonè ap rale chak bò, kenbe yon sèl liy dwat san kalkil ta ka touye mouvman an. Toussaint te konprann politik kòm teren batay.

## Disiplin Kòm Zam
Youn nan pi gwo entèlijans Toussaint se te fè disiplin tounen zam. Li te konnen lènmi yo t ap tann revolisyonè yo fè dezòd pou yo di libète pa mache. Se poutèt sa li te chèche mete lòd nan lame a, mete chenn kòmandman, fè sòlda konprann objektif yo, epi fè batay la depase vanjans moman an. Sa pa vle di metòd li yo te toujou dous. Li te kapab sevè, pafwa twò sevè. Men nan je li, yon lame ki soti nan esklavaj bezwen montre li kapab bat lame Ewopeyen san pèdi kapasite pou gouvène.

Disiplin sa a te gen yon lòt sans: ansyen esklav yo te dwe parèt devan mond lan kòm aktè politik, pa kòm foul moun ki sèlman boule plantasyon. Toussaint te travay pou fè lènmi yo wè yon bagay yo pa t vle wè: moun nwa lib kapab fè estrateji, negosye trete, kontwole pò, fè ekonomi mache, fè lame deplase, epi ekri konstitisyon. Sa te yon gwo kou kont lojik rasis kolonyal la.

## Diplomasi Ant Anpi Yo
Toussaint te konprann ke Saint-Domingue te twò enpòtan ekonomikman pou anpi yo kite l an repo. Sik, kafe, pò, komès, bato, ak pozisyon zile a te fè tout gwo pouvwa yo enterese. Olye li fè tankou sa pa egziste, li sèvi ak enterè yo. Li fè kalkil ant Espay, Lafrans, ak Angletè. Li pa t chèche vin jwèt nan men yo; li chèche fè yo vin zouti nan chemen libète a. Sa mande yon entèlijans frèt: konnen ki pwomès pou kwè, ki pwomès pou pa kwè, ki pòt pou louvri, ki pòt pou fèmen.

Men limit Toussaint la parèt tou. Li te kwè gen espas pou kenbe relasyon ak Lafrans pandan li pwoteje abolisyon esklavaj la. Napoléon montre danje kalkil sa a lè li voye Leclerc. Sa pa retire entèlijans Toussaint; sa montre jan lènmi an te mechan, trèt, epi pare pou itilize pawòl legal kòm pèlen. Arestasyon li a se pa prèv li pa t entèlijan. Se prèv yon anpi esklavajis pa t respekte ni lwa ni pawòl lè enterè li menase.

## Konstitisyon 1801 La
Konstitisyon 1801 la se youn nan pi gwo siy entèlijans politik Toussaint. Li konprann yon revolisyon ki pa antre nan enstitisyon ka fasil vin kraze. Li mete lide libète nan tèks, nan administrasyon, nan pouvwa egzekitif, nan lang leta. Li pa t deklare endepandans total nan moman sa a, men li te fè yon mouvman ki te fè Saint-Domingue prèske gouvène tèt li. Pou Lafrans, sa te twòp. Pou ansyen esklav yo, sa te yon prèv yo pa t goumen sèlman pou chanje mèt; yo t ap bati yon lòt lòd.

Lè nou pale de entèlijans Toussaint, nou dwe mete ansanm kat bagay: konesans tèren, disiplin militè, diplomasi entènasyonal, ak kapasite pou ekri pouvwa nan lwa. Se sa ki fè li youn nan pi gwo lidè revolisyonè nan lemonn. Li pa t wè libète tankou yon flanm ki boule yon sèl jou. Li te wè libète tankou yon travay ki mande lame, manje, kontra, lekòl politik, ak memwa.
"@

$chapters += New-SpecialChapter -Number 62 -Slug "mackandal_ak_entelijans_mawonaj" -Title "Mackandal ak entèlijans mawonnaj" -Figure "François Mackandal" -Period "mitan dizwityèm syèk la rive 1758" -Thesis "Chapit sa a montre Mackandal kòm yon figi ki sèvi ak konesans plant, rezo mawon, pawòl espirityèl, sekrè, ak sikilasyon nouvèl pou fè koloni Saint-Domingue tranble anvan gwo revolisyon 1791 la." -Angles @(
    "mawonnaj kòm lekòl enfòmasyon ak òganizasyon",
    "konesans plant ak rimè kòm fòs politik",
    "laperèz kolon yo devan yon rezo yo pa ka wè",
    "Mackandal kòm memwa ki prepare lespri rezistans lan"
) -Body @"
## Anvan Gwo Revolisyon An
Mackandal vini anvan gwo soulèvman 1791 la, men li pa deyò revolisyon an. Li fè pati fon ki te prepare li. Nan Saint-Domingue, plantasyon yo te sanble fò: mèt, jandam, pinisyon, kòd nwa, pò, lajan, zam, ak tribinal kolonyal. Men fòs sa yo te gen yon feblès: yo te wè kò moun yo, men yo pa t ka wè tout panse moun yo. Yo te konte moun sou plantasyon, men yo pa t ka konte tout pawòl ki pase nan mitan lannuit, tout wout ki monte nan mòn, tout konesans plant, tout siy ki pase ant moun.

Mackandal vin tounen yon non ki fè kolon yo pè paske li reprezante sa sistèm nan pa ka kontwole. Li se mawon, lidè, figi espirityèl, òganizatè, epi memwa. Gen anpil detay sou lavi li ki rete nan lonbraj paske achiv kolonyal yo te ekri pou defann kolon yo, pa pou onore rezistans nwa yo. Men menm lè achiv yo limite, sa yo montre klè: otorite kolonyal yo te pè l anpil. Yo te wè nan li yon danje ki pa sèlman militè, men sikolojik ak politik.

## Konesans Kòm Zam
Nan mond plantasyon an, kolon yo te konsidere konesans Ewopeyen kòm sèl konesans ki gen valè. Mackandal kraze manti sa a. Konesans plant, remèd, pwazon, tè, dlo, chemen, rit, ak pawòl te kapab vin zam. Lè yon moun konnen sa ki grandi nan bwa, sa ki geri, sa ki fè mal, sa ki kache tras, sa ki bay siyal, li gen yon pouvwa kolon an pa konprann nèt. Se pa sèlman zam fè ki fè revolisyon; gen zam memwa, zam sekrè, zam lang, zam relijyon, zam konesans.

Sa pa vle di nou dwe fè tout istwa Mackandal tounen lejann san prèv. Li pi fò lè nou kenbe de bagay ansanm: gen sa nou konnen nan sous yo, epi gen sa memwa popilè a fè ak non li. Kolon yo akize l de itilize pwazon pou atake mèt yo. Pèp la sonje l kòm yon moun ki pa t aksepte chenn. De nivo sa yo pa menm bagay, men yo rankontre nan yon verite: Mackandal te vin tounen senbòl entèlijans mawonaj la.

## Rezo Ki Pa Sou Kat
Entèlijans Mackandal la pa t sèlman nan tèt li. Li te nan rezo a. Yon mawon pou kont li ka kache; yon rezo mawon ka fè yon koloni pèdi dòmi. Rezo vle di moun ki pote manje, moun ki bay nouvèl, moun ki konnen ki kote sòlda pase, moun ki voye avètisman, moun ki pwoteje ti gwoup, moun ki fè pawòl rive nan lòt bitasyon. Sa se politik anba tè. Sa se diplomasi moun pòv yo. Sa se sèvis enfòmasyon yon pèp ki pa gen biwo leta men ki gen je, zòrèy, memwa, ak solidarite.

Kolon yo te mechan, men yo pa t tout-pisan. Yo te bezwen moun yo t ap kraze yo pou fè tout bagay mache. Sa fè yon paradòks: moun yo te pi maltrete yo te souvan moun ki te gen plis enfòmasyon sou sistèm nan. Yo konnen manje a, bèt yo, zouti yo, abitid mèt yo, wout kabwèt yo, moman fèt yo, moman bwason yo, kote zam sere. Entèlijans Mackandal se entèlijans moun ki aprann nan doulè, men ki pa kite doulè fè yo bèbè.

## Mackandal Kòm Avètisman
Lè yo boule Mackandal an 1758, kolon yo te panse yo touye danje a. Men pafwa egzekisyon fè yon lide vin pi fò. Non Mackandal kontinye sikile paske li montre yon bagay: plantasyon an ka touye kò, men li pa fasil touye memwa. Sa ki te fè lènmi an pè se pa sèlman sa Mackandal te fè; se sa non li te ka fè lòt moun kwè posib.

Mackandal enpòtan nan liv la paske li montre entèlijans revolisyonè a pa kòmanse jou gwo lame yo parèt. Li kòmanse nan chape, nan kache, nan konnen plant, nan fè rezo, nan kenbe pawòl, nan sèvi ak mistè kont yon sistèm ki te kwè li gen tout kontwòl. San Mackandal, nou pa konprann jan 1791 pa t sòti nan vid. Li te gen rasin nan anpil jenerasyon ki te refize aksepte esklavaj kòm desten.
"@

$chapters += New-SpecialChapter -Number 63 -Slug "dessalines_ak_entelijans_milite" -Title "Dessalines ak entèlijans militè" -Figure "Jean-Jacques Dessalines" -Period "1791-1803" -Thesis "Premye chapit espesyal sou Dessalines lan montre li kòm yon chèf lagè ki te konprann teren, vitès, disiplin, laterè lènmi an, moral sòlda yo, ak nesesite pou fè lame franse a pèdi avantaj li yo." -Angles @(
    "soti nan eksperyans esklavaj rive nan konpreyansyon lagè",
    "tè boule, retrè taktik, ak kontwòl manje",
    "fè inite ant jeneral ki te soti nan kan diferan",
    "Vètyè kòm rezilta kalkil, pa chans"
) -Body @"
## Lidè Ki Konnen Pri Chenn Yo
Dessalines pa t yon lidè ki te aprann lagè nan liv sèlman. Li te pote nan kò li memwa esklavaj, pinisyon, plantasyon, ak mepri kolonyal. Sa te bay li yon konpreyansyon brital sou sa lènmi an vle: retabli kontwòl sou kò moun, travay moun, tè, pò, ak lajan. Pou li, defèt Lafrans pa t yon kesyon glwa pèsonèl. Se te kesyon lavi oswa retou nan chenn. Se poutèt sa entèlijans militè Dessalines lan pa separe ak memwa esklavaj la.

Li te konprann ke lame franse a te fò nan fòmasyon, zam, eksperyans Ewòp, ak konfyans rasis li. Men li te wè feblès li tou. Yon lame ki soti lòt bò lanmè bezwen bato, depo, manje, chemen, klima ki pa touye l, ak enfòmasyon. Dessalines te konn frape kote sa yo. Li te konprann ke pafwa batay ki pi entèlijan se pa rete nan yon plas pou mouri ak fyète; se retire, boule resous lènmi an bezwen, rale l nan mòn, fè l fatige, fè maladi ak grangou travay kont li.

## Tèren An Kòm Liv Militè
Pou Dessalines, tèren Ayiti a te tankou yon liv ouvè. Mòn, ravin, lapli, chalè, wout difisil, ak distans ant pò yo pa t dekorasyon. Yo te zam. Lame Ewopeyen yo te souvan panse pouvwa yo soti nan liy dwat, kan regilye, gwo deplasman, ak kontwòl vil. Revolisyonè ayisyen yo te konnen tè a pa toujou mache konsa. Yon wout ka vin pyèj. Yon ravin ka kache moun. Yon retrè ka prepare yon atak. Yon vil ki pa ka kenbe ka boule pou lènmi an pa jwenn manje, depo, oswa sekirite.

Entèlijans sa a mande kouraj, men li mande frèt nan tèt tou. Lè w boule sa ou ta renmen kenbe pou peyi a, se pa yon jès fasil. Men si lènmi an ap sèvi ak resous sa yo pou retabli esklavaj, ou dwe chwazi ant pèt imedya ak libète alontèm. Dessalines te konn pran desizyon di konsa. Se la anpil moun pa konprann li: yo gade severite a, men yo pa toujou wè kalkil politik ak militè dèyè li.

## Disiplin Ak Inite
Apre arestasyon Toussaint, danje a te gwo. Lame revolisyonè a te kapab kraze an ti gwoup, chak chèf fè pwòp chemen li. Dessalines konprann sa t ap sèvi Lafrans. Li travay pou rasanble fòs yo, menm moun ki te gen rivalite, menm moun ki pa t soti nan menm klas oswa menm koulè. Sa mande yon lòt kalite entèlijans: entèlijans pou fè moun ki pa renmen youn lòt wè danje ki pi gwo pase rankin yo.

Nan lagè endepandans lan, Dessalines te fòse kesyon an vin klè: swa libète nèt, swa retou nan esklavaj. Klète sa a te sèvi kòm zam moral. Li retire espas pou anpil ilizyon. Li fè sòlda yo konprann yo pa t ap goumen pou yon ti amannman, ni pou yon bèl pawòl Lafrans ka retire demen. Yo t ap goumen pou yon peyi kote mèt pa ka retounen kòm mèt.

## Vètyè Pa T Chans
Vètyè pa t yon mirak san preparasyon. Se te rezilta anpil mwa taktik, pèt, rasanbleman, koupe liy franse yo, kontwole moral, epi fè lènmi an konprann li pa ka genyen ankò. Lè Rochambeau rive nan dènye moman lagè a, li vini ak mechanste san limit. Dessalines reponn pa sèlman ak kòlè, men ak kalkil. Li konnen chak zak mechan franse yo fè vin prèv pou sòlda ayisyen yo: rann tèt devan sistèm sa a ta vle di lanmò, chenn, oswa imilyasyon san fen.

Entèlijans militè Dessalines se te kapasite pou fè tout bagay vin sèvi objektif la: tèren, klima, memwa, pè lènmi an, kouraj sòlda yo, rivalite ant chèf yo, ak moman politik la. Se poutèt sa li merite yon chapit apa. Li pa t jis yon jeneral ki batay; li te achitèk dènye faz lagè endepandans lan.
"@

$chapters += New-SpecialChapter -Number 64 -Slug "dessalines_ak_entelijans_politik_endepandans" -Title "Dessalines ak entèlijans politik endepandans" -Figure "Jean-Jacques Dessalines" -Period "1803-1804" -Thesis "Dezyèm chapit espesyal sou Dessalines lan montre kijan li te konprann endepandans kòm sèl garanti kont retou esklavaj, epi kijan li fè non Ayiti, Ak Endepandans lan, ak separasyon ak Lafrans tounen zam politik." -Angles @(
    "endepandans kòm sekirite kolektif",
    "non Ayiti kòm retou memwa endijèn",
    "rupture total ak Lafrans kòm kalkil politik",
    "pawòl 1804 la kòm mesaj bay tout anpi esklavajis yo"
) -Body @"
## Poukisa Endepandans Te Oblije Klè
Dessalines te konprann yon verite anpil moun pa t vle aksepte: si Lafrans kenbe dwa sou peyi a, Lafrans ka tounen ak chenn yo. Apre Napoléon retabli esklavaj nan lòt koloni franse yo, pa t gen plas pou ilizyon. Pawòl libète ki soti nan bouch yon anpi esklavajis pa sifi. Se sèlman pouvwa politik endepandan ki ka anpeche ansyen mèt yo retounen ak tit, lwa, bato, ak zam.

Se poutèt sa endepandans 1804 la pa t sèlman yon selebrasyon. Se te yon baryè sekirite. Dessalines te voye yon mesaj bay Lafrans, bay lòt anpi yo, bay kolon ki te sove yo, ak bay pèp ayisyen an menm: peyi sa a pa t ap tounen plantasyon ankò. Li te konnen pawòl sa a t ap fè Ayiti izole, men li te konnen tou yon libète ki depann de bon volonte ansyen mèt la pa libète.

## Non Ayiti Kòm Entèlijans Memwa
Chwa non Ayiti a gen yon fòs politik. Li vire do bay non Saint-Domingue, ki te non koloni franse a, non plantasyon, non sik, non esklavaj, non pwofi kolon. Lè Dessalines ak lidè yo retounen sou non Ayiti, yo pa t fè yon jès dekoratif. Yo t ap retire peyi a nan lang mèt la. Yo t ap konekte libète nwa a ak memwa endijèn pèp Taíno yo, menm si pèp sa a te sibi destriksyon terib anba kolonizasyon panyòl la.

Sa se entèlijans istorik. Yon revolisyon bezwen zam, men li bezwen non tou. Non an di ki moun ou ye, ki memwa ou pote, ki manti ou refize. Lè peyi a rele Ayiti, li pa sèlman di Lafrans ale. Li di tou tè sa a te gen lavi anvan Lafrans, anvan Espay, anvan plantasyon. Li di koloni a pa gen dènye mo sou idantite peyi a.

## Ak Endepandans Lan Kòm Zam Pawòl
Ak Endepandans 1804 la sèvi ak pawòl ki di, pawòl ki fè mal, pawòl ki pa chèche fè kolon yo santi yo alèz. Pou konprann sa, fòk nou sonje kontèks la: de syèk vyolans, bato nègriye, masak, travay fòse, pinisyon, trayizon Leclerc, mechanste Rochambeau, ak menas retablisman esklavaj. Nan moman sa a, pale dous te ka sanble ak ouvri pòt pou ansyen mèt yo retounen.

Entèlijans politik Dessalines se te konprann ke lang endepandans lan dwe fè de bagay: rasanble moun andedan peyi a, epi dekouraje lènmi deyò yo. Li te vle pèp la konprann pa gen chemen tounen. Li te vle lòt pouvwa yo konprann Ayiti pa t ap mande pèmisyon pou egziste. Sa fè deklarasyon an vin yon zouti defans, pa sèlman yon dokiman seremoni.

## Rupture Ak Lafrans
Anpil revolisyon eseye negosye ak ansyen pouvwa a pou jwenn rekonesans. Dessalines te wè danje nan sa. Li te konnen Lafrans pa t pèdi Saint-Domingue tankou yon ti pyès tè; li te pèdi pi gwo machin richès li nan Karayib la. Li te konnen kolon yo t ap fè presyon pou tounen. Li te konnen rasis Ewopeyen an pa t ka aksepte fasil yon peyi nwa lib ki soti nan revolisyon esklav.

Se poutèt sa li fè rupture a total nan pawòl ak nan senbòl. Li pa t vle Ayiti parèt kòm yon koloni ki ap mande plis dwa. Li te vle Ayiti parèt kòm yon leta ki fèt nan viktwa. Menm lè nouvo leta a te gen anpil defi, gwo lide a te klè: pa gen souverènte san kapasite pou di non.

## Entèlijans Ki Pa Toujou Dous
Dessalines rete yon figi ki mande analiz serye. Gen zak li yo ki di, gen desizyon li yo ki kontwovèse, gen memwa diferan sou li. Men si nou retire kontèks menas retou esklavaj la, nou pa konprann entèlijans politik li. Li pa t ap jwe nan yon mond nòmal kote tout peyi respekte dwa lòt. Li t ap viv nan yon mond kote anpi yo te fè moun tounen machandiz epi rele sa lalwa.

Lè li chwazi endepandans total, non Ayiti, ak yon deklarasyon san ezitasyon, li montre li konprann politik kòm pwoteksyon lavi pèp la. Sa se rezon ki fè li pa ka rete sèlman nan chapit lagè. Li bezwen chapit pa li sou panse politik.
"@

$chapters += New-SpecialChapter -Number 65 -Slug "dessalines_ak_entelijans_leta_memwa" -Title "Dessalines ak entèlijans leta ak memwa" -Figure "Jean-Jacques Dessalines" -Period "1804-1806" -Thesis "Twazyèm chapit espesyal sou Dessalines lan gade defi bati leta apre lagè: tè, travay, lame, sekirite, memwa esklavaj, opozisyon entèn, epi fason peyi a te oblije chèche viv nan yon mond ki pa t vle li egziste." -Angles @(
    "bati leta apre destriksyon lagè",
    "tè ak travay kòm kesyon libète",
    "sekirite kont envazyon kòm priyorite",
    "memwa Dessalines ant admirasyon, doulè, ak deba"
) -Body @"
## Bati Leta Apre Lagè
Gen yon entèlijans ki parèt pandan batay, epi gen yon lòt ki parèt apre batay. Apre 1804, Dessalines pa t sèlman chèf lame ankò; li te devan yon peyi kraze, yon ekonomi kraze, yon popilasyon ki soti nan chenn, ansyen plantasyon ki pèdi mèt yo, sòlda ki bezwen rekonpans, peyizan ki vle tè, ofisye ki vle pouvwa, epi anpi etranje ki ap gade ak laperèz. Bati leta nan kondisyon sa yo te prèske enposib.

Sa fè peryòd Dessalines apre endepandans lan difisil pou jije. Li te vle sekirite, pwodiksyon, inite, ak otorite. Men pèp la te vle respire apre twòp ane travay fòse. Konfli ant bezwen leta ak bezwen moun ki soti nan esklavaj te vin tounen youn nan pi gwo pwoblèm Ayiti depi kòmansman. Dessalines te wè danje yon peyi san pwodiksyon, san lame, san kòb, san estrikti. Men anpil moun te pè nenpòt sistèm travay ki sanble ak plantasyon ansyen mèt yo.

## Tè, Travay, Ak Libète
Kesyon tè a se kè leta apre endepandans. Pou ansyen esklav yo, libète te vle di pa gen mèt sou kò yo, men li te vle di tou gen aksè ak tè, fanmi, manje, ak tan pa yo. Pou leta Dessalines, peyi a te bezwen pwodui pou achte zam, kenbe lame, defann tèt li, epi montre mond lan li ka kanpe. De bezwen sa yo pa t fasil mache ansanm.

Entèlijans Dessalines te nan wè ke endepandans san ekonomi ka vin frajil. Men limit li te nan fason pou fè ekonomi sa a mache san li pa fè anpil moun santi yo retounen anba lòd plantasyon. Se la nou dwe analize l ak presizyon: li te gen rezon sou danje feblès ekonomik la, men metòd leta a te ka kreye tansyon ak moun ki te fè revolisyon an pou yo chape anba fòse travay.

## Leta Kòm Defans
Dessalines te viv ak memwa trayi Toussaint lan. Li te konnen yon anpi ka siyen, souri, envite, epi arete. Li te konnen bato franse yo ka tounen. Li te konnen ansyen kolon yo pa t bliye richès yo. Se poutèt sa leta li a te gen yon nannan militè fò. Pou li, leta pa t sèlman biwo, sele, ak seremoni. Leta te mi pwoteksyon ant pèp la ak retou esklavaj.

Nan sans sa a, otorite li te genyen yon lojik defans. Men tout otorite ki fèt nan lagè pote risk. Li ka sove peyi a, men li ka tou fè opozisyon vin santi pa gen plas pou pale. Apre lanmò Dessalines, divizyon peyi a montre jan kesyon sa yo te grav. Christophe nan Nò, Pétion nan Sid, Boyer apre sa: tout pral fè fas ak menm pwoblèm fondatè yo.

## Memwa Dessalines
Dessalines se youn nan non ki pi fò nan listwa Ayiti paske li pote kontradiksyon ak grandè ansanm. Pou anpil moun, li se papa endepandans lan, moun ki di non kote lòt moun te ka ezite. Pou lòt analiz, li se yon lidè sevè, pafwa brital, ki te fè chwa ki mande deba. Yon liv serye pa bezwen chwazi ant adorasyon ak kondanasyon fasil. Li dwe montre poukisa li te aji nan yon mond san pitye, epi li dwe montre tou konsekans desizyon yo.

Memwa Dessalines gen yon lòt dimansyon: li fòse lemonn gade krim kolonyal la. Anpil kritik sou li retire de syèk esklavaj nan foto a. Yo pale de repons li san yo pa pale de sistèm ki te fè repons sa a posib. Sa pa vle di tout bagay jistifye. Sa vle di jijman istorik dwe gen tout dosye a: Taíno yo, bato nègriye yo, Code Noir, plantasyon yo, Leclerc, Rochambeau, menas retablisman esklavaj, ak nesesite pou yon pèp ki sòti anba chenn pwoteje libète li.

## Entèlijans Leta Ak Limit Li
Entèlijans leta Dessalines lan se te wè ke endepandans pa fini ak viktwa militè. Li bezwen tè, manje, zam, òganizasyon, lwa, senbòl, ak memwa. Limit li se te jan yon leta ki fèt nan lagè ka vin twò di pou moun ki swaf repo. Se poutèt sa chapit sa a pa fè l tounen yon senp ewo san lonbraj. Li fè pi bon bagay la: li pran li oserye.
"@

$chapters += New-SpecialChapter -Number 66 -Slug "christophe_ak_entelijans_bati_peyi" -Title "Christophe ak entèlijans bati peyi" -Figure "Henri Christophe" -Period "1791-1820" -Thesis "Chapit sa a montre Henri Christophe kòm yon lidè revolisyonè ak chèf leta ki te konprann defans, travay piblik, disiplin, edikasyon, senbòl, ak achitekti kòm zouti pou fè yon peyi nwa lib kanpe devan mond esklavajis la." -Angles @(
    "Christophe kòm jeneral nan lagè endepandans lan",
    "Citadelle ak Sans-Souci kòm politik wòch ak senbòl",
    "disiplin Nò a, fòs li ak limit li",
    "bati enstitisyon pou reponn mepri rasis mond lan"
) -Body @"
## Soti Nan Lagè Pou Rive Nan Leta
Henri Christophe parèt nan liv la kòm jeneral, alye, rival, prezidan, wa, epi bòs mason yon pwojè leta nan Nò Ayiti. Entèlijans li pa menm ak Toussaint, ni ak Mackandal, ni ak Dessalines. Li gen pwòp fòm pa li: li kwè yon peyi ki soti nan esklavaj dwe montre disiplin, bilding, defans, lekòl, agrikilti, ak seremoni leta pou mond lan pa ka di moun nwa pa ka gouvène.

Nan lagè endepandans lan, Christophe te konprann valè òganizasyon militè. Li te nan mitan jenerasyon lidè ki aprann anba dife: yo wè kijan lame Ewopeyen yo deplase, kijan zam sèvi, kijan pò enpòtan, kijan moral sòlda ka kraze oswa leve. Men apre endepandans, li mete entèlijans li nan yon lòt direksyon: bati yon rejyon ki ka defann tèt li epi ki ka pwodui.

## Citadelle Kòm Panse Estratejik
Citadelle Laferrière pa sèlman yon gwo konstriksyon. Li se yon lide an wòch. Christophe te konnen Lafrans ka tounen. Li te konnen peyi a bezwen yon plas kote zam, manje, moun, ak otorite ka kenbe si gen envazyon. Bati Citadelle la se te di: Ayiti pap dòmi ak pòt li ouvè. Chak wòch te pote memwa Leclerc, Rochambeau, bato franse yo, ak menas retou esklavaj la.

Men Citadelle la te gen yon lòt mesaj tou. Li te reponn mepri rasis ki te di ansyen esklav pa ka bati gwo bagay. Li montre kapasite teknik, òganizasyon travay, plan, achitekti, transpò materyèl, ak volonte leta. Lè moun gade l jodi a, yo pa sèlman wè yon fò. Yo wè yon peyi ki te oblije fè wòch pale pou li.

## Sans-Souci Ak Politik Senbòl
Sans-Souci ak lòt pwojè Christophe yo montre li te konprann pouvwa senbòl. Nan yon mond kote wa Ewopeyen yo sèvi ak palè, inifòm, seremoni, ak tit pou fè pouvwa yo sanble natirèl, Christophe pran menm lang senbòl la epi li vire l. Li di yon peyi nwa kapab gen palè, tribinal, lekòl, lame, achitèk, mizisyen, administrasyon, ak diyite leta.

Sa te gen fòs, men li te gen risk tou. Lè yon revolisyon ki fèt kont mèt sèvi ak fòm monachi, kesyon leve: èske fòm sa yo pwoteje peyi a, oswa èske yo louvri pòt pou nouvo distans ant chèf ak pèp? Christophe pa fasil. Li te vizyonè, men li te sevè. Li bati gwo bagay, men pri sosyal yo te lou. Se poutèt sa entèlijans li dwe etidye ansanm ak limit li.

## Disiplin Nò A
Nan Nò a, Christophe mete aksan sou travay, pwodiksyon, lame, lekòl, ak lòd. Li te kwè peyi a pa ka siviv si li sèlman selebre libète san òganizasyon. Pou li, libète bezwen manje, zam, ekonomi, wout, fò, ak edikasyon. Sa se yon panse leta ki serye. Men anpil moun ki te soti anba esklavaj te pè tout sistèm ki mande travay anba otorite fò. Tansyon sa a se youn nan gwo eritaj premye epòk endepandans la.

Entèlijans Christophe se te wè ke rekonesans entènasyonal pa t ap vini paske Ayiti gen rezon moral sèlman. Mond lan te rasis, esklavajis, ak ipokrit. Li te vle Ayiti montre kapasite pa li. Li te vle prèv ki pa ka fasil efase: fò, lekòl, palè, lame, rekòt, administrasyon. Men listwa montre tou ke yon leta pa ka bati sèlman ak disiplin; li bezwen konsantman, souf, ak patisipasyon pèp la.

## Christophe Nan Memwa Ayiti
Christophe merite yon chapit espesyal paske li reprezante kesyon ki vin apre revolisyon an: kijan pou yon peyi ki soti nan chenn fè lemonn respekte li? Kijan pou defann tèt ou san w pa kraze pwòp pèp ou? Kijan pou bati gwo enstitisyon san bliye rèv peyizan yo pou tè ak lavi lib? Kijan pou sèvi ak senbòl pouvwa san ou pa tounen kopi mèt ou te konbat la?

Lè nou gade Christophe konsa, nou wè entèlijans li ak dram li. Li te youn nan moun ki konprann pi bonè ke Ayiti pa t sèlman bezwen deklare libète; li te bezwen bati prèv libète a nan wòch, lekòl, lame, ak administrasyon. Se yon chapit ki fè liv la pi fò paske li montre revolisyon an pa fini nan Vètyè. Li kontinye nan travay difisil pou fè yon peyi kanpe.
"@

$tocPath = Join-Path $bookDir "TAB_MATYE.md"
$toc = Get-Content -Raw -LiteralPath $tocPath
foreach ($chapter in $chapters) {
    $entry = "{0}. [{1}]({2})" -f $chapter.Number, $chapter.Title, $chapter.File
    if ($toc -notmatch [regex]::Escape($entry)) {
        $toc = $toc.TrimEnd() + "`n" + $entry + "`n"
    }
}
Write-Utf8NoBom -Path $tocPath -Text $toc

$indexPath = Join-Path $bookDir "..\ENDÈKS_LIV_11_GRAN_ISTWA_AYITI.md"
$indexPath = [System.IO.Path]::GetFullPath($indexPath)
$chapterFiles = Get-ChildItem -LiteralPath $bookDir -Filter "chapit_*.md" | Sort-Object Name
$wordCounts = $chapterFiles | ForEach-Object {
    $txt = Get-Content -Raw -LiteralPath $_.FullName
    [pscustomobject]@{ Name = $_.Name; Words = ([regex]::Matches($txt, "\S+")).Count }
}
$stats = [pscustomobject]@{
    Count = $chapterFiles.Count
    Total = ($wordCounts | Measure-Object Words -Sum).Sum
    Min = ($wordCounts | Measure-Object Words -Minimum).Minimum
    Max = ($wordCounts | Measure-Object Words -Maximum).Maximum
    Avg = [math]::Round((($wordCounts | Measure-Object Words -Average).Average), 2)
}

$index = @"
# Endèks Liv 11 - Gran Istwa Ayiti, Kolonizasyon, Rezistans, ak Revolisyon

Liv sa a se yon gwo liv istwa an kreyòl ayisyen sou Ayiti, depi mond Taíno anvan 1492 rive nan kriz ak rezistans jodi a. Li mete aksan sou vyolans sistèm kolonyal Ewopeyen yo, destriksyon pèp endijèn yo, bato nègriye yo, plantasyon esklavajis yo, epi entèlijans politik ak militè pèp ayisyen an nan revolisyon an.

## Katab Liv La

- Katab: `01_korpis/liv/liv_11_gran_istwa_ayiti_kolonizasyon_rezistans_revolisyon/`
- Tab matyè: `01_korpis/liv/liv_11_gran_istwa_ayiti_kolonizasyon_rezistans_revolisyon/TAB_MATYE.md`
- Sous ak nòt: `01_korpis/liv/liv_11_gran_istwa_ayiti_kolonizasyon_rezistans_revolisyon/SOUS_AK_NOT.md`

## Estatistik Verifikasyon

| Mezi | Valè |
|---|---:|
| Chapit | $($stats.Count) |
| Mo total | $($stats.Total.ToString("N0")) |
| Mo pi piti nan yon chapit | $($stats.Min.ToString("N0")) |
| Mo pi gwo nan yon chapit | $($stats.Max.ToString("N0")) |
| Mwayèn mo pa chapit | $($stats.Avg) |

## Gwo Aks Liv La

- Ayiti, Quisqueya, ak mond Taíno anvan 1492.
- Kristòf Kolon, La Navidad, travay fòse, masak, maladi, ak destriksyon enstitisyon endijèn yo.
- Kòmansman esklavaj afriken, bato nègriye, komès triyangilè, plantasyon sik, ak Code Noir.
- Mawonnaj, Mackandal, moun lib koulè yo, kriz koloni a, ak Revolisyon franse a.
- Bwa Kayiman, soulèvman 1791 la, Toussaint Louverture, Dessalines, Christophe, Pétion, ak estrateji lagè endepandans lan.
- Leclerc, Napoléon, Rochambeau, Vètyè, deklarasyon endepandans 1804 la, ak nesans non Ayiti.
- Chapit espesyal sou entèlijans Toussaint Louverture, Mackandal, Dessalines, ak Henri Christophe.
- Dèt endepandans la, okipasyon ameriken an, diktati, Konstitisyon 1987, kriz modèn yo, ak leson istorik Ayiti bay lemonn.

## Chapit Espesyal Lidè Revolisyonè

- Chapit 61: Toussaint Louverture ak entèlijans disiplin.
- Chapit 62: Mackandal ak entèlijans mawonnaj.
- Chapit 63: Dessalines ak entèlijans militè.
- Chapit 64: Dessalines ak entèlijans politik endepandans.
- Chapit 65: Dessalines ak entèlijans leta ak memwa.
- Chapit 66: Christophe ak entèlijans bati peyi.

## Estati

Liv la jenere, chapit yo ranpli, epi pa gen mak travay vid tankou TODO, placeholder, oswa tèks esè ki rete nan chapit yo.
"@
Write-Utf8NoBom -Path $indexPath -Text $index

[pscustomobject]@{
    Added = $chapters.Count
    TotalChapters = $stats.Count
    TotalWords = $stats.Total
    MinWords = $stats.Min
    MaxWords = $stats.Max
    AverageWords = $stats.Avg
    BookDir = $bookDir
}
