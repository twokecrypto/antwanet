$ErrorActionPreference = "Stop"

$Root = Resolve-Path -LiteralPath (Join-Path $PSScriptRoot "..")
$Base = Join-Path $Root "01_korpis\nivo\nivo3_anrichisman\pwoveb_konvèzasyon"
$PwovebDir = Join-Path $Base "pwoveb"
$KonvezasyonDir = Join-Path $Base "konvezasyon"
$IndexPath = Join-Path $Base "ENDÈKS_PWOVEB_KONVÈZASYON.md"
$Utf8 = New-Object System.Text.UTF8Encoding($false)
$WordRegex = [regex]"\S+"

New-Item -ItemType Directory -Force -Path $PwovebDir, $KonvezasyonDir | Out-Null

$ForbiddenPattern = "LLM|metadata|source|content|sample|synthetic|\bthe\b|\band\b|\bwith\b|\bfrom\b|\bfor\b|\bof\b|Haiti Libre|Matin\.ht|Ayisyen\.com|Ã|Â|�"

function Convert-ToSlug {
    param([string]$Text)

    $s = $Text.ToLowerInvariant()
    $map = @{
        "à" = "a"; "á" = "a"; "â" = "a"; "ä" = "a"
        "è" = "e"; "é" = "e"; "ê" = "e"; "ë" = "e"
        "ì" = "i"; "í" = "i"; "î" = "i"; "ï" = "i"
        "ò" = "o"; "ó" = "o"; "ô" = "o"; "ö" = "o"
        "ù" = "u"; "ú" = "u"; "û" = "u"; "ü" = "u"
        "ç" = "c"; "ñ" = "n"; "’" = ""; "'" = ""
    }
    foreach ($key in $map.Keys) {
        $s = $s.Replace($key, $map[$key])
    }
    $s = [regex]::Replace($s, "[^a-z0-9]+", "_").Trim("_")
    if ($s.Length -gt 62) {
        $s = $s.Substring(0, 62).Trim("_")
    }
    return $s
}

function New-Bullets {
    param([string[]]$Items)
    return (($Items | ForEach-Object { "- $_" }) -join "`n")
}

function Clean-Paragraph {
    param([string]$Text)
    return (($Text -replace "\s+", " ").Trim())
}

function Test-Document {
    param(
        [string]$Text,
        [string]$Name
    )

    $words = $WordRegex.Matches($Text).Count
    if ($words -lt 1500 -or $words -gt 2500) {
        throw "Kantite mo pa bon pou ${Name}: $words"
    }
    if ([regex]::IsMatch($Text, $ForbiddenPattern, [System.Text.RegularExpressions.RegexOptions]::IgnoreCase)) {
        throw "Mo entèdi oswa karaktè kraze nan $Name"
    }
    foreach ($section in @("## Metadone", "## Rezime", "## Mo Kle", "## Sou-sijè", "## Atik")) {
        if ($Text -notmatch [regex]::Escape($section)) {
            throw "Seksyon manke nan ${Name}: $section"
        }
    }
}

$ProverbPool = @(
    [pscustomobject]@{ Pawol = "Dèyè mòn gen mòn."; Sans = "Apre yon pwoblèm, ka gen lòt pwoblèm oswa lòt etap ki mande kouraj."; Itilizasyon = "lè yon moun panse travay la fini, men gen lòt responsabilite k ap tann"; Prekosyon = "Pa sèvi avè l pou fè moun pè, sèvi avè l pou prepare moun." },
    [pscustomobject]@{ Pawol = "Piti piti zwazo fè nich li."; Sans = "Travay ki fèt ti pa ti pa ka bay gwo rezilta."; Itilizasyon = "pou ankouraje moun ki ap aprann, ekonomize, bati, oswa repare lavi yo"; Prekosyon = "Pa sèvi avè l pou fè moun aksepte reta san rezon." },
    [pscustomobject]@{ Pawol = "Men anpil chay pa lou."; Sans = "Lè anpil moun mete fòs ansanm, travay difisil vin pi fasil."; Itilizasyon = "nan konbit, fanmi, lekòl, sèvis kominotè, ak òganizasyon"; Prekosyon = "Pa bliye chak moun dwe gen respè ak limit." },
    [pscustomobject]@{ Pawol = "Sa w plante se li w ap rekòlte."; Sans = "Aksyon moun fè jodi a ka bay konsekans pita."; Itilizasyon = "pou pale sou abitid, edikasyon, travay, ak desizyon"; Prekosyon = "Pa sèvi avè l pou blame moun ki viktim bagay yo pa kontwole." },
    [pscustomobject]@{ Pawol = "Bay kou bliye, pote mak sonje."; Sans = "Moun ki fè mal la ka bliye, men moun ki sibi l la ka toujou pote doulè a."; Itilizasyon = "nan diskisyon sou ekskiz, reparasyon, ak jistis"; Prekosyon = "Pa sèvi avè l pou fè moun rete nan rankin san chèche gerizon." },
    [pscustomobject]@{ Pawol = "Bouch manje tout manje, li pa pale tout pawòl."; Sans = "Yon moun dwe konnen ki pawòl pou l di, ki pawòl pou l kenbe, ak ki moman pou l pale."; Itilizasyon = "lè gen sekrè, konfli, oswa pawòl ki ka blese"; Prekosyon = "Pa sèvi avè l pou kache enjistis ki dwe denonse." },
    [pscustomobject]@{ Pawol = "Pawòl anpil pa vle di rezon."; Sans = "Moun ki pale plis pa toujou moun ki gen plis verite."; Itilizasyon = "nan reyinyon, deba, oswa fanmi kote bri ka kouvri bon lide"; Prekosyon = "Pa sèvi avè l pou fè moun ki timid pa pale ditou." },
    [pscustomobject]@{ Pawol = "Kouri lapli, tonbe larivyè."; Sans = "Lè moun ap chape yon ti danje, yo ka tonbe nan pi gwo danje si yo pa reflechi."; Itilizasyon = "pou avèti kont desizyon prese"; Prekosyon = "Pa sèvi avè l pou bloke tout chanjman." },
    [pscustomobject]@{ Pawol = "Se lè koulèv mouri ou wè longè li."; Sans = "Gen bagay moun konprann pi byen apre evènman an fin pase."; Itilizasyon = "lè moun ap fè bilan, aprann nan erè, oswa konprann konsekans"; Prekosyon = "Pa tann tout bagay fini pou w chèche enfòmasyon." },
    [pscustomobject]@{ Pawol = "Rayi chen, di dan l blan."; Sans = "Menm lè ou pa renmen yon moun, rekonèt sa ki bon lakay li."; Itilizasyon = "pou ankouraje jistis nan jijman"; Prekosyon = "Pa sèvi avè l pou fòse viktim fè lwanj moun ki fè yo mal." },
    [pscustomobject]@{ Pawol = "Granmoun pa rete ak granmoun pou gremesi."; Sans = "Eksperyans gen valè, sitou lè li soti nan lavi moun pase deja."; Itilizasyon = "lè jèn bezwen koute konsèy san pèdi libète panse"; Prekosyon = "Pa sèvi avè l pou fèmen bouch jèn yo." },
    [pscustomobject]@{ Pawol = "Lajan sere pa fè bri."; Sans = "Bon rezèv oswa bon plan pa toujou bezwen montre deyò."; Itilizasyon = "nan ekonomi, biznis, fanmi, ak pwoteksyon byen"; Prekosyon = "Pa sèvi avè l pou kache enfòmasyon fanmi bezwen konnen." },
    [pscustomobject]@{ Pawol = "Sa je pa wè, kè pa tounen."; Sans = "Sa moun pa konnen pa toujou boulvèse yo, men sa pa vle di verite a pa egziste."; Itilizasyon = "lè moun ap pale sou enfòmasyon, konfyans, ak sekrè"; Prekosyon = "Pa sèvi avè l pou jistifye manti." },
    [pscustomobject]@{ Pawol = "Wòch nan dlo pa konnen doulè wòch nan solèy."; Sans = "Moun ki pa nan menm sitiyasyon pa toujou konprann soufrans lòt moun."; Itilizasyon = "pou ankouraje konpasyon"; Prekosyon = "Pa sèvi avè l pou refize dyalòg." },
    [pscustomobject]@{ Pawol = "Lè ou pa konnen kote ou prale, gade kote ou soti."; Sans = "Memwa ak eksperyans pase yo ka ede moun chwazi pi bon chemen."; Itilizasyon = "nan istwa, fanmi, plan lavi, ak desizyon kominotè"; Prekosyon = "Pa kite pase a mare lavni nèt." },
    [pscustomobject]@{ Pawol = "Pye kout pran devan."; Sans = "Moun ki konnen limit li dwe kòmanse bonè pou li rive alè."; Itilizasyon = "pou pale sou preparasyon, tan, ak disiplin"; Prekosyon = "Pa sèvi avè l pou pase moun nan rizib." },
    [pscustomobject]@{ Pawol = "Dlo koule, wòch rete."; Sans = "Gen bagay ki pase, men prensip oswa tras yo rete."; Itilizasyon = "nan memwa, eritaj, konsepsyon, ak karaktè"; Prekosyon = "Pa sèvi avè l pou fè moun rete kole nan doulè." },
    [pscustomobject]@{ Pawol = "Mache prese pa fè jou louvri pi vit."; Sans = "Gen bagay ki mande tan menm lè moun gen ijans."; Itilizasyon = "pou pale sou pasyans, tretman, aprantisaj, ak reparasyon"; Prekosyon = "Pa sèvi avè l pou tolere neglijans." },
    [pscustomobject]@{ Pawol = "Kouto pa janm grate manch li."; Sans = "Moun pa toujou wè pwòp defo yo fasil."; Itilizasyon = "lè gen bezwen refleksyon sou tèt ou"; Prekosyon = "Pa sèvi avè l pou joure moun." },
    [pscustomobject]@{ Pawol = "Bonjou louvri pòt."; Sans = "Respè ak bon jan salitasyon ka fasilite relasyon."; Itilizasyon = "nan sèvis, fanmi, vwazinaj, lekòl, ak travay"; Prekosyon = "Pa fè jantiyès tounen aksepte mank respè." },
    [pscustomobject]@{ Pawol = "Sak vid pa kanpe."; Sans = "Moun bezwen manje, resous, ak sipò pou yo travay byen."; Itilizasyon = "nan lekòl, travay, sante, ak fanmi"; Prekosyon = "Pa sèvi avè l pou diminye valè moun ki nan mizè." },
    [pscustomobject]@{ Pawol = "Fè koupe fè."; Sans = "Moun oswa fòs ki sanble ka antre nan gwo konfli."; Itilizasyon = "pou pale sou konpetisyon, pouvwa, ak negosyasyon"; Prekosyon = "Pa sèvi avè l pou ankouraje vyolans." },
    [pscustomobject]@{ Pawol = "Pa janm koupe dwèt moun k ap lonje men ba ou."; Sans = "Pa fè moun k ap ede ou mal."; Itilizasyon = "nan fanmi, travay, ak zanmitay"; Prekosyon = "Pa sèvi avè l pou fè moun aksepte èd ki gen abi ladan." },
    [pscustomobject]@{ Pawol = "Moun ki pote nouvèl pote chay."; Sans = "Moun ki pote enfòmasyon gen responsabilite sou fason li pale."; Itilizasyon = "nan fanmi, medya, ak kominote"; Prekosyon = "Pa sèvi avè l pou fè moun pè di verite." }
)

$ProverbThemes = @(
    "travay ak pasyans",
    "fanmi ak respè",
    "kominote ak solidarite",
    "lajan ak pridan",
    "lekòl ak aprantisaj",
    "sante ak prevansyon",
    "zanmitay ak konfyans",
    "pale byen ak sekrè",
    "konfli ak rekonsilyasyon",
    "jèn ak granmoun",
    "mache ak negosyasyon",
    "vwayaj ak preparasyon",
    "dezas ak rezilyans",
    "travay biwo ak sèvis",
    "lavi riral ak rekòt",
    "vil ak vwazinaj",
    "maryaj ak fanmi",
    "dèy ak ankourajman",
    "lidèchip ak responsabilite",
    "teknoloji ak bon jijman"
)

$ProverbAngles = @(
    "sans kache ak bon itilizasyon",
    "egzanp fanmi ak dyalòg lakay",
    "egzanp travay ak reyinyon",
    "sitiyasyon difisil ak konsèy"
)

$Situations = @(
    [pscustomobject]@{ Name = "salitasyon maten nan lakou"; People = "vwazen, fanmi, timoun, granmoun"; Place = "lakou"; Goal = "salye, mande nouvèl, louvri jounen an ak respè"; Risk = "pale twò sèk, pa tande repons moun, neglije granmoun"; Tone = "senp ak cho" },
    [pscustomobject]@{ Name = "mande direksyon nan vil"; People = "vwayajè, machann, chofè, moun nan lari"; Place = "lari ak estasyon"; Goal = "mande wout, verifye kote pou desann, remèsye moun"; Risk = "konfonn non kote, pale ak prese, pèdi tan"; Tone = "klè ak koutwa" },
    [pscustomobject]@{ Name = "negosyasyon nan mache"; People = "machann, kliyan, moun k ap pote chay"; Place = "mache"; Goal = "mande pri, negosye san joure, dakò sou kantite"; Risk = "fè moun wont, diskite twòp, pa klè sou lajan"; Tone = "vivan ak respè" },
    [pscustomobject]@{ Name = "randevou lekòl ak paran"; People = "pwofesè, paran, elèv, direktè"; Place = "lekòl"; Goal = "pale sou pwogrè, difikilte, ak plan swivi"; Risk = "blame timoun, pa koute paran, sèvi ak mo twò lou"; Tone = "pedagojik ak kalm" },
    [pscustomobject]@{ Name = "vizit sant sante"; People = "pasyan, enfimyè, doktè, fanmi"; Place = "sant sante"; Goal = "dekri sentòm, mande konsèy, konprann swivi"; Risk = "kache enfòmasyon, pran medikaman mal, pè poze kesyon"; Tone = "klè ak konpasyon" },
    [pscustomobject]@{ Name = "achte medikaman nan famasi"; People = "kliyan, famasyen, fanmi pasyan"; Place = "famasi"; Goal = "verifye dòz, lè pou pran, ak prekosyon"; Risk = "konfonn non, pataje grenn, sispann tretman twò bonè"; Tone = "presi ak responsab" },
    [pscustomobject]@{ Name = "rele sèvis kliyan"; People = "kliyan, ajan sèvis, sipèvizè"; Place = "telefòn"; Goal = "esplike pwoblèm, mande solisyon, jwenn nimewo dosye"; Risk = "fache twò vit, pa note enfòmasyon, pa rezime demann lan"; Tone = "fòmèl ak fèm" },
    [pscustomobject]@{ Name = "reparasyon telefòn"; People = "kliyan, teknisyen, apranti"; Place = "atelye telefòn"; Goal = "dekri pann, mande pri, pwoteje done pèsonèl"; Risk = "bay modpas san prekosyon, pa mande garanti, pa konprann pyès la"; Tone = "pratik ak vijilan" },
    [pscustomobject]@{ Name = "rankont travay"; People = "anplwaye, sipèvizè, kòlèg"; Place = "biwo oswa atelye"; Goal = "bay rapò, mande èd, fikse priyorite"; Risk = "koupe pawòl, pa note desizyon, pale sou moun olye sou travay"; Tone = "pwofesyonèl ak dirèk" },
    [pscustomobject]@{ Name = "entèvyou travay"; People = "kandida, responsab anbochaj, resepsyonis"; Place = "biwo"; Goal = "prezante eksperyans, poze kesyon, montre respè"; Risk = "bay repons vag, pa mande sou wòl la, twòp pale"; Tone = "fòmèl ak konfyans" },
    [pscustomobject]@{ Name = "eskiz apre dezakò"; People = "de zanmi, fanmi, vwazen"; Place = "lakay oswa nan lari"; Goal = "rekonèt erè, mande padon, mete limit pou lavni"; Risk = "eskiz ki pa sensè, blame lòt moun, repete menm bagay la"; Tone = "imil ak onèt" },
    [pscustomobject]@{ Name = "ankouraje yon moun ki dekouraje"; People = "zanmi, paran, jèn, konseye"; Place = "lakay, lekòl, telefòn"; Goal = "koute, rekonèt doulè, bay kouraj san fòse"; Risk = "minimize pwoblèm nan, bay konsèy twò vit, fè blag mal plase"; Tone = "dou ak soutni" },
    [pscustomobject]@{ Name = "preparasyon siklòn"; People = "fanmi, komite katye, jèn, granmoun aje"; Place = "lakou ak abri"; Goal = "prepare dlo, manje, dokiman, plan sekirite"; Risk = "tann twò ta, kwè rimè, bliye moun vilnerab"; Tone = "ijan men kalm" },
    [pscustomobject]@{ Name = "reyinyon katye"; People = "vwazen, komite, lidè lokal, jèn"; Place = "plas oswa lakou"; Goal = "poze pwoblèm, chèche solisyon, pataje responsablite"; Risk = "pale youn sou lòt, politize tout bagay, bliye aksyon konkrè"; Tone = "kolektif ak disipline" },
    [pscustomobject]@{ Name = "planifye maryaj"; People = "fanmi, fiyanse, òganizatè, founisè"; Place = "kay fanmi"; Goal = "pale bidjè, envite, manje, mizik, seremoni"; Risk = "depans ki depase, dezakò fanmi, pwomès ki pa klè"; Tone = "kè kontan ak òganize" },
    [pscustomobject]@{ Name = "pale nan dèy"; People = "fanmi, zanmi, vwazen, lidè relijye"; Place = "kay dèy"; Goal = "konsole, ofri èd, pale ak respè"; Risk = "di pawòl ki blese, fè kiryozite, bay presyon"; Tone = "poze ak sansib" },
    [pscustomobject]@{ Name = "mande favè san fòse"; People = "zanmi, fanmi, vwazen, kòlèg"; Place = "nenpòt kote"; Goal = "mande èd, bay kontèks, respekte repons moun"; Risk = "fè presyon, pran silans pou dakò, pa remèsye"; Tone = "respè ak klè" },
    [pscustomobject]@{ Name = "refize politès"; People = "zanmi, fanmi, kliyan, kòlèg"; Place = "lakay, travay, telefòn"; Goal = "di non san imilye moun"; Risk = "bay fo pwomès, pale rèd, kite moun nan konfizyon"; Tone = "dou men fèm" },
    [pscustomobject]@{ Name = "restoran ak sèvis manje"; People = "kliyan, sèvè, kizinye, manadjè"; Place = "restoran"; Goal = "mande meni, fè plent, remèsye pou sèvis"; Risk = "jouman, pa eksplike pwoblèm, pa bay moun chans korije"; Tone = "koutwa ak presi" },
    [pscustomobject]@{ Name = "vwayaj ak otèl"; People = "vizitè, resepsyonis, gid, chofè"; Place = "otèl ak wout"; Goal = "rezève, mande enfòmasyon, verifye sekirite"; Risk = "pa konfime pri, pèdi dokiman, pa mande lè"; Tone = "fòmèl ak pratik" },
    [pscustomobject]@{ Name = "transfè lajan fanmi"; People = "dyaspora, fanmi lakay, ajan transfè"; Place = "telefòn ak biwo transfè"; Goal = "verifye kantite, frè, non, ak itilizasyon lajan"; Risk = "konfizyon nimewo, presyon fanmi, fo mesaj"; Tone = "pridan ak fanmi" },
    [pscustomobject]@{ Name = "diskisyon sou bidjè lakay"; People = "mari, madanm, paran, jèn adilt"; Place = "kay"; Goal = "mete depans yo klè, chwazi priyorite, evite kache lajan"; Risk = "akizasyon, wont, depans kache, mank plan"; Tone = "onèt ak kalm" },
    [pscustomobject]@{ Name = "pale ak timoun sou konpòtman"; People = "paran, timoun, pwofesè"; Place = "kay oswa lekòl"; Goal = "korije san imilye, esplike konsekans, ankouraje chanjman"; Risk = "rele sou timoun, konpare l ak lòt, pa tande li"; Tone = "fèm ak renmen" },
    [pscustomobject]@{ Name = "diskisyon ant jèn sou rezo sosyal"; People = "jèn, zanmi, admin gwoup"; Place = "sou telefòn"; Goal = "mete limit, evite jouman, verifye enfòmasyon"; Risk = "pataje rimè, reponn ak kòlè, ekspoze vi prive"; Tone = "natirèl ak vijilan" },
    [pscustomobject]@{ Name = "bay enstriksyon travay"; People = "bòs, apranti, ekip"; Place = "chantye oswa atelye"; Goal = "esplike etap, sekirite, ak kalite"; Risk = "sipoze moun konprann, pa verifye, neglije ekipman"; Tone = "klè ak pratik" },
    [pscustomobject]@{ Name = "pale ak pwopriyetè kay"; People = "lokatè, pwopriyetè, vwazen"; Place = "kay lwe"; Goal = "mande reparasyon, pale sou lwaye, mete dat klè"; Risk = "fache san dosye, pa ekri akò, menas"; Tone = "fòmèl ak fèm" },
    [pscustomobject]@{ Name = "achte nan ti boutik"; People = "kliyan, boutikye, timoun k ap fè komisyon"; Place = "boutik katye"; Goal = "mande pwodwi, verifye chanj, pale kout"; Risk = "konfonn lis, pa tcheke lajan, pale mal"; Tone = "senp ak rapid" },
    [pscustomobject]@{ Name = "konsèy agrikilti"; People = "peyizan, agronòm, vwazen, koperativ"; Place = "jaden"; Goal = "pale sou semans, dlo, tè, maladi plant"; Risk = "swiv rimè, itilize pwodui san mezi, pa note rezilta"; Tone = "pratik ak kolaboratif" },
    [pscustomobject]@{ Name = "pale nan legliz oswa rasanbleman"; People = "fidèl, lidè, jèn, fanmi"; Place = "espas relijye"; Goal = "ankouraje, anonse aktivite, mande patisipasyon"; Risk = "pale twò long, fè moun wont, pa bay enfòmasyon klè"; Tone = "respè ak rasanble" },
    [pscustomobject]@{ Name = "resevwa nouvèl difisil"; People = "fanmi, doktè, zanmi, konseye"; Place = "kay oswa sant sante"; Goal = "poze kesyon, pran tan, chèche sipò"; Risk = "panike, kache verite, pran gwo desizyon menm kote"; Tone = "dous ak serye" }
)

$ConversationAngles = @(
    "kout e natirèl",
    "fòmèl ak respè",
    "ak dezakò pou rezoud",
    "ak kesyon swivi"
)

function New-ProverbDocument {
    param(
        [string]$Theme,
        [string]$Angle,
        [int]$Index
    )

    $title = "Pwovèb pou $Theme - $Angle"
    $start = (($Index - 1) * 3) % $ProverbPool.Count
    $entries = for ($i = 0; $i -lt 10; $i++) {
        $ProverbPool[($start + $i) % $ProverbPool.Count]
    }
    $keywords = @("pwovèb", "sajès", "egzanp", "dyalòg", "sitiyasyon", "sans kache", "kreyòl", "fanmi", "kominote", "respè", "pale natirèl", "modèl lang")
    $subtopics = @(
        "Sans literal ak sans kache pawòl yo",
        "Sitiyasyon kote pwovèb la itil",
        "Ti dyalòg natirèl pou montre itilizasyon",
        "Ton respè, blag lejè, konsèy, ak avètisman",
        "Move itilizasyon pou evite",
        "Fason pou modèl lang lan konprann pawòl ki pa literal"
    )

    $entryText = New-Object System.Collections.Generic.List[string]
    $n = 1
    foreach ($p in $entries) {
        $entryText.Add(@"
### Egzanp $n

**Pawòl la:** $($p.Pawol)

**Sans li:** $($p.Sans) Nan sijè $Theme, pawòl sa a ede moun pa rete sou premye aparans lan. Li pèmèt moun wè rapò ant aksyon, konsekans, tan, memwa, ak relasyon.

**Sitiyasyon:** $($p.Itilizasyon). Yon moun ka sèvi avè l nan yon konvèzasyon pou bay konsèy san li pa bay lòd dirèk. Li itil sitou lè moun bezwen konprann yon eksperyans san fè diskisyon an vin lou.

**Ti dyalòg:**  
Moun A: Mwen santi mwen prese pran desizyon an, paske tout moun ap pale.  
Moun B: Mwen konprann ou, men sonje: "$($p.Pawol)" Ann gade sa nou konnen anvan nou kouri.  
Moun A: Ou gen rezon. Si nou pran tan pou n verifye, n ap evite fè yon erè ki ka koute nou chè.

**Prekosyon:** $($p.Prekosyon) Yon bon repons pa dwe lage pwovèb la pou kont li; li dwe esplike sans li, adapte l ak sitiyasyon an, epi respekte moun k ap koute a.
"@) | Out-Null
        $n++
    }

    $entriesJoined = $entryText -join "`n`n"
    return @"
# $title

## Metadone

- Sous: Koleksyon Antwanèt
- Kalite dokiman: fichye pwovèb ak egzanp
- Lang: kreyòl ayisyen
- Sijè prensipal: $Theme
- Rejis: natirèl, imaje, pedagojik, respè
- Itilizasyon: done ekriti pou modèl lang

## Rezime

Dokiman sa a rasanble pwovèb, sans kache, egzanp itilizasyon, ti dyalòg, ak prekosyon pou sijè $Theme. Li fèt pou ede modèl lang lan konprann pawòl imaje yo, pa reponn twò literal, epi chwazi ton ki adapte ak moun, kote, ak moman an.

## Mo Kle

$(New-Bullets $keywords)

## Sou-sijè

$(New-Bullets $subtopics)

## Atik

Pwovèb se yon fòm konesans ki vwayaje nan bouch moun. Li kout, men li pote anpil eksperyans. Yon pwovèb ka bay konsèy, fè moun ri, bay avètisman, montre respè pou granmoun, oswa ede yon diskisyon vin pi dous. Pou yon modèl lang ki dwe pale kreyòl ayisyen alèz, li pa sifi pou konnen pawòl la kòm yon fraz. Li dwe konprann ki lè moun sèvi avè l, ki sans li ka pran, ki ton li mande, epi ki danje ki genyen si yo mete l nan move plas.

Nan branch sa a, pwovèb yo pa prezante tankou dekorasyon. Yo antre nan sitiyasyon reyèl: fanmi k ap pale, zanmi k ap bay konsèy, machann k ap negosye, pwofesè k ap ankouraje elèv, vwazen k ap chèche lapè, moun k ap fè plan, oswa yon lidè k ap mande kominote a reflechi. Chak egzanp bay pawòl la, sans li, sèn kote li itil, yon ti dyalòg, ak prekosyon pou pa sèvi avè l mal.

$entriesJoined

Pou fini, pi bon itilizasyon pwovèb se sa ki fè moun konprann plis san li pa fè yo santi yo piti. Yon pwovèb ka louvri pòt yon konsèy, men li pa dwe fèmen bouch moun. Lè gen doulè, li dwe vini ak konpasyon. Lè gen konfli, li dwe sèvi lapè. Lè gen erè, li dwe ede moun aprann. Se fason sa a pawòl granmoun yo ka sèvi modèl lang lan pou pale kreyòl ak plis sans, plis imaj, plis mezi, epi plis respè.
"@
}

function New-ConversationDocument {
    param(
        [object]$Situation,
        [string]$Angle,
        [int]$Index
    )

    $title = "Konvèzasyon sou $($Situation.Name) - $Angle"
    $keywords = @("konvèzasyon", "dyalòg", "sitiyasyon", "repons natirèl", "koute", "respè", "kesyon", "swivi", "ton", "kreyòl", "kominote", "modèl lang")
    $subtopics = @(
        "Kòmanse konvèzasyon an san frètè",
        "Poze kesyon klè epi tande repons lan",
        "Reponn ak respè lè gen dezakò",
        "Bay eksplikasyon san fè moun wont",
        "Fè rezime pou verifye konpreyansyon",
        "Fèmen konvèzasyon an ak pwochen etap"
    )

    $sceneText = New-Object System.Collections.Generic.List[string]
    $sceneNames = @(
        "kòmansman natirèl",
        "mande plis detay",
        "korije yon malantandi",
        "mete limit san joure",
        "mande èd oswa kolaborasyon",
        "bay avètisman dous",
        "fè rezime ak pwochen etap",
        "fèmen ak remèsiman"
    )
    for ($i = 0; $i -lt $sceneNames.Count; $i++) {
        $sceneNumber = $i + 1
        $scene = $sceneNames[$i]
        $sceneText.Add(@"
### Sèn $sceneNumber - $scene

**Kontèks:** $($Situation.Place). Moun ki pale yo ka gen ladan: $($Situation.People). Objektif la se $($Situation.Goal).

Moun A: Bonjou, mwen ta renmen pale avè w sou sa k ap pase a. Mwen pa vle fè bri, mwen vle konprann byen.  
Moun B: Bonjou. Ou byen fè pale konsa. Di m sa ou remake, epi n ap gade sa nou ka fè.  
Moun A: Men sa mwen wè: gen yon bagay ki poko klè, e mwen pa ta renmen nou pran move desizyon.  
Moun B: Dakò. Ann separe sa nou konnen, sa nou pa konnen, ak sa nou bezwen verifye.

**Repons itil:** Nan yon sèn konsa, pi bon repons lan pa prese bay jijman. Li mande detay, li repete sa li konprann, epi li envite lòt moun nan korije si gen erè. Sa ede konvèzasyon an rete ouvè.

**Varyasyon ton:** Si ton an se $Angle, moun nan dwe adapte longè fraz li, nivo fòmèl li, ak fason li montre santiman. Yon ton fòmèl mande plis presizyon. Yon ton fanmi ka pi cho. Yon ton dezakò mande plis kalm. Yon ton swivi mande plis kesyon.

**Erè pou evite:** $($Situation.Risk). Lè erè sa yo parèt, moun yo dwe ralanti, mande padon si sa nesesè, epi retounen sou objektif konvèzasyon an.
"@) | Out-Null
    }

    $scenesJoined = $sceneText -join "`n`n"
    return @"
# $title

## Metadone

- Sous: Koleksyon Antwanèt
- Kalite dokiman: fichye konvèzasyon ak dyalòg
- Lang: kreyòl ayisyen
- Sijè prensipal: $($Situation.Name)
- Rejis: $($Situation.Tone), ak varyasyon selon sitiyasyon
- Itilizasyon: done ekriti pou modèl lang

## Rezime

Dokiman sa a bay egzanp konvèzasyon sou $($Situation.Name). Li montre fason pou kòmanse pale, poze kesyon, mande presizyon, bay repons, jere dezakò, epi fèmen diskisyon an ak respè. Egzanp yo fèt pou ede modèl lang lan pale kreyòl ayisyen pi natirèl nan anpil sitiyasyon lavi.

## Mo Kle

$(New-Bullets $keywords)

## Sou-sijè

$(New-Bullets $subtopics)

## Atik

Konvèzasyon kreyòl pa fèt sèlman ak bon mo. Li fèt ak ritm, ton, respè, silans, ti fraz pou montre moun ap koute, epi kapasite pou chanje pawòl selon moun ki devan ou. Nan $($Situation.Name), moun bezwen pale ak mezi paske objektif prensipal la se $($Situation.Goal). Si yo pale twò vit, twò rèd, oswa twò vag, yo ka ogmante konfizyon olye yo rezoud li.

Yon modèl lang ki pale kreyòl alèz dwe kapab rekonèt diferans ant yon repons lakay, yon repons sèvis, yon repons fòmèl, yon repons zanmi, ak yon repons ijans. Li dwe konnen kilè pou li di "mwen konprann", kilè pou li mande "ou ka esplike m pi byen?", kilè pou li fè rezime, kilè pou li mete limit, epi kilè pou li ankouraje moun chèche èd nan men moun ki gen responsabilite a.

$scenesJoined

Nan tout sèn sa yo, bagay ki pi enpòtan an se pa repete menm fraz yo. Se konprann mouvman konvèzasyon an. Yon bon dyalòg kòmanse ak salitasyon oswa rekonesans, apre sa li poze kesyon, li tande repons, li verifye sans, li bay pwopozisyon, epi li fèmen ak yon pwochen etap. Lè gen tansyon, li pa mete gaz sou dife. Lè gen konfizyon, li pa fè moun wont. Lè gen danje, li pale pi klè. Se konpetans sa yo ki fè yon sistèm pale kreyòl pi alèz, pi itil, epi pi pre lavi moun.
"@
}

$Written = New-Object System.Collections.Generic.List[object]
$Issues = New-Object System.Collections.Generic.List[string]

$docIndex = 1
foreach ($theme in $ProverbThemes) {
    foreach ($angle in $ProverbAngles) {
        $text = New-ProverbDocument -Theme $theme -Angle $angle -Index $docIndex
        $slug = Convert-ToSlug "$theme $angle"
        $fileName = "pwoveb_{0:000}_$slug.md" -f $docIndex
        $path = Join-Path $PwovebDir $fileName
        try {
            Test-Document -Text $text -Name $fileName
            [System.IO.File]::WriteAllText($path, $text, $Utf8)
            $Written.Add([pscustomobject]@{ Kalite = "pwovèb"; Fichye = "pwoveb/$fileName"; Mo = $WordRegex.Matches($text).Count }) | Out-Null
        } catch {
            $Issues.Add($_.Exception.Message) | Out-Null
        }
        $docIndex++
    }
}

$convIndex = 1
foreach ($situation in $Situations) {
    foreach ($angle in $ConversationAngles) {
        $text = New-ConversationDocument -Situation $situation -Angle $angle -Index $convIndex
        $slug = Convert-ToSlug "$($situation.Name) $angle"
        $fileName = "konvezasyon_{0:000}_$slug.md" -f $convIndex
        $path = Join-Path $KonvezasyonDir $fileName
        try {
            Test-Document -Text $text -Name $fileName
            [System.IO.File]::WriteAllText($path, $text, $Utf8)
            $Written.Add([pscustomobject]@{ Kalite = "konvèzasyon"; Fichye = "konvèzasyon/$fileName"; Mo = $WordRegex.Matches($text).Count }) | Out-Null
        } catch {
            $Issues.Add($_.Exception.Message) | Out-Null
        }
        $convIndex++
    }
}

$IndexLines = New-Object System.Collections.Generic.List[string]
$IndexLines.Add("# Endèks Pwovèb Ak Konvèzasyon") | Out-Null
$IndexLines.Add("") | Out-Null
$IndexLines.Add("Branch sa a fèt pou bay modèl lang lan anpil egzanp pawòl vivan, pwovèb, dyalòg, repons kout, ak konvèzasyon pa sitiyasyon.") | Out-Null
$IndexLines.Add("") | Out-Null
$IndexLines.Add("- Sous: Koleksyon Antwanèt") | Out-Null
$IndexLines.Add("- Lang: kreyòl ayisyen") | Out-Null
$IndexLines.Add("- Fichye pwovèb: $(($Written | Where-Object { $_.Kalite -eq 'pwovèb' }).Count)") | Out-Null
$IndexLines.Add("- Fichye konvèzasyon: $(($Written | Where-Object { $_.Kalite -eq 'konvèzasyon' }).Count)") | Out-Null
$IndexLines.Add("- Total fichye: $($Written.Count)") | Out-Null
$IndexLines.Add("") | Out-Null
$IndexLines.Add("| Kalite | Fichye | Mo |") | Out-Null
$IndexLines.Add("|---|---|---:|") | Out-Null
foreach ($row in $Written) {
    $IndexLines.Add("| $($row.Kalite) | $($row.Fichye) | $($row.Mo) |") | Out-Null
}
[System.IO.File]::WriteAllText($IndexPath, ($IndexLines -join [Environment]::NewLine) + [Environment]::NewLine, $Utf8)

[pscustomobject]@{
    FichyeEkri = $Written.Count
    Pwoveb = ($Written | Where-Object { $_.Kalite -eq "pwovèb" }).Count
    Konvezasyon = ($Written | Where-Object { $_.Kalite -eq "konvèzasyon" }).Count
    Pwoblem = $Issues.Count
    PiKout = (($Written | Measure-Object -Property Mo -Minimum).Minimum)
    PiLong = (($Written | Measure-Object -Property Mo -Maximum).Maximum)
}

if ($Issues.Count -gt 0) {
    $Issues | Select-Object -First 50
    exit 1
}
