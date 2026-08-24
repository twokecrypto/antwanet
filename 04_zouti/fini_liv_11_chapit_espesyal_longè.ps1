$ErrorActionPreference = "Stop"

$bookDir = [System.IO.Path]::GetFullPath((Join-Path $PSScriptRoot "..\01_korpis\liv\liv_11_gran_istwa_ayiti_kolonizasyon_rezistans_revolisyon"))

function Append-Once {
    param([string]$File, [string]$Text)
    $path = Join-Path $bookDir $File
    $current = Get-Content -Raw -LiteralPath $path
    if ($current -notmatch "<!-- CHAPIT_ESPESYAL_FINAL_START -->") {
        $encoding = New-Object System.Text.UTF8Encoding($false)
        [System.IO.File]::WriteAllText($path, ($current.TrimEnd() + "`n`n" + $Text.Trim() + "`n"), $encoding)
    }
}

$final61 = @"
<!-- CHAPIT_ESPESYAL_FINAL_START -->
## Pou Sonje Entèlijans Toussaint
Pou sonje Toussaint byen, fòk nou pa fè l tounen yon foto ki pa bouje. Li te yon moun ki te ap pran desizyon nan mitan dife, ak enfòmasyon ki pa toujou klè, ak alye ki ka vin lènmi demen. Gwo leson li se kapasite pou fè libète antre nan òganizasyon. Li pran yon soulèvman ki te ka rete sèlman nan eksplozyon kòlè, epi li ede l vin yon fòs ki gen lame, lwa, negosyasyon, ak vizyon.

Entèlijans li te nan balans lan: pa fè Lafrans konfyans nèt, men sèvi ak non Lafrans lè sa ka itil; pa fè ekonomi an tonbe, men pa aksepte retou chenn; pa lage zam, men pa kite batay la tounen dezòd san direksyon. Balans sa yo te difisil. Se pou sa nou dwe etidye li pa sèlman kòm ewo, men kòm stratèj ki te fè kalkil nan yon mond kote tout gwo pouvwa yo te vle sèvi ak Saint-Domingue.

Lè elèv li chapit sa a, yo dwe wè Toussaint kòm prèv ke revolisyon mande plis pase bravou. Li mande lekti sitiyasyon, kontwòl emosyon, kapasite pou tande, kapasite pou pini lè sa nesesè, kapasite pou padone lè sa itil, epi kapasite pou kenbe objektif la devan je menm lè chemen an fè wonn. Se kalite entèlijans sa a ki fè non li toujou viv.
"@

$final62 = @"
<!-- CHAPIT_ESPESYAL_FINAL_START -->
## Pou Sonje Entèlijans Mackandal
Mackandal montre gen lidè ki pa bezwen pran kapital pou chanje listwa. Gen moun ki travay anba tè, nan rezo, nan memwa, nan laperèz lènmi an, nan kouraj moun ki poko pare pou parèt. Entèlijans li se entèlijans preparasyon. Li fè moun konprann plantasyon an gen fant, menm lè miray li sanble solid. Li fè kolon yo dekouvri yon verite yo pa t vle admèt: moun yo rele esklav yo gen je, zòrèy, syans, relijyon, mesaj, ak plan.

Se poutèt sa Mackandal merite yon plas espesyal nan liv la. Li pa sèlman yon non ki vini anvan 1791. Li se siy ke revolisyon an gen rasin ki long anpil. Chak mawon, chak moun ki kache manje, chak moun ki pase nouvèl, chak moun ki aprann plant yo, chak moun ki pa bliye lang ak rit Afriken yo, tout moun sa yo ap bati yon bank entèlijans kolektif. Mackandal vin senbòl bank sa a.

Lè elèv yo etidye Mackandal, yo dwe aprann respekte fòm entèlijans ki pa toujou parèt nan achiv ofisyèl. Achiv kolon yo souvan ekri krim kolon yo tankou lòd, epi yo ekri rezistans nwa yo tankou danje. Travay liv la se vire je a: wè nan danje kolon yo te dekri a yon pèp ki ap prepare libète.
"@

$final63 = @"
<!-- CHAPIT_ESPESYAL_FINAL_START -->
## Pou Sonje Entèlijans Militè Dessalines
Entèlijans militè Dessalines lan pa dwe separe ak objektif moral li: pa kite esklavaj retounen. Se objektif sa a ki eksplike poukisa li te refize demi-mezi. Yon jeneral ki ap goumen pou fwontyè ka aksepte yon trete ki kite kèk bagay flou. Yon jeneral ki ap goumen pou lavi moun ki fèk soti anba chenn pa ka kite flou a vin pòt pou ansyen mèt yo. Dessalines te konprann sa ak yon presizyon ki fè l tounen pi gwo achitèk dènye viktwa a.

Li te fè lagè a vin yon matematik tè, tan, manje, moral, ak pè. Li pa t bezwen genyen tout ti batay pou genyen gwo lagè a. Sa ki te enpòtan se te fè Lafrans pèdi kapasite pou kontinye. Chak retrè, chak koupe liy, chak rasanbleman jeneral, chak atak sou moral franse yo te antre nan menm plan an. Lè nou gade Vètyè, nou dwe wè tout preparasyon sa yo dèyè jou final la.

Pou elèv yo, Dessalines montre yon kalite lidèchip ki pa mande pèmisyon pou rele danje a pa non li. Li te wè sa anpil lòt moun te ka pa vle wè: kolonyalis ki pèdi yon batay ka tounen si li jwenn fant. Se poutèt sa li te fè dènye faz revolisyon an vin klè, vit, ak san retou.
"@

$final64 = @"
<!-- CHAPIT_ESPESYAL_FINAL_START -->
## Pou Sonje Entèlijans Politik Dessalines
Entèlijans politik Dessalines lan te nan kapasite pou konprann ke endepandans se pa yon mo bèl sèlman. Endepandans se yon zouti sekirite. Li se yon baryè legal, militè, ak moral kont retou ansyen sistèm nan. Lè li chwazi rupture total ak Lafrans, li pa t ap fè yon jès emosyon sèlman. Li t ap retire baz legal ki te ka pèmèt Lafrans di peyi a toujou pou li.

Non Ayiti a fè pati menm panse sa a. Yon peyi ki chanje non li chanje sant memwa li. Saint-Domingue te pote sant plantasyon, komès sik, ak san moun esklavize yo. Ayiti pote memwa tè a anvan koloni an, epi li pèmèt pèp lib la antre nan yon istwa ki pa kòmanse ak mèt franse yo. Sa se yon zak entelektyèl fò anpil.

Pou elèv yo, chapit sa a dwe montre ke politik pa sèlman eleksyon oswa pòs. Politik se batay pou defini reyalite a. Ki moun ki gen dwa nonmen peyi a? Ki moun ki gen dwa ekri lwa a? Ki moun ki gen dwa di ki krim ki fèt? Dessalines te pran dwa sa yo nan men anpi a epi li mete yo nan men pèp ki te goumen an.
"@

$final65 = @"
<!-- CHAPIT_ESPESYAL_FINAL_START -->
## Pou Sonje Entèlijans Leta Dessalines
Leta Dessalines lan montre kijan viktwa ka ouvri yon lòt batay. Apre drapo leve, kesyon yo pa disparèt. Ki moun ki gen tè? Ki moun ki travay? Ki jan lame a manje? Ki jan peyi a achte zam? Ki jan li evite envazyon? Ki jan li regle konfli ant sòlda, peyizan, ofisye, ak ansyen gwoup sosyal yo? Dessalines te eseye reponn kesyon sa yo pandan lemonn t ap gade Ayiti tankou yon menas.

Se la entèlijans li vin grav. Li te konnen yon peyi ki pa òganize ka pèdi libète li. Men li te tou nan mitan yon pèp ki te bouke ak fòse travay. Tansyon sa a pa gen repons fasil. Analize Dessalines mande pou nou kenbe toude verite yo: li te bezwen pwoteje peyi a, epi pèp la te bezwen santi libète a nan lavi chak jou. Lè youn manje lòt, kriz parèt.

Pou kòpis la, leson an klè: fondasyon leta ayisyen an fèt anba presyon ekstèn ak doulè entèn. Dessalines pa t yon senp chèf ki bay lòd; li te premye moun ki oblije fè libète tounen administrasyon. Sa fè eritaj li gwo, difisil, epi endispansab.
"@

$final66 = @"
<!-- CHAPIT_ESPESYAL_FINAL_START -->
## Pou Sonje Entèlijans Christophe
Christophe montre entèlijans konstriksyon. Li te konprann ke yon peyi ki soti nan esklavaj bezwen plis pase viktwa militè pou fè lemonn respekte li. Li bezwen siy ki rete: fò, lekòl, administrasyon, wout, palè, depo, ak prèv teknik. Citadelle la se pa sèlman yon miray; li se yon deklarasyon ki di Ayiti pare pou defann tèt li epi li kapab bati gran bagay.

Men Christophe montre tou danje entèlijans ki vin twò sevè. Lè òganizasyon pa tande souf pèp la, li ka fè moun santi yo ap pote yon lòt chay. Se poutèt sa li dwe etidye ak balans. Li te gen vizyon, men vizyon an te mande anpil sakrifis. Li te gen disiplin, men disiplin lan te ka vin lou. Li te vle diyite pou peyi a, men diyite leta dwe toujou mache ak diyite moun ki ladan l.

Pou elèv yo, Christophe se yon pòt pou konprann peryòd apre endepandans lan. Revolisyon an te genyen lagè a, men li te dwe genyen lapè a tou. Bati lapè, defans, edikasyon, ak ekonomi apre yon krim tankou esklavaj se yon travay jeyan. Christophe se youn nan lidè ki te pran travay sa a oserye, menm lè metòd li yo rete ouvè pou kritik.
"@

Append-Once "chapit_61_toussaint_louverture_ak_entelijans_disiplin.md" $final61
Append-Once "chapit_62_mackandal_ak_entelijans_mawonaj.md" $final62
Append-Once "chapit_63_dessalines_ak_entelijans_milite.md" $final63
Append-Once "chapit_64_dessalines_ak_entelijans_politik_endepandans.md" $final64
Append-Once "chapit_65_dessalines_ak_entelijans_leta_memwa.md" $final65
Append-Once "chapit_66_christophe_ak_entelijans_bati_peyi.md" $final66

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

$indexPath = [System.IO.Path]::GetFullPath((Join-Path $bookDir "..\ENDÈKS_LIV_11_GRAN_ISTWA_AYITI.md"))
$index = Get-Content -Raw -LiteralPath $indexPath
$index = [regex]::Replace($index, "\| Chapit \| [0-9,]+ \|", "| Chapit | $($stats.Count) |")
$index = [regex]::Replace($index, "\| Mo total \| [0-9,]+ \|", "| Mo total | $($stats.Total.ToString("N0")) |")
$index = [regex]::Replace($index, "\| Mo pi piti nan yon chapit \| [0-9,]+ \|", "| Mo pi piti nan yon chapit | $($stats.Min.ToString("N0")) |")
$index = [regex]::Replace($index, "\| Mo pi gwo nan yon chapit \| [0-9,]+ \|", "| Mo pi gwo nan yon chapit | $($stats.Max.ToString("N0")) |")
$index = [regex]::Replace($index, "\| Mwayèn mo pa chapit \| [0-9.]+ \|", "| Mwayèn mo pa chapit | $($stats.Avg) |")
$encoding = New-Object System.Text.UTF8Encoding($false)
[System.IO.File]::WriteAllText($indexPath, $index, $encoding)

[pscustomobject]@{
    Chapters = $stats.Count
    TotalWords = $stats.Total
    MinWords = $stats.Min
    MaxWords = $stats.Max
    AverageWords = $stats.Avg
}
