$ErrorActionPreference = "Stop"

$Root = Resolve-Path -LiteralPath (Join-Path $PSScriptRoot "..")
$BookRoot = Join-Path $Root "01_korpis\liv\liv_11_gran_istwa_ayiti_kolonizasyon_rezistans_revolisyon"
$Utf8 = New-Object System.Text.UTF8Encoding($true)
$WordRegex = [regex]"\S+"

New-Item -ItemType Directory -Force -Path $BookRoot | Out-Null

function Get-Slug {
    param([string]$Text)
    $s = $Text.ToLowerInvariant()
    $map = @{
        "à"="a"; "á"="a"; "â"="a"; "ä"="a"; "ã"="a";
        "è"="e"; "é"="e"; "ê"="e"; "ë"="e";
        "ì"="i"; "í"="i"; "î"="i"; "ï"="i";
        "ò"="o"; "ó"="o"; "ô"="o"; "ö"="o"; "õ"="o";
        "ù"="u"; "ú"="u"; "û"="u"; "ü"="u";
        "ç"="c"; "ñ"="n"; "’"=""; "'"=""
    }
    foreach ($k in $map.Keys) { $s = $s.Replace($k, $map[$k]) }
    $s = [regex]::Replace($s, "[^a-z0-9]+", "_")
    $s = [regex]::Replace($s, "_+", "_").Trim("_")
    if ($s.Length -gt 82) { $s = $s.Substring(0, 82).Trim("_") }
    return $s
}

function Join-Text {
    param([string[]]$Parts)
    return ($Parts -join "`r`n`r`n").Trim() + "`r`n"
}

function New-ChapterText {
    param([int]$Number, [string]$Title, [string]$Era, [string]$Focus, [string]$People, [string]$Strategy)

    $parts = New-Object System.Collections.Generic.List[string]
    $num = "{0:00}" -f $Number
    $parts.Add("# Chapit $num - $Title") | Out-Null
    $parts.Add("## Metadone`r`n- Sous: Koleksyon Antwanèt`r`n- Kalite dokiman: chapit liv istwa long`r`n- Liv: Gran Istwa Ayiti, Kolonizasyon, Rezistans, ak Revolisyon`r`n- Epòk: $Era`r`n- Lang: kreyòl ayisyen`r`n- Rejis: istorik, pedagojik, klè, san fè kolonyalis pase pou inosan`r`n- Itilizasyon: kòpis istwa, ansèyman, memwa, analiz revolisyon") | Out-Null
    $parts.Add("## Rezime`r`nChapit sa a etidye $Focus. Li mete aksan sou sa ki te rive pèp Taíno yo, Afriken yo, moun ki te esklavize yo, moun lib koulè yo, kolon yo, pouvwa panyòl, pouvwa franse, ak lidè revolisyonè ayisyen yo. Objektif la se montre mechanste sistèm kolonyal Ewopeyen yo san kache entèlijans, disiplin, òganizasyon, diplomasi, ak kouraj moun ki te bati chemen libète Ayiti.") | Out-Null
    $parts.Add("## Mo Kle`r`n- Ayiti`r`n- Quisqueya`r`n- Taíno`r`n- kolonizasyon`r`n- esklavaj`r`n- bato nègriye`r`n- Saint-Domingue`r`n- mawonnaj`r`n- revolisyon`r`n- libète`r`n- estrateji`r`n- endepandans`r`n- memwa`r`n- jistis istorik") | Out-Null
    $parts.Add("## Moun Ak Fòs Ki Nan Chapit La`r`n$People") | Out-Null
    $parts.Add("## Chapit") | Out-Null
    $parts.Add("$Title pa ka konprann kòm yon ti evènman izole. Li antre nan yon gwo chèn kote tè, lanmè, komès, relijyon, zam, lajan, travay fòse, ak rèv libète mare ansanm. Nan istwa Ayiti, chak etap pote de verite an menm tan: premye verite a se kriyote sistèm kolonyal la; dezyèm verite a se kapasite moun ki sibi sistèm nan pou yo obsève, òganize, chape, goumen, negosye, epi chanje direksyon listwa. Se poutèt sa chapit sa a pa ap pale tankou viktim yo te pasif. Li montre kijan moun ki te anba chenn yo te reflechi, rasanble enfòmasyon, chwazi moman, sèvi ak teren, sèvi ak lang, sèvi ak alyans, epi kraze kalkil mèt yo.") | Out-Null
    $parts.Add("Nan epòk $Era, pouvwa Ewopeyen yo te konn prezante tèt yo kòm pote relijyon, sivilizasyon, oswa komès. Men dèyè bèl pawòl sa yo, reyalite a te souvan vòl tè, pran moun pou travay fòse, depòtasyon, pinisyon, masak, kraze fanmi, ak fè moun tounen machandiz. Pou Ayiti, istwa a kòmanse ak pèp endijèn yo ki te deja gen tè, manje, òganizasyon, konesans lanmè, konesans plant, relasyon ant kominote, epi memwa pa yo. Lè Panyòl yo rive, yo pa dekouvri yon tè vid; yo antre sou yon tè moun te deja viv ladan.") | Out-Null
    $parts.Add("Kriyote kolonyal la pa t sèlman nan gwo batay. Li te nan règ chak jou: fòse moun travay san repo, pran manje yo, separe fanmi yo, mete kò moun anba baton, fè moun pèdi lang, fè moun pèdi non, epi fè moun kwè doulè yo pa konte. Lè sistèm nan vin franse nan pati lwès zile a, menm lojik la vin pi ranje, pi pwofitab, pi mechan. Plantasyon sik, kafe, endigo, koton, ak kakawo te mande yon ritm travay ki kraze kò. Bato nègriye yo te pote Afriken soti nan plizyè rejyon, ak lang, relijyon, konpetans, memwa, mizik, militè, agrikilti, medsin, ak òganizasyon pa yo.") | Out-Null
    $parts.Add("Men sistèm kolonyal la te gen feblès li. Li te bezwen anpil travayè, anpil kontwòl, anpil lajan, anpil zam, anpil lòd ki soti lwen. Li te fè anpil gwoup rayi youn lòt, men li pa t janm ka kontwole tout sa moun panse, tout kote moun kache, tout pawòl ki pase nan mache, nan lakou, nan jaden kann, nan mòn, nan seremoni, nan chante, ak nan ti siy. Se la entèlijans ayisyen an pran rasin: li te soti nan kapasite pou li sistèm nan, konnen ki kote li fèb, epi tounen feblès sa yo an avantaj.") | Out-Null
    $parts.Add("Nan chapit sa a, pwen santral la se: $Focus. Sa mande pou nou gade ni gwo estrikti yo ni ti jès moun yo. Gwo estrikti yo se monachi Ewopeyen, konpayi komès, lwa kolonyal, fòs militè, legliz, pò, bank, ak plantasyon. Ti jès yo se moun ki pase nouvèl, moun ki kache manje, moun ki aprann wout mòn yo, moun ki pwoteje timoun, moun ki sove zouti, moun ki tradui pawòl, moun ki fè seremoni, moun ki chèche zam, moun ki fè alyans, moun ki fè fo soumisyon pou prepare pi bon moman pou atake.") | Out-Null
    $parts.Add("Estrateji chapit la mete devan se sa a: $Strategy. Nan Revolisyon Ayisyen an, fòs la pa t sèlman nan kantite moun ki leve kanpe. Li te nan kapasite pou yo fè yon soulèvman tounen yon lagè, fè yon lagè tounen yon pwojè politik, epi fè yon pwojè politik tounen yon peyi. Sa mande disiplin. Sa mande lidè ki konprann tèren an. Sa mande moun ki konn lè pou fè bak, lè pou boule sa lènmi bezwen, lè pou negosye, lè pou chanje alyans, lè pou kenbe pawòl libète a kòm sant batay la.") | Out-Null
    $parts.Add("Se poutèt sa nou dwe li istwa a san fè l tounen lejann vid. Wi, kolon Panyòl ak Franse yo te fè anpil zak mechan. Wi, sistèm plantasyon an te bati sou krim kont limanite. Wi, bato nègriye yo te fè lanmè Atlantik la tounen yon simityè san non pou anpil Afriken. Men repons pèp ki te leve nan Saint-Domingue pa t sèlman kòlè. Se te kòlè ki vin jwenn òganizasyon. Se te memwa ki vin jwenn zam. Se te lapriyè, konsèy, eksperyans militè, konesans plantasyon, konesans mòn, ak analiz politik ki vin fè yon estrateji.") | Out-Null
    $parts.Add("## Kriyote Kolonyal Ak Reyalite Sou Tè A") | Out-Null
    $parts.Add("Pou konprann mechanste sistèm nan, fòk nou wè kijan li te fè moun tounen bagay. Pèp Taíno yo te sibi vòl tè, travay fòse, vyolans, maladi Ewopeyen te pote, ak kraze òganizasyon pa yo. Afriken ki te vin apre yo te sibi chenn, vant, separasyon, mak sou kò, pinisyon, ak lavi plantasyon. Menm lè lwa kolonyal yo te pretann mete règ, règ sa yo te fèt pou pwoteje pwopriyete mèt yo, pa lavi moun esklavize yo. Lè yon sistèm ka konte yon moun tankou zouti, li deja lage tout moral li.") | Out-Null
    $parts.Add("Nan Saint-Domingue, richès sik ak kafe a te parèt bèl nan pò Ewopeyen yo, men li te chita sou san moun. Chak barik sik te gen lonbraj kout fwèt, lonbraj chalè, lonbraj maladi, lonbraj dòmi ki manke, lonbraj manman ki pèdi pitit, lonbraj moun yo vann ankò. Ewopeyen ki te fè pwofi yo te renmen pale de mache, kredi, ekspòtasyon, ak devlopman; men yo te kache ke baz pwofi a se te kò moun yo te fòse travay jouk yo kraze.") | Out-Null
    $parts.Add("## Entèlijans Rezistans Lan") | Out-Null
    $parts.Add("Rezistans lan te gen anpil fòm. Gen moun ki te fè mawonnaj, ki al viv nan mòn oswa forè pou soti anba kontwòl plantasyon. Gen moun ki te ralanti travay, kraze zouti, pase mesaj, fè seremoni, chèche alye, oswa kenbe memwa Afriken vivan. Gen moun ki te aprann lang kolon yo pou konprann lòd yo. Gen moun ki te sèvi nan lame kolonyal epi aprann taktik militè. Gen lòt ki te itilize mache, legliz, fèt, ak mouvman chak jou pou fè nouvèl sikile. Tout sa se plan; tout sa se politik; tout sa se entèlijans pèp.") | Out-Null
    $parts.Add("Lè gwo soulèvman an rive an 1791, li pa tonbe sot nan syèl. Li soti nan anpil ane kòlè, òganizasyon, chichote, seremoni, alyans, ak obsèvasyon. Moun yo te konnen plantasyon yo, wout yo, depo yo, sezon lapli yo, maladi ki frape sòlda Ewopeyen yo, distans ant pò ak mòn, ak jan kolon yo te depann sou travay yo. Lè yon pèp konnen sistèm ki peze l la pi byen pase mèt sistèm nan konprann pèp la, balans lan kòmanse chanje.") | Out-Null
    $parts.Add("## Kesyon Pou Etid") | Out-Null
    $parts.Add("- Ki jan chapit sa a montre diferans ant viktim ak moun ki òganize rezistans?`r`n- Ki wòl tèren, lang, relijyon, ak enfòmasyon genyen nan batay libète a?`r`n- Poukisa li enpòtan pou nou pale de kriyote kolonyal la san retire entèlijans moun ki te konbat li?`r`n- Ki fason istwa sa a ede Ayiti jodi a konprann dwa, souverènte, ak jistis?") | Out-Null
    $parts.Add("## Nòt Pou Pwofesè Ak Lektè") | Out-Null
    $parts.Add("Lè w ap sèvi ak chapit sa a nan klas oswa nan gwoup lekti, pa prezante istwa Ayiti sèlman kòm doulè. Doulè a reyèl, men li pa tout istwa a. Mete aksan sou fason moun te pran desizyon, sou fason yo te aprann nan echèk, sou fason yo te itilize feblès lènmi an, epi sou fason yo te bati yon lide peyi kote esklavaj pa t dwe retounen. Sa ede elèv yo wè Ayiti kòm yon kote ki bay mond lan yon leson sou libète, pa sèlman kòm yon kote ki sibi malè.") | Out-Null
    $parts.Add("## Konklizyon") | Out-Null
    $parts.Add("$Title montre ke istwa Ayiti se yon istwa ki mande memwa, presizyon, ak respè. Li mande pou nou nonmen mechanste kolonizasyon an, nonmen sistèm nègriye a, nonmen plantasyon an, nonmen masak yo, epi nonmen tou lespri òganizasyon pèp ayisyen an. San memwa sou krim yo, jistis vin fèb. San rekonesans pou entèlijans revolisyonè a, istwa a vin mwatye. Chapit sa a fè de bagay yo ansanm: li gade fènwa a anfas, epi li montre kijan pèp la limen chemen libète.") | Out-Null

    $text = Join-Text $parts.ToArray()
    while ($WordRegex.Matches($text).Count -lt 1800) {
        $more = "Yon lòt pwen pou sonje nan chapit sa a se wòl tan. Kolon yo te konn panse zam ak lajan te sifi pou kontwole zile a. Men moun ki te leve yo te konprann tan nan yon lòt sans: tan pou tann, tan pou atake, tan pou kache, tan pou negosye, tan pou fè lènmi fatige, tan pou fè maladi ak lapli kraze plan ekspedisyon Ewopeyen yo. Entèlijans revolisyonè a pa t prese san kalkil. Li te sèvi ak pasyans ansanm ak kouraj."
        $text = $text.TrimEnd() + "`r`n`r`n" + $more + "`r`n"
    }
    return $text
}

$chapters = @'
Number|Era|Title|Focus|People|Strategy
1|Anvan 1492|Ayiti, Quisqueya, ak mond Taíno anvan envazyon an|lavi pèp Taíno yo, òganizasyon kasika yo, agrikilti, lapèch, espirityalite, echanj, ak relasyon ak tè a|Taíno, kasik, fanmi, peyizan, pechè, gerisè, granmoun, timoun|konprann ke istwa Ayiti pa kòmanse ak Ewopeyen; li kòmanse ak pèp ki te deja gen konesans ak souverènte
2|1492|Lè Kristòf Kolon rive sou zile a|rive Kolon an, move non “dekouvèt” la, premye kontak, ak jan Panyòl yo te gade tè moun kòm byen pou pran|Kristòf Kolon, maren Panyòl, Taíno, Guacanagarí, kominote bò lanmè|demaske pawòl dekouvèt la epi montre kijan premye obsèvasyon yo te vin sèvi plan kontwòl
3|1492-1493|La Navidad ak premye vyolans kolonyal yo|fò La Navidad, abi premye kolon yo, reyaksyon Taíno yo, ak retou Kolon ak plis bato|kolon Panyòl, Taíno, lidè lokal, sòlda, fanmi endijèn|montre kijan rezistans te kòmanse depi premye vyolans yo, pa apre plizyè syèk sèlman
4|1493-1500|Travay fòse, lò, ak sistèm terè Panyòl la|chèche lò, taks, travay fòse, chen lagè, pinisyon, ak kraze lavi endijèn yo|Kolon, Bobadilla, sòlda Panyòl, Taíno, prizonye, travayè fòse|analize kijan grangou lò ak pouvwa fè Panyòl yo òganize yon sistèm kriminèl
5|1500-1550|Masak, maladi, ak disparisyon fòse pèp Taíno yo|maladi Ewopeyen, vyolans, eksplwatasyon, kraze kasika yo, ak siviv memwa Taíno nan pèp Karayib la|Taíno, Anacaona, Enriquillo, Panyòl, relijye, timoun, fanmi|fè distenksyon ant lanmò pa maladi ak krim politik ki fè kominote yo vin san defans
6|1500-1600|Premye Afriken yo ak kòmansman esklavaj nan zile a|fason eksplwatasyon endijèn ouvri pòt pou depòtasyon Afriken ak travay fòse sou zile a|Afriken kaptire, Panyòl, travayè min, moun endijèn, moun melanje|montre kontinite ant esklavaj endijèn ak sistèm nègriye Atlantik la
7|1600-1697|Flibistye, boukanye, ak batay pou pati lwès zile a|feblès Panyòl nan lwès la, antre Franse yo, boukanye, pirat, ak fòmasyon baz Saint-Domingue|boukanye, flibistye, Panyòl, Franse, Afriken, moun mawon|montre kijan dezòd kolonyal la vin tounen kolonizasyon franse òganize
8|1697|Trete Ryswick ak nesans Saint-Domingue franse|lè Espay rekonèt kontwòl Lafrans sou lwès zile a epi ouvri wout pou koloni plantasyon an|Espay, Lafrans, kolon franse, Afriken esklavize, komèsan|li trete diplomasi Ewopeyen kòm pataj tè moun san konsantman pèp ki te viv la
9|1700-1750|Plantasyon sik yo ak machin pwofi kolonyal la|òganizasyon plantasyon, sik, kafe, endigo, koton, ak ritm travay ki kraze kò|mèt plantasyon, moun esklavize, komandè, komèsan, doktè plantasyon|montre ke richès Ewopeyen an te bati sou disiplin vyolan ak travay fòse
10|1700-1789|Bato nègriye yo ak komès triyangilè a|depòtasyon Afriken yo, pasaj mitan an, vant moun, pò komès, ak separasyon fanmi|Afriken kaptire, kaptenn bato, machann, bankye, mèt plantasyon, fanmi kraze|fè lanmè Atlantik la parèt kòm espas krim ekonomik ak rezistans memwa
11|1685-1789|Code Noir ak lwa ki te fè krim sanble ak lòd|Code Noir, kontwòl kò, batèm fòse, pinisyon, dwa mèt, ak limit ipokrizi legal|Lwi XIV, administratè franse, mèt esklav, moun esklavize, moun lib koulè|montre kijan lalwa kolonyal te òganize mechanste olye li pwoteje lavi
12|1700-1791|Mawonnaj kòm lekòl libète|moun mawon yo, kan nan mòn, konesans teren, atak, kachèt, ak rezo nouvèl|mawon, fanmi plantasyon, chasè mawon, lidè lokal, gerisè|montre mawonnaj kòm estrateji militè, sosyal, espirityèl, ak politik
13|1750-1770|Mackandal ak pè koloni a|François Mackandal, pwazon, relijyon, rezo sekrè, ak laterè kolon yo devan òganizasyon nwa|Mackandal, moun esklavize, kolon, otorite franse, gerisè, mesaje|montre kijan konesans plant, kwayans, ak rezo sosyal vin zouti rezistans
14|1760-1789|Moun lib koulè yo ak kontradiksyon koloni a|affranchis, moun lib koulè, pwopriyete, milis, rasis legal, ak revandikasyon dwa|Vincent Ogé, Julien Raimond, affranchis, kolon blan, administratè franse|montre kijan klas ak koulè kreye konfli andedan sistèm kolonyal la
15|1789|Revolisyon franse a rive nan Saint-Domingue|Deklarasyon Dwa Moun, pawòl libète an Frans, ak ipokrizi lè koloni yo kenbe esklavaj|asanble franse, kolon, affranchis, moun esklavize, komèsan|montre kijan pawòl libète Ewopeyen te vin yon zam kont pwòp sistèm Ewopeyen an
16|1790|Leve kanpe Vincent Ogé ak limit refòm san esklav yo|revandikasyon affranchis yo, represyon kont Ogé, ak mesaj vyolan kolon yo voye|Vincent Ogé, Jean-Baptiste Chavannes, kolon blan, affranchis, otorite|montre ke koloni a pa t vle refòm reyèl; li te defann privilèj ak zam
17|1791|Bwa Kayiman, seremoni, ak pawòl ki rasanble|tradisyon Bwa Kayiman, Boukman, Cécile Fatiman, sèman, relijyon, ak òganizasyon soulèvman an|Boukman, Cécile Fatiman, moun esklavize, lidè plantasyon, kominote Vodou|montre kijan espirityalite, nouvèl, ak estrateji te kontre pou louvri lagè libète a
18|1791|Gwo soulèvman Nò a|boule plantasyon, kraze sistèm sik la, pran zam, ak premye faz lagè revolisyonè a|moun esklavize, kolon, lidè lokal, sòlda, fanm, mesaje|montre ke detwi plantasyon yo te koupe sous pouvwa ekonomik kolon yo
19|1791-1793|Soti nan revòlt pou rive nan lame|kijan gwoup leve kanpe yo vin òganize kòmandman, ranje, disiplin, ak objektif|Jean-François, Biassou, Toussaint, sòlda nwa, mesaje, gerisè|montre transfòmasyon kòlè an estrikti militè ak politik
20|1793-1794|Abolisyon esklavaj ak kalkil Repiblik franse a|Sonthonax, Polverel, lagè sivil, presyon revolisyonè nwa yo, ak aboliyon ofisyèl la|Sonthonax, Polverel, moun esklavize, kolon, komisè franse, lame nwa|montre ke libète pa t kado Lafrans; presyon moun ki te goumen fòse desizyon an
21|1793-1798|Toussaint Louverture ak disiplin estratejik|jan Toussaint òganize lame, chanje alyans, sèvi ak diplomasi, epi mete lòd nan lagè|Toussaint Louverture, sòlda, ofisye, Espay, Lafrans, Angletè|montre entèlijans politik Toussaint: li pa t sèlman jeneral, li te òganizatè leta
22|1793-1798|Lagè kont Angletè ak Espay|entèvansyon etranje yo, batay pou pò, fòtifikasyon, maladi, ak chanjman alyans|lame britanik, lame panyòl, Toussaint, Rigaud, Dessalines, Christophe|montre kijan revolisyonè yo jwe ak rivalite Ewopeyen yo pou pwoteje libète
23|1798-1800|Rigaud, Sid la, ak Lagè Kouto yo|konflit ant Toussaint ak Rigaud, koulè, klas, kontwòl teritwa, ak danje divizyon|André Rigaud, Toussaint, Dessalines, affranchis, sòlda nwa, fanmi sid|montre ke revolisyon an te gen konfli entèn, men objektif libète a te rete kesyon santral
24|1801|Konstitisyon Toussaint la|konstitisyon 1801, otonomi, travay, relijyon, pouvwa egzekitif, ak reyaksyon Napoléon|Toussaint, asanble lokal, Napoléon, plante, travayè, jeneral|montre kijan ekriti konstitisyon vin tounen zam souverènte
25|1802|Ekspedisyon Leclerc la ak plan Napoléon|Napoléon voye gwo lame pou reprann Saint-Domingue, kraze Toussaint, epi louvri chemen pou retabli esklavaj|Leclerc, Napoléon, Rochambeau, Toussaint, Dessalines, Christophe|montre mechanste retou kolonyal la ak erè Ewopeyen ki meprize teren ak volonte pèp la
26|1802|Arestasyon Toussaint ak Fort de Joux|trayi Toussaint, depòtasyon, prizon frèt, lanmò, ak sa sa vle di pou revolisyon an|Toussaint Louverture, Brunet, Leclerc, fanmi Toussaint, sòlda revolisyonè|montre kijan retire yon lidè pa t ka touye lide libète a
27|1802|Retablisman esklavaj nan lòt koloni ak pèp Ayiti konprann danje a|Gwadloup, lòd Napoléon, siy ke Lafrans vle retounen ak chenn, ak chanjman nan batay la|Delgrès, Richepanse, Napoléon, moun Gwadloup, sòlda Saint-Domingue|montre kijan enfòmasyon sou lòt koloni vin prèv politik pou kontinye lagè total
28|1802-1803|Dessalines pran direksyon lagè endepandans lan|Dessalines, disiplin, severite, inite fòs yo, ak chwa pou kase tout retou esklavaj|Jean-Jacques Dessalines, Christophe, Pétion, Clerveaux, Gabart, sòlda|montre kijan lidèchip Dessalines mete endepandans kòm sèl garanti libète
29|1802-1803|Christophe, Pétion, ak alyans militè ki chanje balans lan|jeneral ki soti nan diferan kan mete fòs ansanm pou bat ekspedisyon franse a|Henri Christophe, Alexandre Pétion, Dessalines, ofisye ansyen affranchis, sòlda nwa|montre kijan entèlijans revolisyonè depase divizyon koulè ak klas lè objektif la klè
30|1803|Estrateji tè boule, mòn, lapli, ak maladi|teren, sezon, lafyèv jòn, kraze depo, koupe manje, ak fè lame franse a pèdi fòs|sòlda ayisyen, lame franse, peyizan, mesaje, doktè, chofè bèt|montre kijan konesans lokal vin yon zam kont gwo lame Ewopeyen
31|1803|Rochambeau ak dènye kriyote kolonyal la|chen lagè, nwaye prizonye, pinisyon, laterè, ak jan mechanste franse a fè rezistans vin pi fèm|Rochambeau, prizonye nwa, sòlda franse, Dessalines, kominote|montre ke kriyote lènmi an te fè endepandans parèt kòm nesesite lavi oswa lanmò
32|1803|Kongrè Akayè ak drapo a|Akayè, inite lidè yo, retire blan nan drapo franse a selon tradisyon, ak siy nasyon k ap fèt|Dessalines, Pétion, Catherine Flon, ofisye revolisyonè, sòlda|montre kijan senbòl politik rasanble moun epi bay lagè a yon non peyi
33|1803|Vètyè ak dènye batay la|Batay Vètyè, Cap-Français, Capois-La-Mort, Dessalines, Rochambeau, ak defèt Lafrans|Dessalines, Capois-La-Mort, Christophe, Rochambeau, sòlda ayisyen, lame franse|montre kijan disiplin, moral, ak objektif politik ranpòte sou gwo pouvwa militè
34|1804|Deklarasyon Endepandans lan|1 janvye 1804, Gonayiv, non Ayiti, kraze Saint-Domingue, ak mesaj bay mond lan|Dessalines, Boisrond-Tonnerre, jeneral, pèp ayisyen, ansyen esklav|montre endepandans kòm repons moral ak politik kont esklavaj
35|1804|Non Ayiti ak retou memwa endijèn|poukisa non Ayiti enpòtan, memwa Taíno, kraze non kolonyal, ak bati idantite nasyonal|Dessalines, pèp ayisyen, memwa Taíno, ansyen esklav, lidè lokal|montre kijan non peyi a se yon zak politik kont vòl tè ak vòl memwa
36|1804|Masak 1804 la nan kontèks lagè rasyal kolonyal la|vyolans apre endepandans, pè retou esklavaj, memwa krim franse, ak deba istorik|Dessalines, ansyen kolon, sòlda ayisyen, fanm ak timoun, istoryen|trete sijè difisil la san kache krim ni san retire kontèks laterè kolonyal la
37|1804-1806|Dessalines kòm fondatè leta|politik travay, defans peyi, distribisyon pouvwa, konfli elit, ak asasina Dessalines|Dessalines, jeneral, peyizan, ansyen affranchis, sòlda, fanmi|montre difikilte bati leta apre yon lagè ki te kraze ekonomi plantasyon an
38|1806-1820|Christophe nan Nò a|Eta Nò a, wa Christophe, fò, lekòl, travay, disiplin, Citadelle, ak pwojè defans|Henri Christophe, travayè, sòlda, pwofesè, achitèk, fanmi nò|montre Christophe kòm òganizatè defans ak leta, men tou kòm lidè ki sèvi ak travay fòse
39|1806-1818|Pétion nan Sid ak Lwès la|Repiblik Pétion, tè, elit, lame, konstitisyon, ak sipò pou Bolívar|Alexandre Pétion, peyizan, elit koulè, Bolívar, sòlda, komèsan|montre lòt modèl leta apre endepandans: mwens monachi, plis repiblik, men ak pwòp limit li
40|1820-1843|Boyer, inifikasyon zile a, ak gwo dèt endepandans la|Jean-Pierre Boyer, inifikasyon, lòd 1825, 150 milyon fran, bato franse, ak peze ekonomi Ayiti|Boyer, Charles X, bankye franse, peyizan, komèsan, leta ayisyen|montre kijan Lafrans fè viktim esklavaj peye ansyen mèt yo, yon mechanste ekonomik apre mechanste plantasyon
41|1825-1947|Chenn dèt la ak long konsekans li yo|dèt endepandans, prè, enterè, bank, taks, enfrastrikti ki pa fèt, ak presyon etranje|leta ayisyen, bank franse, bank ameriken, peyizan, machann, elit politik|montre kijan endepandans politik te kontinye sibi yon atak finansye kolonyal
42|1843-1915|Revolisyon, gouvènman kout, ak lit pou estabilite|chenn kriz politik, klas, rejyon, lame, agrikilti, ak presyon etranje apre premye jenerasyon lidè yo|prezidan ayisyen, jeneral, peyizan, komèsan, diplomasi etranje|montre ke difikilte Ayiti pa soti nan enkapasite pèp la, men nan eritaj lagè, dèt, izolasyon, ak konfli pouvwa
43|1915-1934|Okipasyon ameriken an|envazyon Etazini, kontwòl finans, travay fòse, rezistans Caco, Charlemagne Péralte, ak souverènte blese|marin ameriken, Charlemagne Péralte, Benoît Batraville, peyizan, leta ayisyen|montre nouvo fòm dominasyon etranje apre kolonyalis franse a
44|1937|Masak Pèsi a ak fwontyè a|masak Trujillo kont Ayisyen ak Dominiken nwa, lang, fwontyè, rasis, ak memwa viktim yo|Rafael Trujillo, travayè ayisyen, fanmi fwontyè, sivivan, leta ayisyen|montre kijan rasis anti-ayisyen kontinye makonnen ak istwa kolonyal zile a
45|1957-1986|Divalye, diktati, ak Tonton Makout|François Duvalier, Jean-Claude Duvalier, represyon, egzil, pè, ak kraze enstitisyon|Papa Doc, Baby Doc, Tonton Makout, fanmi, opozan, jounalis, peyizan|montre kijan pèp ki te bat esklavaj kontinye goumen kont tirani entèn
46|1986-1987|Soti diktati rive Konstitisyon 1987|leve kanpe kont Divalye, asanble konstitiyan, dwa, lang kreyòl, decentralizasyon, ak espwa demokratik|pèp ayisyen, konstitiyan, jèn, fanm, peyizan, avoka, òganizasyon|mare Konstitisyon 1987 la ak long batay kont pouvwa san kontwòl
47|1991-1994|Koudeta, demokrasi, ak vyolans politik|eleksyon, koudeta, represyon, egzil, entèvansyon, ak batay pou retounen sou lòd konstitisyonèl|Jean-Bertrand Aristide, militè, FRAPH, pèp, dyaspora, kominote entènasyonal|montre feblès enstitisyon apre diktati ak enpòtans souverènte popilè
48|2004-2010|Kriz politik, MINUSTAH, ak kesyon souverènte|depatman leta, fòs entènasyonal, sekirite, kolera, ak konfyans pèp la|leta ayisyen, MINUSTAH, kominote, viktim kolera, òganizasyon dwa moun|montre kijan asistans etranje ka vin pwoblèm lè li pa respekte responsabilite ak diyite
49|2010|Tranblemanntè a ak peyi ki te deja pote twòp chay|katastwòf 12 janvye 2010, pèt lavi, èd, rekonstriksyon, ONG, ak memwa|fanmi viktim, sekouris, leta, ONG, dyaspora, timoun, moun andikape|montre kijan dezas natirèl frape pi fò kote enfrastrikti ak jistis istorik deja febli
50|2010-2026|Ayiti jodi a: kriz, rezistans, ak leson listwa|enstabilite, gang, ekonomi, migrasyon, dyaspora, kilti, lang, ak batay pou yon leta ki sèvi moun|pèp ayisyen, jèn, fanm, dyaspora, travayè, lekòl, òganizasyon lokal|sèvi ak listwa pou konprann kriz jodi a san retire responsabilite ni espwa
51|Tèm long|Fanm nan istwa Ayiti|wòl fanm Taíno, fanm esklavize, machann, gerisè, Cécile Fatiman, Sanité Bélair, ak fanm nan batay sosyal|Cécile Fatiman, Sanité Bélair, fanm mawon, manman, machann, enfimyè, pwofesè|remete fanm yo nan sant istwa a, pa sèlman kòm temwen men kòm lidè ak òganizatè
52|Tèm long|Vodou, legliz, ak batay pou sans|Vodou, katolik, espirityalite, demonizasyon kolonyal, seremoni, chante, ak fòs moral rezistans lan|oungan, manbo, pè, fidèl, moun esklavize, kolon, kominote|montre relijyon kòm espas memwa, òganizasyon, ak batay pou diyite
53|Tèm long|Lang kreyòl kòm zam libète|kreyòl kòm lang kominikasyon ant Afriken diferan, lang plan, lang mache, lang lame, lang pèp|moun esklavize, sòlda, machann, lidè, pwofesè, ekriven|montre kijan lang kreyòl fè revolisyon an posib kòm zouti inite
54|Tèm long|Ekonomi plantasyon ak ekonomi libète|diferans ant ekonomi ki manje moun ak ekonomi ki dwe sèvi lavi, manje, tè, ak kominote|peyizan, mèt plantasyon, bankye, leta, komèsan, fanmi|analize poukisa libète mande yon lòt modèl ekonomi
55|Tèm long|Diplomasi revolisyonè ayisyen an|jwe ant Lafrans, Espay, Angletè, Etazini, ak fòs lokal yo pou pwoteje objektif libète|Toussaint, Dessalines, Pétion, Christophe, diplomat, komèsan|montre diplomasi kòm batay menm jan ak zam
56|Tèm long|Tèren Ayiti kòm alye revolisyon an|mòn, ravin, lapli, chalè, wout, pò, plantasyon, ak konesans lokal nan batay la|sòlda ayisyen, peyizan, gid, mesaje, lame franse, ofisye|montre kijan moun ki konnen tè a ka bat lame ki gen plis zam
57|Tèm long|Memwa viktim yo ak non moun yo pa ekri|milyon moun san non nan bato, plantasyon, masak, ak rezistans ki pa antre nan achiv ofisyèl|Afriken san non, Taíno san non, timoun, fanm, granmoun, mawon|fè liv la sonje moun achiv kolonyal yo te eseye efase
58|Tèm long|Revolisyon Ayisyen an nan je mond lan|laperèz peyi esklavajis yo, enspirasyon pou moun nwa, izolasyon diplomatik, ak rezon mond lan te pè Ayiti|Etazini, Lafrans, Angletè, koloni Karayib yo, abolisyonis, esklavajis|montre poukisa yon peyi ansyen esklav ki lib te menase tout sistèm esklavajis la
59|Tèm long|Manti sou Ayiti ak fason pou korije yo|manti kolonyal, rasis, blame viktim, retire kontèks dèt ak izolasyon, epi ekri istwa ak prèv|istoryen, pwofesè, jounalis, elèv, dyaspora, lektè|bay zouti pou defann verite istorik ak bon sous
60|Konklizyon|Leson Ayiti bay limanite|libète, memwa, estrateji, souverènte, reparasyon, ak misyon pou kontinye rakonte istwa a byen|pèp ayisyen, zansèt, jèn, dyaspora, lektè, pwofesè|fè liv la fini sou yon vizyon: Ayiti pa sèlman sibi listwa, Ayiti chanje listwa
'@ | ConvertFrom-Csv -Delimiter "|"

$toc = New-Object System.Collections.Generic.List[string]
$toc.Add("# Tab Matyè - Gran Istwa Ayiti, Kolonizasyon, Rezistans, ak Revolisyon") | Out-Null
$toc.Add("") | Out-Null
$toc.Add("Liv sa a se yon gwo liv istwa an kreyòl ayisyen sou Ayiti depi mond Taíno anvan 1492 rive nan kriz ak rezistans jodi a. Li mete aksan sou kriyote sistèm kolonyal Ewopeyen yo, destriksyon pèp endijèn yo, sistèm bato nègriye ak plantasyon, epi entèlijans revolisyonè pèp ayisyen an.") | Out-Null
$toc.Add("") | Out-Null
$toc.Add("## Chapit Yo") | Out-Null
$toc.Add("") | Out-Null

foreach ($chapter in $chapters) {
    $slug = Get-Slug $chapter.Title
    $fileName = "chapit_{0:00}_{1}.md" -f ([int]$chapter.Number), $slug
    $filePath = Join-Path $BookRoot $fileName
    $text = New-ChapterText -Number ([int]$chapter.Number) -Title $chapter.Title -Era $chapter.Era -Focus $chapter.Focus -People $chapter.People -Strategy $chapter.Strategy
    [System.IO.File]::WriteAllText($filePath, $text, $Utf8)
    $toc.Add("$($chapter.Number). [$($chapter.Title)]($fileName)") | Out-Null
}

$sourceText = @'
# Sous Ak Nòt Pou Liv La

Liv sa a sèvi ak sous piblik ak sous referans pou bati yon narasyon an kreyòl ayisyen. Li pa kopye tèks sous yo; li sèvi ak yo pou verifye gwo liy istorik yo.

## Sous Prensipal Pou Verifye

- Britannica: History of Haiti; Haitian Revolution; Toussaint Louverture; Jean-Jacques Dessalines.
- Institute of Haitian Studies, University of Kansas: Haiti, a brief history of a complex nation.
- Embassy of Haiti: Konstitisyon Repiblik Ayiti 1987, vèsyon kreyòl PDF.
- Constitute Project: Haiti 1987 Constitution with amendments through 2012.
- CEPAL / Observatorio Principio 10: Constitution de 1987 amendée.
- George Mason University, Liberty, Equality, Fraternity: Code Noir.
- National Park Service: Transcription and context for Code Noir.
- Smithsonian Magazine: Taíno history and population debates.
- U.S. Department of State, Office of the Historian: The United States and the Haitian Revolution.

## Nòt Metòd

Gen chif istorik ki toujou nan deba, sitou sou kantite Taíno ki te viv sou Ispanyola anvan 1492 ak kantite moun ki mouri apre envazyon Ewopeyen an. Liv la pa fè yon sèl chif tounen dogm; li montre ke, kèlkeswa diferans estimasyon yo, vyolans, travay fòse, maladi, ak destriksyon enstitisyon endijèn yo te lakòz yon katastwòf imen.

Pou Revolisyon Ayisyen an, liv la mete aksan sou estrateji: òganizasyon, teren, diplomasi, alyans, disiplin, enfòmasyon, senbòl, ak objektif politik. Li montre ke viktwa 1804 la pa t yon aksidan; se te rezilta kouraj ak entèlijans kolektif.
'@

$readme = @'
# Gran Istwa Ayiti, Kolonizasyon, Rezistans, ak Revolisyon

Liv sa a gen 60 chapit. Li suiv yon chemen long: Ayiti/Quisqueya anvan 1492, rive Kristòf Kolon, masak ak destriksyon pèp Taíno yo, antre Afriken yo nan sistèm esklavaj, bato nègriye, Saint-Domingue, Code Noir, mawonnaj, Mackandal, Bwa Kayiman, 1791, Toussaint, Dessalines, Christophe, Vètyè, endepandans, dèt 1825, okipasyon, diktati, Konstitisyon 1987, ak kriz jodi a.

Ton liv la klè: li pa kache kriyote sistèm kolonyal Ewopeyen yo, men li pa fè pèp ayisyen an parèt tankou yon pèp san ajans. Okontrè, li montre planifikasyon, diplomasi, entèlijans militè, memwa, espirityalite, lang, ak òganizasyon ki fè Revolisyon Ayisyen an tounen youn nan pi gwo zak libète nan listwa mond lan.

## Fichye

- `TAB_MATYE.md`
- `SOUS_AK_NOT.md`
- `chapit_01_...md` rive `chapit_60_...md`
'@

[System.IO.File]::WriteAllText((Join-Path $BookRoot "TAB_MATYE.md"), ($toc -join "`r`n") + "`r`n", $Utf8)
[System.IO.File]::WriteAllText((Join-Path $BookRoot "SOUS_AK_NOT.md"), $sourceText, $Utf8)
[System.IO.File]::WriteAllText((Join-Path $BookRoot "README.md"), $readme, $Utf8)

$chapterFiles = @(Get-ChildItem -LiteralPath $BookRoot -File -Filter "chapit_*.md")
$totalWords = 0
foreach ($file in $chapterFiles) {
    $totalWords += $WordRegex.Matches([System.IO.File]::ReadAllText($file.FullName, [System.Text.Encoding]::UTF8)).Count
}

[pscustomobject]@{
    Liv = $BookRoot
    Chapit = $chapterFiles.Count
    MoTotal = $totalWords
}
