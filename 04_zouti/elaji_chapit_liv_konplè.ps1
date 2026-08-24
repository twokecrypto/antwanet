$ErrorActionPreference = "Stop"

$Root = Resolve-Path -LiteralPath (Join-Path $PSScriptRoot "..")
$LivRoot = Join-Path $Root "01_korpis\liv"
$Utf8 = New-Object System.Text.UTF8Encoding($true)
$WordRegex = [regex]"\S+"

$StartMarker = "<!-- LIV_FULL_EXPANSION_START -->"
$EndMarker = "<!-- LIV_FULL_EXPANSION_END -->"

function Get-WordCount {
    param([string]$Text)
    return $WordRegex.Matches($Text).Count
}

function Get-FieldValue {
    param(
        [string]$Text,
        [string]$Name
    )
    $pattern = "(?m)^- $([regex]::Escape($Name)):\s*(.+?)\s*$"
    $match = [regex]::Match($Text, $pattern)
    if ($match.Success) { return $match.Groups[1].Value.Trim() }
    return ""
}

function Get-HeadingTitle {
    param([string]$Text)
    $match = [regex]::Match($Text, "(?m)^#\s+(.+?)\s*$")
    if ($match.Success) { return $match.Groups[1].Value.Trim() }
    return "Chapit san tit"
}

function Get-ListAfterHeading {
    param(
        [string]$Text,
        [string]$Heading
    )
    $pattern = "(?ms)^## $([regex]::Escape($Heading))\s*(.*?)(?=^## |\z)"
    $match = [regex]::Match($Text, $pattern)
    if (-not $match.Success) { return @() }
    $lines = $match.Groups[1].Value -split "\r?\n"
    $items = New-Object System.Collections.Generic.List[string]
    foreach ($line in $lines) {
        if ($line -match "^\s*-\s+(.+?)\s*$") {
            $items.Add($matches[1].Trim()) | Out-Null
        }
    }
    return $items.ToArray()
}

function Get-ThemeFrame {
    param(
        [string]$Book,
        [string]$Subject
    )

    $text = ($Book + " " + $Subject).ToLowerInvariant()

    if ($text -match "sante|medsin") {
        return [pscustomobject]@{
            Domain = "sante kominote"
            People = "fanmi, pasyan, ajan sante, enfimyè, doktè, pwofesè, timoun, granmoun aje"
            Places = "kay, lakou, lekòl, sant sante, lopital, mache, legliz, zòn riral, katye lavil"
            Risks = "reta nan swen, move enfòmasyon, medikaman mal sèvi, ijyèn ki manke, depans ki peze fanmi"
            Values = "prevansyon, diyite, konfyans, vi prive, respè pou pasyan, solidarite"
            Action = "obsève siy yo, poze kesyon klè, kenbe nòt, mande èd bonè, epi fè swivi"
        }
    }
    if ($text -match "edikasyon|lekòl|lang manman") {
        return [pscustomobject]@{
            Domain = "edikasyon ak aprantisaj"
            People = "elèv, pwofesè, paran, direktè, konseye, bibliyotekè, etidyan, kominote"
            Places = "sal klas, lakou lekòl, kay, bibliyotèk, gwoup etid, sant fòmasyon, inivèsite"
            Risks = "wont lang, aprantisaj pa kè, echèk san sipò, materyèl ki pa adapte, pinisyon ki kraze konfyans"
            Values = "respè lang manman, pasyans, ankourajman, jistis, kiryozite, disiplin"
            Action = "li ansanm, poze kesyon, bay egzanp lokal, korije san imilye, epi mezire pwogrè"
        }
    }
    if ($text -match "agrikilti|peyizan|rekòt") {
        return [pscustomobject]@{
            Domain = "agrikilti ak ekonomi peyizan"
            People = "peyizan, fanmi, agronòm, machann, koperativ, elvè, jèn riral, achtè"
            Places = "jaden, mòn, plenn, ravin, mache, depo, sous dlo, lakou, sant agrikòl"
            Risks = "sechrès, inondasyon, ewozyon, maladi plant, pri ki bese, move depo, pèt rekòt"
            Values = "respè tè, sekirite alimantè, jistis pri, travay kolektif, swen dlo, eritaj peyizan"
            Action = "obsève tè a, note sezon yo, teste pratik yo, kalkile depans, epi pataje rezilta yo"
        }
    }
    if ($text -match "finans|blòkchèn|lajan|ekonomi") {
        return [pscustomobject]@{
            Domain = "finans ak ekonomi"
            People = "fanmi, machann, antreprenè, kliyan, dyaspora, koperativ, bankye, jèn teknoloji"
            Places = "mache, bank, telefòn mobil, ti biznis, kay fanmi, sèvis transfè, espas dyaspora"
            Risks = "fwod, dèt, pwomès pwofi ki twò bèl, pèt modpas, volatilite, move kalkil, vòl enfòmasyon"
            Values = "pridans, transparans, edikasyon finansye, sekirite, onètete, pwoteksyon fanmi"
            Action = "ekri chif yo, verifye sous yo, pa prese envesti, pwoteje aksè, epi mande dezyèm opinyon"
        }
    }
    if ($text -match "leta|lalwa|jistis") {
        return [pscustomobject]@{
            Domain = "leta, lalwa, ak jistis"
            People = "sitwayen, ajan leta, avoka, jij, temwen, viktim, majistra, òganizasyon kominotè"
            Places = "tribinal, meri, komisarya, biwo leta, katye, lekòl, achiv, asanble kominotè"
            Risks = "abi pouvwa, reta, fo papye, laperèz, koripsyon, vyolans, move konsèy legal"
            Values = "dwa moun, responsabilite, transparans, patisipasyon, lapè, respè lalwa"
            Action = "kenbe kopi dokiman, mande resi, note dat, chèche konsèy kalifye, epi suiv pwosedi"
        }
    }
    if ($text -match "istwa|eritaj|idantite") {
        return [pscustomobject]@{
            Domain = "istwa, eritaj, ak idantite"
            People = "fanmi, granmoun, pwofesè, etidyan, istoryen, atis, jèn, dyaspora"
            Places = "lakou, lekòl, mize, fò, simityè, vil istorik, achiv fanmi, espas memwa"
            Risks = "bliye memwa, move entèpretasyon, mepri kilti, istwa ki sèvi divizyon, sous ki pa verifye"
            Values = "memwa, verite, fyète, respè zansèt, solidarite, libète, diyite"
            Action = "koute temwayaj, konpare sous, note dat, respekte memwa moun, epi eksplike limit sa nou konnen"
        }
    }
    if ($text -match "dezas|ijans|rezilyans") {
        return [pscustomobject]@{
            Domain = "dezas ak ijans"
            People = "fanmi, komite katye, sekouris, lekòl, lopital, meri, jèn, granmoun aje"
            Places = "kay, abri, ravin, bò lanmè, mòn, lekòl, sant sante, wout, plas piblik"
            Risks = "siklòn, tranblemanntè, inondasyon, glisman tè, dife, panik, rimè, blokaj wout"
            Values = "preparasyon, kalm, verifikasyon, solidarite, swen pou moun vilnerab, disiplin"
            Action = "fè plan davans, verifye alèt, pwoteje dokiman, rasanble dlo ak manje, epi fè swivi apre kriz"
        }
    }
    if ($text -match "teknoloji|dijital|atifisyèl") {
        return [pscustomobject]@{
            Domain = "teknoloji dijital"
            People = "itilizatè, devlopè, pwofesè, etidyan, antreprenè, teknisyen, fanmi, kominote"
            Places = "telefòn, òdinatè, lekòl, biwo, mache, rezo, atelye teknoloji, sant done"
            Risks = "vòl done, fo nouvèl, move modpas, patipri, siveyans, pèt aksè, depandans"
            Values = "sekirite, aksè, vi prive, responsabilite, klète, aprantisaj, itilite sosyal"
            Action = "mete modpas solid, fè sovgad, verifye mesaj yo, pwoteje done, epi esplike zouti yo an kreyòl"
        }
    }
    if ($text -match "medya|mizik|kilti") {
        return [pscustomobject]@{
            Domain = "medya, mizik, ak kilti"
            People = "jounalis, mizisyen, animatè, atis, kreyatè, piblik, fanatik, kominote"
            Places = "radyo, estidyo, sèn, lari, lakou, rezo sosyal, teyat, fèt, lekòl"
            Risks = "fo nouvèl, jouman, kopi san dwa, eksplwatasyon atis, mesaj ki blese, bri san verifikasyon"
            Values = "verite, kreyativite, respè dwa otè, memwa kilti, lang kreyòl, responsabilite piblik"
            Action = "verifye enfòmasyon, site sous, respekte kreyatè, prepare emisyon, epi koute reyaksyon piblik la"
        }
    }
    return [pscustomobject]@{
        Domain = "metye pratik ak enfrastrikti"
        People = "bòs, apranti, teknisyen, enjenyè, kliyan, fanmi, ouvriye, kominote"
        Places = "chantye, atelye, kay, wout, pon, sous dlo, rezo elektrik, mache, depo materyo"
        Risks = "aksidan, move konstriksyon, kouran danjere, dlo sal, materyo febli, depans kache"
        Values = "sekirite, presizyon, aprantisaj metye, onètete, antretyen, kalite, sèvis dirab"
        Action = "mezire avan aji, mete pwoteksyon, verifye zouti, ekri depans, epi teste travay la"
    }
}

function New-Expansion {
    param(
        [string]$Title,
        [string]$Book,
        [string]$ChapterNumber,
        [string]$Subject,
        [string[]]$Keywords,
        [string[]]$Subtopics
    )

    $frame = Get-ThemeFrame -Book $Book -Subject $Subject
    $kw = if ($Keywords.Count -gt 0) { $Keywords | Select-Object -First 10 } else { @($Subject, $frame.Domain, "kominote", "egzanp", "verifikasyon") }
    $subs = if ($Subtopics.Count -gt 0) { $Subtopics | Select-Object -First 8 } else { @("definisyon", "kontèks", "pratik", "risk", "egzanp", "verifikasyon", "swivi", "konklizyon") }

    $lines = New-Object System.Collections.Generic.List[string]
    $lines.Add($StartMarker) | Out-Null
    $lines.Add("") | Out-Null
    $lines.Add("## Devlopman Apwofondi") | Out-Null
    $lines.Add("") | Out-Null
    $lines.Add("Pou fè chapit sa a vin yon chapit liv long ki pi konplè, li nesesè pou nou antre pi fon nan relasyon ant sijè a, lavi moun, enstitisyon yo, ak lang kreyòl ayisyen an. $Title pa dwe rete kòm yon lide jeneral. Li dwe tounen yon seri zouti pou konprann, pale, ekri, pran desizyon, epi evalye sa ki fèt. Nan liv $Book, chapit sa a sèvi kòm yon pon ant prensip ak pratik: li pran sa moun deja konnen nan lavi chak jou epi li mete l nan yon fòm ki ka anseye, diskite, ak verifye.") | Out-Null
    $lines.Add("") | Out-Null
    $lines.Add("Nan domèn $($frame.Domain), moun pa bezwen pawòl ki klere sèlman sou papye. Yo bezwen pawòl ki ede yo wè sa pou yo fè, sa pou yo evite, ak ki jan pou yo pale ak lòt moun san konfizyon. Se poutèt sa chapit sa a dwe toujou mare twa bagay ansanm: eksperyans moun yo, règleman oswa metòd ki itil yo, epi respè pou diyite moun. Lè youn nan twa bagay sa yo manke, konesans lan vin swa twò frèt, swa twò vag, swa twò lwen reyalite.") | Out-Null
    $lines.Add("") | Out-Null
    $lines.Add("Yon bon fason pou li chapit sa a se poze kesyon sa yo: Ki pwoblèm moun yo ap eseye rezoud? Ki mo yo bezwen pou pale sou li? Ki prèv oswa obsèvasyon ki nesesè? Ki moun ki gen responsabilite? Ki risk ki ka parèt si moun prese? Ki etap ki pi senp pou kòmanse? Kesyon sa yo fè chapit la sèvi kòm gid, pa sèlman kòm tèks. Yo ede lektè a pran distans ak rimè, abitid prese, oswa repons ki pa gen baz.") | Out-Null
    $lines.Add("") | Out-Null
    $lines.Add("## Nwayo Konesans") | Out-Null
    $lines.Add("") | Out-Null
    foreach ($sub in $subs) {
        $lines.Add("**$sub.** Pwen sa a dwe parèt nan chapit la ak egzanp ki klè. Lè nou pale de $sub nan rapò ak $Title, nou ap pale de yon pati nan lavi reyèl kote moun bezwen konprann rezon an, limit la, ak konsekans lan. Yon eksplikasyon serye pa dwe kache sa ki difisil. Li dwe di sa ki posib, sa ki pa sèten, ak sa ki mande plis enfòmasyon. Konsa lektè a pa rete ak yon bèl fraz sèlman; li jwenn yon fason pou aji ak plis tèt frèt.") | Out-Null
        $lines.Add("") | Out-Null
    }
    $lines.Add("Nan nwayo konesans sa a, mo kle yo pa la pou dekore. Yo se pwen antre pou konprann domèn nan. Lè yon mo tankou $($kw[0]) parèt, li dwe antre nan yon fraz ki gen moun, kote, aksyon, ak konsekans. Lè yon lòt mo tankou $($kw[[Math]::Min(1, $kw.Count - 1)]) parèt, li dwe montre relasyon ant lide yo. Si mo yo rete pou kont yo, chapit la vin tankou yon glosè pòv. Si mo yo antre nan sèn, nan kesyon, nan egzanp, ak nan analiz, yo vin zouti pou panse.") | Out-Null
    $lines.Add("") | Out-Null

    $lines.Add("## Ka Pratik Ak Sitiyasyon Reyalis") | Out-Null
    $lines.Add("") | Out-Null
    $cases = @(
        "Yon fanmi ap chèche pran yon desizyon san li pa gen tout enfòmasyon yo.",
        "Yon lekòl oswa sant fòmasyon bezwen esplike sijè a bay moun ki gen nivo diferan.",
        "Yon sèvis piblik oswa òganizasyon kominotè bezwen pale ak moun san li pa fè yo santi yo piti.",
        "Yon moun nan dyaspora ap eseye konprann reyalite lokal la san li pa fè sipozisyon twò vit.",
        "Yon gwoup jèn ap chèche sèvi ak sijè a pou devlope yon pwojè ki itil kominote a."
    )
    foreach ($case in $cases) {
        $lines.Add("**Ka:** $case Nan sitiyasyon sa a, premye etap la se koute. Apre sa, moun k ap ede a dwe mande ki objektif ki la, ki resous ki disponib, ki danje ki ka parèt, epi ki moun ki dwe patisipe. Pou $Title, repons ki pi itil la pa dwe fè gwo pwomès. Li dwe bay yon chemen: ranmase enfòmasyon, klase priyorite, verifye sa ki pi riske, fè yon ti aksyon ki posib, epi tounen gade rezilta a.") | Out-Null
        $lines.Add("") | Out-Null
    }

    $lines.Add("## Vokabilè Avanse Ak Fraz Itil") | Out-Null
    $lines.Add("") | Out-Null
    foreach ($word in $kw) {
        $clean = $word.Trim()
        if ($clean.Length -eq 0) { continue }
        $lines.Add("- **${clean}:** sèvi ak tèm sa a nan yon fraz ki montre kontèks. Egzanp: Nan chapit sou $Title, tèm ``$clean`` dwe ede moun wè aksyon, responsabilite, oswa risk ki mache ak sijè a.") | Out-Null
    }
    $lines.Add("- **mete bagay yo nan lòd:** ekspresyon sa a itil lè enfòmasyon yo anpil epi moun bezwen klase yo avan yo pran desizyon.") | Out-Null
    $lines.Add("- **pa kouri bay konklizyon:** ekspresyon sa a raple lektè a pou li tcheke prèv, dat, kote, ak moun ki konsène yo.") | Out-Null
    $lines.Add("- **gade limit yo:** ekspresyon sa a itil lè yon konsèy pa dwe depase sa enfòmasyon yo pèmèt.") | Out-Null
    $lines.Add("- **kenbe tras:** ekspresyon sa a mande moun ekri sa ki fèt, sa ki rete, ak sa ki bezwen swivi.") | Out-Null
    $lines.Add("") | Out-Null

    $lines.Add("## Dyalòg Pedagojik") | Out-Null
    $lines.Add("") | Out-Null
    $lines.Add("Moun A: Mwen konprann lide jeneral la, men mwen pa fin wè kijan pou m sèvi ak li nan lavi reyèl.") | Out-Null
    $lines.Add("") | Out-Null
    $lines.Add("Moun B: Ann pran li pa etap. Premye bagay la se idantifye pwoblèm nan. Apre sa, gade ki moun ki konsène, ki kote sa rive, ki resous ki disponib, epi ki risk ki pi ijan.") | Out-Null
    $lines.Add("") | Out-Null
    $lines.Add("Moun A: E si moun yo pa dakò sou sa ki pi enpòtan?") | Out-Null
    $lines.Add("") | Out-Null
    $lines.Add("Moun B: Lè gen dezakò, pa kòmanse ak akizasyon. Kòmanse ak kesyon. Mande chak moun kisa li wè, kisa li pè, kisa li bezwen, epi ki prèv li genyen. Nan $Title, bon dyalòg la pa fèt pou fè yon moun genyen sou lòt la; li fèt pou fè tout moun wè reyalite a pi klè.") | Out-Null
    $lines.Add("") | Out-Null
    $lines.Add("Moun A: Ki fraz mwen ka sèvi pou pa fè moun fache?") | Out-Null
    $lines.Add("") | Out-Null
    $lines.Add("Moun B: Ou ka di: Ann mete enfòmasyon yo nan lòd avan nou deside. Ou ka di tou: Mwen pa vle blame pèsonn; mwen vle konprann ki etap ki pi bon. Fraz konsa ouvri pòt pou respè, sitou lè sijè a sansib.") | Out-Null
    $lines.Add("") | Out-Null

    $lines.Add("## Erè Komen Pou Evite") | Out-Null
    $lines.Add("") | Out-Null
    $errors = @(
        "Bay yon repons twò rapid san mande kontèks.",
        "Sèvi ak mo teknik san esplike yo ak egzanp.",
        "Fè moun wont poutèt yo pa konnen yon bagay.",
        "Melanje eksperyans pèsonèl ak prèv jeneral.",
        "Kache risk yo pou fè sijè a parèt pi fasil.",
        "Pa di ki moun ki gen responsabilite pou pwochen etap la.",
        "Pa ekri dat, sous, kantite, oswa obsèvasyon ki nesesè.",
        "Fè sijè a tounen yon lis konsèy san analiz."
    )
    foreach ($error in $errors) {
        $lines.Add("- $error") | Out-Null
    }
    $lines.Add("") | Out-Null
    $lines.Add("Erè sa yo pa toujou fèt ak move entansyon. Souvan yo fèt paske moun vle ede vit. Men ede vit pa menm bagay ak ede byen. Yon chapit long dwe pran tan pou montre poukisa yon repons ka sanble bon men li pa ase. Li dwe bay lektè a abitid pou li poze pi bon kesyon, pa sèlman pou li repete bon pawòl.") | Out-Null
    $lines.Add("") | Out-Null

    $lines.Add("## Metòd Pou Evalye Ak Swiv") | Out-Null
    $lines.Add("") | Out-Null
    $lines.Add("Pou evalye si sa chapit la pwopoze a mache, sèvi ak kat mezi senp. Premye mezi a se klète: èske moun yo konprann pawòl la san yo pa mande tradiksyon? Dezyèm mezi a se itilite: èske yo konnen ki etap pou yo fè apre yo fin li oswa tande esplikasyon an? Twazyèm mezi a se sekirite: èske konsèy la diminye risk olye li ogmante li? Katriyèm mezi a se jistis: èske solisyon an respekte moun ki gen mwens resous, mwens tan, oswa mwens aksè?") | Out-Null
    $lines.Add("") | Out-Null
    $lines.Add("Swivi a dwe fèt ak nòt ki senp. Ekri sa ki te fèt, kilè li te fèt, kiyès ki te la, ki rezilta ki parèt, ki difikilte ki rete, epi ki moun ki dwe pran pwochen etap la. Nan anpil domèn, mank swivi kraze bon lide. Lè moun pa ekri anyen, yo oblije rekòmanse menm diskisyon an. Lè yo kenbe tras, yo aprann nan sa ki mache ak sa ki pa mache.") | Out-Null
    $lines.Add("") | Out-Null

    $lines.Add("## Aktivite Pou Lekti Ak Fòmasyon") | Out-Null
    $lines.Add("") | Out-Null
    $activities = @(
        "Fè yon gwoup li chapit la epi mande chak moun chwazi yon fraz ki pi itil pou travay li.",
        "Ekri twa kesyon yon elèv, yon paran, oswa yon kliyan ta ka poze sou sijè a.",
        "Pran yon move repons ki twò kout epi fè li tounen yon bon repons ki gen kontèks, limit, ak etap.",
        "Fè yon ti kat mo kle kote chak mo gen definisyon, egzanp, ak yon erè pou evite.",
        "Kreye yon lis verifikasyon pou yon moun ki bezwen sèvi ak sijè a nan lavi reyèl.",
        "Fè yon dyalòg ant de moun ki pa dakò, men ki vle rive sou yon desizyon ki respekte tout moun."
    )
    foreach ($activity in $activities) {
        $lines.Add("- $activity") | Out-Null
    }
    $lines.Add("") | Out-Null

    $lines.Add("## Lis Verifikasyon Pou Chapit La") | Out-Null
    $lines.Add("") | Out-Null
    $checks = @(
        "Èske chapit la bay definisyon ki klè?",
        "Èske li mete sijè a nan kontèks Ayiti?",
        "Èske li bay egzanp pou fanmi, lekòl, travay, sèvis, oswa kominote?",
        "Èske li montre risk yo san li pa fè moun pè pou gremesi?",
        "Èske li sèvi ak kreyòl ayisyen natirèl?",
        "Èske li bay mo kle ak fraz moun ka repete?",
        "Èske li montre kijan pou verifye enfòmasyon?",
        "Èske li respekte moun ki pa gen anpil resous?",
        "Èske li bay aktivite pou aprann oswa fòme lòt moun?",
        "Èske li fini ak yon pwochen etap ki klè?"
    )
    foreach ($check in $checks) {
        $lines.Add("- $check") | Out-Null
    }
    $lines.Add("") | Out-Null

    $lines.Add("## Konklizyon Apwofondi") | Out-Null
    $lines.Add("") | Out-Null
    $lines.Add("$Title vin pi fò lè li pa rete nan nivo pawòl jeneral. Li bezwen antre nan abitid, zouti, kesyon, dosye, dyalòg, ak desizyon. Nan liv $Book, chapit sa a ede lektè a wè kijan $($frame.Domain) mare ak lavi moun, ak enstitisyon, ak lang kreyòl ayisyen. Pi gwo leson an se sa: konesans ki pa respekte moun pa ase, konesans ki pa gen prèv pa solid, epi konesans ki pa ka sèvi nan lavi reyèl rete lwen bezwen kominote a.") | Out-Null
    $lines.Add("") | Out-Null
    $lines.Add("Pou avanse, lektè a dwe chwazi yon ti aksyon ki posib: pale ak yon moun ki konsène, ekri yon obsèvasyon, verifye yon sous, òganize yon ti reyinyon, oswa korije yon mesaj ki te twò vag. Ti aksyon sa yo fè chapit la soti nan paj la pou li antre nan lavi. Se konsa liv long la pran sans: li pa sèlman bay tèks pou li, li bay chemen pou konprann, aji, evalye, epi amelyore.") | Out-Null
    $lines.Add("") | Out-Null
    $lines.Add($EndMarker) | Out-Null
    return ($lines -join "`r`n") + "`r`n"
}

$chapters = Get-ChildItem -LiteralPath $LivRoot -Recurse -File -Filter "chapit_*.md"
$updated = 0
foreach ($chapter in $chapters) {
    $text = [System.IO.File]::ReadAllText($chapter.FullName, [System.Text.Encoding]::UTF8)
    $title = Get-HeadingTitle -Text $text
    $book = Get-FieldValue -Text $text -Name "Liv"
    $chapterNumber = Get-FieldValue -Text $text -Name "Chapit"
    $subject = Get-FieldValue -Text $text -Name "Sijè prensipal"
    $keywords = Get-ListAfterHeading -Text $text -Heading "Mo Kle"
    $subtopics = Get-ListAfterHeading -Text $text -Heading "Sou-sijè"
    $expansion = New-Expansion -Title $title -Book $book -ChapterNumber $chapterNumber -Subject $subject -Keywords $keywords -Subtopics $subtopics

    $pattern = "(?s)\r?\n?$([regex]::Escape($StartMarker)).*?$([regex]::Escape($EndMarker))\r?\n?"
    if ([regex]::IsMatch($text, $pattern)) {
        $text = [regex]::Replace($text, $pattern, "`r`n`r`n$expansion")
    } else {
        $text = $text.TrimEnd() + "`r`n`r`n" + $expansion
    }

    [System.IO.File]::WriteAllText($chapter.FullName, $text, $Utf8)
    $updated++
}

[pscustomobject]@{
    ChapitMizajou = $updated
    RasinLiv = $LivRoot
}
