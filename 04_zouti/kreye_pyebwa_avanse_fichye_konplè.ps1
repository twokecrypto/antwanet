$ErrorActionPreference = "Stop"

$Root = Resolve-Path -LiteralPath (Join-Path $PSScriptRoot "..")
$IndexPath = Join-Path $Root "01_korpis\nivo\nivo3_anrichisman\pyebwa_avanse\ENDÈKS_PYEBWA_AVANSE.md"
$Utf8 = New-Object System.Text.UTF8Encoding($true)
$WordRegex = [regex]"\S+"

function Get-WordCount {
    param([string]$Text)
    return $WordRegex.Matches($Text).Count
}

function Join-Text {
    param([string[]]$Parts)
    return ($Parts -join "`r`n`r`n").Trim() + "`r`n"
}

function Get-ShortTitleWords {
    param([string]$Title)
    $stop = @("ak", "nan", "pa", "yo", "an", "a", "la", "ki", "pou")
    return ($Title.ToLowerInvariant() -split "\s+" | Where-Object { $_ -and ($stop -notcontains $_) } | Select-Object -First 6)
}

function Get-BranchFrame {
    param([string]$Branch)

    if ($Branch -like "Lis vokabilè*") {
        return [pscustomobject]@{
            Kalite = "dosye vokabilè domèn"
            Objektif = "ranmase mo, ekspresyon, fraz modèl, ak kontèks itilizasyon pou yon domèn espesifik"
            Ton = "senp, natirèl, pratik, epi fasil pou repete nan lavi chak jou"
            Veye = "pa lage mo yo tankou yon lis sèk; chak mo bezwen kontèks, nivo rejis, ak egzanp ki montre kijan moun sèvi avè l"
            Itilizasyon = "fòmasyon modèl lang, leson kreyòl, koreksyon fraz, ak konvèsasyon ki mande mo presi"
        }
    }
    if ($Branch -like "Vokabilè detaye*") {
        return [pscustomobject]@{
            Kalite = "dosye vokabilè detaye"
            Objektif = "fè sou-kategori yo vin klè, ak definisyon, egzanp, sitiyasyon, relasyon ant mo, ak avètisman sou move itilizasyon"
            Ton = "eksplikatif, pedagojik, byen òganize, epi ase rich pou travay avanse"
            Veye = "pa konfonn mo ki sanble, pa melanje nivo fòmèl ak nivo familye san esplike diferans lan"
            Itilizasyon = "atik ansiklopedik, materyèl kou, egzèsis, fich pratik, ak evalyasyon konpreyansyon"
        }
    }
    if ($Branch -like "Gid lengwistik*") {
        return [pscustomobject]@{
            Kalite = "dosye lengwistik"
            Objektif = "esplike kijan kreyòl ayisyen fonksyone kòm yon lang konplè, ak règ son, mo, fraz, sans, ak itilizasyon sosyal"
            Ton = "presi, kalm, akademik san li pa fèmen pòt pou moun k ap aprann"
            Veye = "pa trete kreyòl tankou yon kopi lòt lang; règ li yo dwe parèt ak pwòp lojik pa yo"
            Itilizasyon = "rechèch, ansèyman, koreksyon òtograf, analiz fraz, ak devlopman zouti lang"
        }
    }
    return [pscustomobject]@{
        Kalite = "dosye mezi kalite"
        Objektif = "mete règ, mezi, limit, ak fason pou verifye si yon domèn gen ase done ak ase bon jan kalite"
        Ton = "klè, mezire, kontwolab, epi oryante sou prèv"
        Veye = "pa fè pwomès sou kantite oswa kalite san metòd pou tcheke; tout mezi bezwen sans ak tras"
        Itilizasyon = "validasyon kòpis, rapò kalite, plan koleksyon, ak kontwòl anvan done antre nan fòmasyon"
    }
}

function Get-SpecificNotes {
    param(
        [string]$Title,
        [string]$Branch
    )

    $notes = New-Object System.Collections.Generic.List[string]
    $t = $Title.ToLowerInvariant()

    if ($t -match "lavi chak jou|entèraksyon|kominikasyon") {
        $notes.Add("Nan sijè sa a, nwayo konesans lan se salitasyon, demann, eskiz, remèsiman, dakò, dezakò, ak fason pou fèmen yon konvèsasyon avèk respè. Fraz yo dwe montre diferans ant pale ak yon zanmi, pale ak yon granmoun, pale ak yon kliyan, epi pale ak yon moun nan biwo.") | Out-Null
    }
    if ($t -match "fanmi|parante|relasyon") {
        $notes.Add("Sijè sa a dwe kouvri non manm fanmi, rapò parante, lanmou, amitye, vwazinay, respè pou granmoun, ak responsablite moun youn anvè lòt. Egzanp yo dwe evite konfonn fanmi san, fanmi alyans, zanmi pwòch, ak moun kominote a rele fanmi paske yo gen lyen solidarite.") | Out-Null
    }
    if ($t -match "emosyon|santiman|sikolojik") {
        $notes.Add("Pou emosyon ak santiman, dokiman an bezwen pawòl pou lajwa, laperèz, kòlè, lapenn, wont, fyète, enkyetid, soulajman, ak konfizyon. Li dwe montre kijan pou rekonèt santiman san rabese moun, epi kijan pou mande èd lè chay emosyon an twò lou.") | Out-Null
    }
    if ($t -match "kò|sante|medikal|sistèm kò") {
        $notes.Add("Pou kò moun ak sante, tèks la dwe separe non pati kò, siy maladi, swen jeneral, ijans, prevansyon, ak pawòl pou pale ak pèsonèl sante. Li pa dwe bay dyagnostik prese; li dwe ankouraje obsèvasyon klè, dat, sentòm, ak chèche swen lè sa nesesè.") | Out-Null
    }
    if ($t -match "manje|kwizin") {
        $notes.Add("Pou manje ak kwizin, nwayo a se non manje, preparasyon, gou, mezi, ijyèn, depo, pataj manje, ak koutim bò tab. Fraz yo dwe montre diferans ant resèt, konsèy sante, achte nan mache, kwit lakay, ak sèvi envite.") | Out-Null
    }
    if ($t -match "rad|aparans|mòd") {
        $notes.Add("Nan rad ak aparans, dokiman an dwe kouvri koulè, mezi, twal, netwayaj, stil, okazyon, respè pou kò moun, ak pawòl pou dekri aparans san joure. Li dwe evite fè moun santi yo wont poutèt fòm kò, laj, koulè po, oswa mwayen ekonomik.") | Out-Null
    }
    if ($t -match "kay|lojman") {
        $notes.Add("Pou kay ak lojman, sijè a dwe pale de chanm, mèb, netwayaj, reparasyon, lwaye, vwazinay, sekirite, dlo, limyè, ak espas fanmi. Egzanp yo dwe fè diferans ant yon deskripsyon kay, yon demann reparasyon, ak yon plent ki bezwen swivi.") | Out-Null
    }
    if ($t -match "tan|kalandriye|sezon") {
        $notes.Add("Pou tan, sezon, ak kalandriye, dokiman an dwe kouvri lè, dat, dire, reta, randevou, sezon lapli, sezon sechrès, ak planifikasyon. Li dwe montre kijan yon ti chanjman nan tan ka chanje sans yon angajman.") | Out-Null
    }
    if ($t -match "kote|espas|jewografi|espasyal") {
        $notes.Add("Pou kote ak espas, nwayo a se direksyon, distans, limit, katye, depatman, wout, kote ki pre, kote ki lwen, ak fason pou bay enstriksyon san fè moun pèdi. Egzanp yo dwe montre chemen, pwen referans, ak verifikasyon kote.") | Out-Null
    }
    if ($t -match "nimewo|nimeral|kantite") {
        $notes.Add("Pou nimewo ak kantite, dokiman an dwe montre konte, mezire, konpare, pousantaj, pri, pwa, laj, dat, ak kantite ki pa egzak. Li dwe ede modèl la pa konfonn estimasyon ak mezi verifye.") | Out-Null
    }
    if ($t -match "lanati|bèt|flò|fon|natirèl") {
        $notes.Add("Pou lanati, bèt, flò, ak fon, dokiman an dwe pale de plant, bèt, tè, dlo, mòn, lanmè, sezon, pwoteksyon, ak obsèvasyon. Li dwe montre kijan moun dekri sa yo wè san envante non oswa danje yo pa verifye.") | Out-Null
    }
    if ($t -match "syans|fenomèn") {
        $notes.Add("Pou syans ak fenomèn natirèl, dokiman an dwe separe obsèvasyon, ipotèz, tès, rezilta, ak limit. Lang lan dwe fè syans lan aksesib san li pa fè l tounen pawòl vag oswa deklarasyon san prèv.") | Out-Null
    }
    if ($t -match "edikasyon|akademik|entelektyèl") {
        $notes.Add("Pou edikasyon ak domèn entelektyèl, dokiman an dwe kouvri aprantisaj, devwa, kesyon, egzamen, rechèch, lekti, ekriti, ak fason pwofesè bay fidbak. Li dwe montre kijan pou korije san imilye moun.") | Out-Null
    }
    if ($t -match "teknoloji|òdinatè|dijital") {
        $notes.Add("Pou teknoloji ak lavi dijital, sijè a dwe kouvri aparèy, modpas, kont, mesaj, fichye, aplikasyon, sekirite, aksè, ak èd teknik. Li dwe toujou raple moun pou yo pa pataje kòd, modpas, oswa enfòmasyon pèsonèl.") | Out-Null
    }
    if ($t -match "biznis|komès|ekonomi") {
        $notes.Add("Pou biznis, komès, ak ekonomi, dokiman an dwe kouvri pri, depans, lavant, pwofi, dèt, negosyasyon, resi, sèvis kliyan, ak konfyans. Egzanp yo dwe separe lajan pèsonèl, lajan biznis, ak kalkil ki bezwen prèv.") | Out-Null
    }
    if ($t -match "transpò|mouvman") {
        $notes.Add("Pou transpò ak mouvman, nwayo a se vwayaj, wout, machin, mache, delè, pri, sekirite, chaj, ak chanjman plan. Fraz yo dwe ede moun mande chemen, esplike reta, oswa rapòte pwoblèm san konfizyon.") | Out-Null
    }
    if ($t -match "espò|rekreyasyon|amizman") {
        $notes.Add("Pou espò, rekreyasyon, ak amizman, dokiman an dwe kouvri jwèt, ekip, règ, antrènman, blesi, konpetisyon, plezi, ak respè ant patisipan yo. Li dwe evite ankouraje vyolans oswa mepri pou moun ki pèdi.") | Out-Null
    }
    if ($t -match "move tan|klima|meteyowoloji|anviwonman") {
        $notes.Add("Pou move tan, klima, meteyowoloji, ak anviwonman, tèks la dwe pale de lapli, van, chalè, sechrès, siklòn, alèt, risk, ak preparasyon. Li dwe fè diferans ant previzyon, obsèvasyon, ak rimè.") | Out-Null
    }
    if ($t -match "atizay|mizik|kilti|ekspresyon kiltirèl") {
        $notes.Add("Pou atizay, mizik, ak kilti, dokiman an dwe kouvri kreyasyon, pèfòmans, rit, estil, piblik, tradisyon, ak respè pou eritaj. Li dwe evite prezante kilti tankou dekorasyon; kilti se memwa, travay, ak fason moun bay lavi sans.") | Out-Null
    }
    if ($t -match "relijyon|espirityalite|kwayans") {
        $notes.Add("Pou relijyon, espirityalite, ak kwayans, dokiman an dwe pale ak anpil respè. Li dwe separe deskripsyon, temwayaj, koutim, lapriyè, seremoni, ak analiz. Li pa dwe pase kwayans moun nan betiz.") | Out-Null
    }
    if ($t -match "abstrè|filozofi") {
        $notes.Add("Pou konsèp abstrè ak filozofi, dokiman an dwe bay egzanp konkrè pou lide tankou verite, jistis, libète, responsablite, dout, ak rezon. Li dwe montre kijan yon lide ka vin klè lè nou mete l nan yon sitiyasyon moun viv.") | Out-Null
    }
    if ($t -match "vèb") {
        $notes.Add("Pou vèb komen, dokiman an dwe montre aksyon, eta, mouvman, pawòl, santiman, ak desizyon. Li dwe bay fraz ak makè tan tankou ap, te, pral, ta, epi li dwe montre kijan sans vèb la chanje selon kontèks.") | Out-Null
    }
    if ($t -match "adjektif") {
        $notes.Add("Pou adjektif komen, dokiman an dwe montre deskripsyon moun, bagay, kote, santiman, ak kalite. Li dwe fè atansyon pou adjektif yo pa sèvi pou joure oswa pou mete moun nan bwat.") | Out-Null
    }
    if ($t -match "entwodiksyon|apèsi") {
        $notes.Add("Nan entwodiksyon an, dosye a dwe montre kreyòl ayisyen kòm yon lang ki gen pwòp règ li, pwòp istwa li, ak pwòp fòs li. Li dwe louvri pòt la pou etid son, mo, fraz, sans, ak itilizasyon sosyal.") | Out-Null
    }
    if ($t -match "istorik|evolisyon") {
        $notes.Add("Pou kontèks istorik ak evolisyon lang, dokiman an dwe pale de chanjman lang ak respè. Li dwe montre kijan istwa, kontak ant pèp, travay, rezistans, lekòl, medya, ak dyaspora enfliyanse fason moun pale jodi a.") | Out-Null
    }
    if ($t -match "fonoloji|son") {
        $notes.Add("Pou fonoloji, dokiman an dwe kouvri son vwayèl, son konsòn, vwayèl nen, silab, aksan, ritm, ak diferans ant sa moun ekri ak sa moun pwononse. Li dwe ede moun tande modèl son yo san fòse yo imite yon sèl aksan rejyonal.") | Out-Null
    }
    if ($t -match "mòfoloji|estrikti mo") {
        $notes.Add("Pou mòfoloji, sijè a dwe montre rasin mo, ti pati ki chanje sans, mo konpoze, repete mo, ak fason nouvo mo antre nan lang lan. Li dwe montre fòm mo yo avèk fraz, pa sèlman ak teyori.") | Out-Null
    }
    if ($t -match "sentaks|lòd fraz") {
        $notes.Add("Pou sentaks, dokiman an dwe montre lòd sijè, vèb, konpleman, makè tan, negasyon, kesyon, ak fraz ki gen plizyè pati. Egzanp yo dwe fè diferans ant fraz natirèl ak fraz ki soti nan tradiksyon rèd.") | Out-Null
    }
    if ($t -match "kategori gramè|pati diskou") {
        $notes.Add("Pou kategori gramè ak pati diskou, dokiman an dwe montre non, vèb, adjektif, advèb, pwonon, detèminan, prepozisyon, makè tan, ak mo ki mare fraz. Chak kategori bezwen egzanp ki fè fonksyon li klè.") | Out-Null
    }
    if ($t -match "sijè avanse") {
        $notes.Add("Pou sijè avanse nan lengwistik, dokiman an dwe ouvri sou varyasyon, rejis, pragmatik, analiz diskou, kreyasyon mo, kontak lang, ak zouti dijital. Li dwe rete aksesib menm lè lide yo mande plis konsantrasyon.") | Out-Null
    }
    if ($t -match "idyòm|ekspresyon") {
        $notes.Add("Pou idyòm ak ekspresyon, mezi a pa dwe konte mo sèlman. Li dwe verifye si ekspresyon yo natirèl, si yo antre nan bon kontèks, epi si yo pa fòse pawòl la. Yon ekspresyon ki byen plase ka fè tèks la sonnen vivan.") | Out-Null
    }
    if ($t -match "alokasyon|volim|distribisyon|kouvèti|mezi|minimòm") {
        $notes.Add("Pou mezi kalite, dokiman an dwe presize sa yo konte, poukisa yo konte li, kijan yo verifye li, ak ki limit mezi a genyen. Kantite pa ranplase kalite; kalite bezwen presizyon, divèsite, natirèlte, ak tras verifikasyon.") | Out-Null
    }

    if ($notes.Count -eq 0) {
        $notes.Add("Pou sijè sa a, nwayo konesans lan dwe soti nan egzanp reyèl, definisyon klè, mo kle, ak fraz ki montre itilizasyon. Dokiman an dwe ede lektè a pase soti nan non sijè a pou rive nan kapasite pou sèvi ak sijè a nan pawòl ak ekriti.") | Out-Null
    }

    return $notes.ToArray()
}

function New-FullAdvancedDoc {
    param(
        [string]$Title,
        [string]$Branch,
        [string]$RelativePath
    )

    $frame = Get-BranchFrame -Branch $Branch
    $words = Get-ShortTitleWords -Title $Title
    $keywordLines = New-Object System.Collections.Generic.List[string]
    foreach ($word in $words) { $keywordLines.Add("- $word") | Out-Null }
    foreach ($extra in @("kreyòl ayisyen", "kontèks", "egzanp", "rejis", "bon itilizasyon", "verifikasyon")) {
        $keywordLines.Add("- $extra") | Out-Null
    }

    $parts = New-Object System.Collections.Generic.List[string]
    $parts.Add("# $Title") | Out-Null
    $parts.Add("## Metadone`r`n- Sous: Koleksyon Antwanèt`r`n- Branch: $Branch`r`n- Kalite dokiman: $($frame.Kalite)`r`n- Lang: kreyòl ayisyen`r`n- Estati: fichye ranpli pou kòpis") | Out-Null
    $parts.Add("## Rezime`r`n$Title se yon sijè ki merite yon fichye apa paske li ede lang lan vin pi presi, pi natirèl, epi pi itil nan travay reyèl. Dokiman sa a bay definisyon, kontèks, mo kle, egzanp fraz, bon pratik, kesyon ak repons, epi règ verifikasyon. Li ekri pou moun k ap bati yon kòpis kreyòl ayisyen ki dwe sèvi nan ansèyman, rechèch, sèvis, ak modèl lang.") | Out-Null
    $parts.Add("## Mo Kle`r`n$($keywordLines -join "`r`n")") | Out-Null
    $parts.Add("## Objektif`r`nObjektif prensipal la se $($frame.Objektif). Sijè sa a pa dwe rete nan nivo non oswa etikèt. Li bezwen fraz ki montre moun k ap pale, rezon pawòl la, sitiyasyon an, ton ki apwopriye, ak fason pou verifye sans lan. Lè yon modèl lang aprann sou $Title konsa, li kapab reponn ak plis lòd, plis respè, epi plis presizyon.") | Out-Null
    $parts.Add("## Kontèks Itilizasyon`r`nNan lavi chak jou, nan lekòl, nan biwo, nan mache, nan sèvis piblik, oswa nan travay rechèch, $Title ka parèt sou plizyè fòm. Gen moman kote moun bezwen yon definisyon kout. Gen lòt moman kote yo bezwen egzanp, konparezon, oswa yon avètisman sou sa pou yo pa di. Pou kòpis la itil, li dwe montre tout nivo sa yo san li pa fè lang lan vin lou.") | Out-Null

    $parts.Add("## Atik Prensipal") | Out-Null
    $parts.Add("Lè nou pale de $Title, nou ap pale de yon espas kote mo, sans, ton, ak kontèks rankontre. Se pa ase pou konnen yon mo; fòk nou konnen ki lè pou nou sèvi avè l, ak ki moun, nan ki rejis, epi pou ki objektif. Menm mo a ka sonnen dous nan yon konvèsasyon fanmi, men li ka twò familye nan yon lèt ofisyèl. Menm fraz la ka klè pou yon moun ki abitye ak sijè a, men li ka mande plis esplikasyon pou yon elèv oswa pou yon moun k ap aprann li pou premye fwa.") | Out-Null
    $parts.Add("Dokiman sa a sèvi ak yon prensip senp: lang lan dwe itil anvan li bèl. Bèl pawòl ki pa bay chemen pa ede anpil. Yon bon fichye sou $Title dwe ede lektè a konprann kisa sijè a vle di, kijan li antre nan lavi moun, ki mo ki pi enpòtan yo, ki fraz ki mache byen, epi ki erè ki ka fè mesaj la pèdi sans. Se poutèt sa chak pati nan dokiman an bay egzanp ak verifikasyon, pa sèlman deklarasyon.") | Out-Null
    $parts.Add("Ton dokiman an dwe $($frame.Ton). Sa vle di fraz yo dwe klè, men yo pa dwe twò pòv. Yo dwe natirèl, men yo pa dwe neglije presizyon. Yo dwe kapab sèvi pou yon moun ki bezwen aprann, pou yon moun ki bezwen esplike, epi pou yon sistèm ki bezwen rekonèt bon kreyòl ayisyen. Lè gen dout, pi bon chemen an se ajoute kontèks, mande klarifikasyon, epi separe sa ki sèten ak sa ki bezwen plis prèv.") | Out-Null
    $parts.Add("Pwen pou veye: $($frame.Veye). Sa enpòtan anpil paske yon kòpis pa sèlman ranmase tèks; li bay egzanp pou lòt sistèm imite. Si egzanp yo pa bon, erè yo ka repete. Si egzanp yo klè, natirèl, epi byen verifye, yo ede modèl lang lan aprann pi bon abitid. Se la valè $Title antre: li fè lang lan vin pi solid nan ti detay ki konn chanje sans yon fraz.") | Out-Null
    $parts.Add("Nan kontèks Ayiti, yon fichye konsa dwe respekte divèsite moun yo: moun lavil, moun andeyò, elèv, pwofesè, machann, teknisyen, paran, jèn, granmoun aje, moun nan dyaspora, ak moun k ap sèvi nan enstitisyon. Pa gen yon sèl fason pou pale ki kouvri tout sitiyasyon. Bon dokiman an montre varyasyon yo san li pa fè jijman. Li di ki fraz ki familye, ki fraz ki fòmèl, ki fraz ki pi teknik, epi ki fraz ki pi senp pou aprantisaj.") | Out-Null

    $parts.Add("## Nwayo Konesans Pou Sijè Sa A") | Out-Null
    foreach ($note in (Get-SpecificNotes -Title $Title -Branch $Branch)) {
        $parts.Add($note) | Out-Null
    }

    $parts.Add("## Mo Ak Ekspresyon Pou Mete Nan Travay") | Out-Null
    $i = 0
    foreach ($word in $words) {
        $i++
        $parts.Add("- ${word}: sèvi ak mo sa a nan fraz ki gen kontèks klè, pa kòm yon mo pou kont li sèlman. Egzanp ${i}: Nan yon leson sou $Title, mo ``$word`` dwe parèt ak yon aksyon, yon moun, oswa yon sitiyasyon pou lektè a konprann sans li.") | Out-Null
    }
    $parts.Add("- ann gade sa pi pre: ekspresyon sa a itil lè repons lan bezwen ralanti epi tcheke detay yo.") | Out-Null
    $parts.Add("- mete bagay yo nan lòd: ekspresyon sa a itil lè gen anpil enfòmasyon ki bezwen klase.") | Out-Null
    $parts.Add("- pa kouri bay konklizyon: ekspresyon sa a raple moun pou yo verifye avan yo deside.") | Out-Null
    $parts.Add("- pran kontèks la an konsiderasyon: ekspresyon sa a ede evite repons ki twò jeneral.") | Out-Null

    $parts.Add("## Fraz Modèl") | Out-Null
    $modelSentences = @(
        "Pou konprann $Title, ann kòmanse ak sans prensipal la.",
        "Sijè sa a mande egzanp, paske definisyon sèlman pa toujou sifi.",
        "Nan yon kontèks familye, fraz la ka pi kout; nan yon kontèks fòmèl, li bezwen plis presizyon.",
        "Si moun nan pa fin konprann, pi bon repons lan se mande yon kesyon klè.",
        "Mo yo dwe mache ak sitiyasyon an, sinon yo ka sonnen etranj.",
        "Yon bon dokiman bay limit li, sitou lè enfòmasyon an pa konplè.",
        "Lè gen plizyè sans posib, mete yon egzanp pou retire konfizyon.",
        "Pa sèvi ak yon mo teknik san ou pa bay yon fraz ki montre itilizasyon li.",
        "Si objektif la se ansèyman, mete etap yo nan yon lòd ki fasil pou suiv.",
        "Si objektif la se sèvis, sèvi ak pawòl ki bay respè epi ki montre pwochen etap la."
    )
    foreach ($sentence in $modelSentences) { $parts.Add("- $sentence") | Out-Null }

    $parts.Add("## Egzanp Nan Sitiyasyon Reyèl") | Out-Null
    $situations = @(
        @("Lekòl", "Yon pwofesè ka sèvi ak $Title pou fè elèv yo aprann mo ak fraz nan kontèks. Li ka bay yon ti tèks, poze kesyon, epi mande elèv yo ekri pwòp egzanp pa yo."),
        @("Sèvis piblik", "Yon ajan sèvis ka sèvi ak sijè a pou pale ak moun san li pa fè mesaj la twò rèd. Li dwe eksplike etap yo, mande dokiman ki nesesè, epi bay yon delè klè."),
        @("Fanmi", "Nan yon fanmi, sijè a ka sèvi pou ede moun pale san yo pa fache youn sou lòt. Fraz yo dwe senp, men yo dwe kenbe respè."),
        @("Travay", "Nan travay, $Title ka antre nan rapò, memo, fòmasyon, oswa repons kliyan. Rejis la dwe pi fòmèl, men li pa dwe pèdi chalè moun."),
        @("Rechèch", "Pou rechèch, sijè a bezwen definisyon, kategori, egzanp verifyab, ak nòt sou limit. Sa ede done yo rete pwòp.")
    )
    foreach ($s in $situations) {
        $parts.Add("### $($s[0])`r`n$($s[1])") | Out-Null
    }

    $parts.Add("## Kesyon Ak Repons") | Out-Null
    $questions = @(
        @("Kisa $Title vle di nan dokiman sa a?", "$Title vle di yon domèn travay kote mo, fraz, sans, ak kontèks dwe òganize pou moun ka sèvi ak yo san konfizyon."),
        @("Ki sa ki fè yon egzanp bon?", "Yon egzanp bon lè li montre kiyès k ap pale, poukisa li pale, ki ton li sèvi ak li, epi ki rezilta li vle jwenn."),
        @("Ki erè pou evite?", "Evite tradiksyon rèd, fraz ki pa natirèl, mo ki pa gen kontèks, ak konklizyon ki pa gen prèv."),
        @("Kijan pou verifye kalite tèks la?", "Li tèks la awotvwa, tcheke òtograf, gade si egzanp yo klè, epi verifye si tout mo teknik gen esplikasyon."),
        @("Kijan sijè sa a ede modèl lang?", "Li bay modèl la egzanp ki gen lòd, varyete, ak bon abitid pou reponn an kreyòl ayisyen.")
    )
    foreach ($q in $questions) {
        $parts.Add("**Kesyon:** $($q[0])`r`n`r`n**Repons:** $($q[1])") | Out-Null
    }

    $parts.Add("## Erè Komen Pou Evite") | Out-Null
    $errors = @(
        "Pa mete yon lis mo san fraz ki montre sans yo.",
        "Pa sèvi ak yon mo ki sòti nan lòt lang lè gen yon bon fòm kreyòl ki pi natirèl.",
        "Pa melanje rejis familye ak rejis ofisyèl san avèti lektè a.",
        "Pa bay egzanp ki twò jeneral; chak egzanp dwe gen yon ti sitiyasyon.",
        "Pa fè sijè a parèt pi senp pase li ye lè gen limit oswa risk.",
        "Pa fè fraz yo tèlman long yo vin difisil pou suiv.",
        "Pa retire aksan ki nesesè nan mo kreyòl yo.",
        "Pa kite moun nan san pwochen etap lè kesyon an mande aksyon."
    )
    foreach ($error in $errors) { $parts.Add("- $error") | Out-Null }

    $parts.Add("## Règ Pou Ekriti Kòpis") | Out-Null
    $rules = @(
        "Ekri fraz ki sonnen tankou kreyòl ayisyen natirèl.",
        "Mete ase varyasyon pou menm lide a pa parèt sou yon sèl fòm.",
        "Sèvi ak egzanp lokal san fè karikati sou moun oswa sou kominote.",
        "Bay definisyon avan ou bay analiz ki pi avanse.",
        "Fè diferans ant sa ki familye, sa ki fòmèl, ak sa ki teknik.",
        "Lè gen risk, mete avètisman an klè.",
        "Lè gen mezi oswa kantite, di kijan pou verifye yo.",
        "Lè sijè a pa gen ase enfòmasyon, mande klarifikasyon."
    )
    foreach ($rule in $rules) { $parts.Add("- $rule") | Out-Null }

    $parts.Add("## Ti Egzèsis Pou Fòmasyon") | Out-Null
    $parts.Add("1. Ekri twa fraz kout sou ${Title}: youn familye, youn fòmèl, youn pedagojik.") | Out-Null
    $parts.Add("2. Chwazi senk mo kle nan sijè a, epi mete chak mo nan yon fraz ki gen kontèks.") | Out-Null
    $parts.Add("3. Pran yon fraz ki twò jeneral, epi ajoute kiyès, ki kote, ak poukisa.") | Out-Null
    $parts.Add("4. Ekri yon move repons pou sijè a, apre sa korije li ak plis respè, plis presizyon, ak plis prèv.") | Out-Null
    $parts.Add("5. Fè yon ti dyalòg kote yon moun mande èd sou $Title, epi lòt moun nan mande klarifikasyon avan li reponn.") | Out-Null

    $parts.Add("## Lis Verifikasyon") | Out-Null
    $checks = @(
        "Tit la klè epi li koresponn ak sijè a.",
        "Rezime a bay sans sijè a san li pa twò long.",
        "Mo kle yo itil pou rechèch ak klasman.",
        "Egzanp yo natirèl epi yo pa tradiksyon rèd.",
        "Fraz yo gen varyete longè.",
        "Rejis yo make kote sa nesesè.",
        "Erè komen yo eksplike ak bon rezon.",
        "Pa gen pawòl ki rabese moun.",
        "Pa gen konsèy danjere san avètisman.",
        "Tèks la ka sèvi pou anseye oswa pou antrene modèl lang."
    )
    foreach ($check in $checks) { $parts.Add("- $check") | Out-Null }

    $parts.Add("## Konklizyon`r`n$Title se yon pati enpòtan nan pyebwa avanse a paske li fè kòpis la vin pi rich pase yon koleksyon tèks òdinè. Li bay materyèl pou konprann, pou pale, pou ekri, pou verifye, epi pou reponn ak plis presizyon. Lè fichye sa a sèvi kòm modèl, lòt dokiman yo dwe kenbe menm prensip la: kreyòl ayisyen natirèl, bon òganizasyon, egzanp ki gen kontèks, ak respè pou moun k ap sèvi ak lang lan.") | Out-Null

    $text = Join-Text $parts.ToArray()
    if ((Get-WordCount $text) -lt 900) {
        throw "Dokiman twò kout: $RelativePath"
    }
    return $text
}

if (-not (Test-Path -LiteralPath $IndexPath)) {
    throw "Endèks la pa egziste: $IndexPath"
}

$rows = New-Object System.Collections.Generic.List[object]
foreach ($line in [System.IO.File]::ReadLines($IndexPath, [System.Text.Encoding]::UTF8)) {
    if ($line -notmatch "^\| " -or $line -match "^\|---" -or $line -match "^\| Branch ") {
        continue
    }
    $cells = $line.Trim("|").Split("|") | ForEach-Object { $_.Trim() }
    if ($cells.Count -lt 3) { continue }
    $rows.Add([pscustomobject]@{
        Branch = $cells[0]
        Title = $cells[1]
        RelativePath = $cells[2]
    }) | Out-Null
}

$written = 0
foreach ($row in $rows) {
    $fullPath = Join-Path $Root ($row.RelativePath -replace "/", "\")
    if (-not (Test-Path -LiteralPath $fullPath)) {
        throw "Fichye ki nan endèks la pa egziste: $fullPath"
    }
    $text = New-FullAdvancedDoc -Title $row.Title -Branch $row.Branch -RelativePath $row.RelativePath
    [System.IO.File]::WriteAllText($fullPath, $text, $Utf8)
    $written++
}

[pscustomobject]@{
    FichyeRanpli = $written
    Endeks = $IndexPath
}
