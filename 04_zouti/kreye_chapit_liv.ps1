$ErrorActionPreference = "Stop"

$Root = Resolve-Path -LiteralPath (Join-Path $PSScriptRoot "..")
$LivRoot = Join-Path $Root "01_korpis\liv"
$Utf8 = New-Object System.Text.UTF8Encoding($false)
$WordRegex = [regex]"\S+"

$CommonFrames = @(
    "Fondasyon {field} ann Ayiti",
    "Lang, vokabilè, ak fason moun pale de {field}",
    "Fanmi, lekòl, travay, ak kominote nan {field}",
    "Planifikasyon, objektif, ak desizyon nan {field}",
    "Zouti, materyèl, dosye, ak pratik nan {field}",
    "Risk, sekirite, ak prevansyon nan {field}",
    "Etik, respè, ak diyite moun nan {field}",
    "Ekonomi, depans, ak resous nan {field}",
    "Fòmasyon pwofesyonèl ak aprantisaj pratik nan {field}",
    "Wòl fanm, jèn, granmoun aje, ak moun andikape nan {field}",
    "Kominikasyon klè, konfyans, ak rezolisyon konfli nan {field}",
    "Teknoloji dijital, done, ak swivi nan {field}",
    "Kriz, ijans, ak adaptasyon kominotè nan {field}",
    "Dokimantasyon, mezi kalite, ak evalyasyon nan {field}",
    "Lidèchip lokal, òganizasyon, ak sèvis piblik nan {field}",
    "Relasyon ant tradisyon, inovasyon, ak chanjman nan {field}",
    "Ka pratik nan zòn riral, vil, ak dyaspora pou {field}",
    "Anviwònman, klima, ak kondisyon lavi nan {field}",
    "Lalwa, dwa, devwa, ak responsabilite nan {field}",
    "Vokabilè avanse, glosè, ak ekriti teknik nan {field}",
    "Erè komen, rimè, move abitid, ak koreksyon nan {field}",
    "Sistèm sipò, rezo kominotè, ak solidarite nan {field}",
    "Metòd rechèch, obsèvasyon, ak koute moun nan {field}",
    "Sèvis ki enklizif, aksesib, epi adapte ak lang kreyòl",
    "Kreye pwogram, atelye, ak materyèl edikatif pou {field}",
    "Evalye rezilta, aprann nan echèk, epi amelyore {field}",
    "Prepare jenerasyon k ap vini yo pou metrize {field}",
    "Koperasyon ant leta, prive, kominote, ak dyaspora nan {field}",
    "Senaryo reyalis ak dyalòg itil sou {field}",
    "Vizyon pou yon avni kote {field} sèvi tout moun"
)

$Liv01Chapters = @(
    "Fondasyon swen sante kominote ann Ayiti",
    "Lang sante nan fanmi, lekòl, mache, ak legliz",
    "Prevansyon maladi ak abitid lavi ki pwoteje kominote",
    "Dlo pwòp, ijyèn, twalèt, ak sekirite manje",
    "Sante manman, gwosès, ak swen apre akouchman",
    "Sante tibebe, timoun, ak adolesan",
    "Vaksinasyon, konfyans piblik, ak kominikasyon klè",
    "Nitrisyon, malnitrisyon, ak ekonomi manje lakay",
    "Maladi enfeksyon ak fason kominote reyaji san panik",
    "Sante mantal, chòk, lapenn, ak sipò sosyal",
    "Premye swen ak desizyon ijans",
    "Sant sante, lopital, famasi, ak chimen pasyan",
    "Lang doktè, enfimyè, ajan sante, ak fanmi pasyan",
    "Medikaman, preskripsyon, ak sekirite itilizasyon",
    "Maladi kwonik ak swivi alontèm",
    "Andikap, reyabilitasyon, ak aksè pou tout moun",
    "Vyolans, pwoteksyon, ak sante kominote",
    "Sante granmoun aje ak respè diyite",
    "Sante travayè, machann, peyizan, chofè, ak atizan",
    "Sante lekòl ak edikasyon timoun sou kò yo",
    "Sante nan moman dezas, siklòn, inondasyon, ak tranblemanntè",
    "Rimè, fo remèd, enfòmasyon medikal, ak verifikasyon",
    "Relasyon ant medsin modèn, remèd lakay, ak konfyans fanmi",
    "Dosye pasyan, vi prive, ak etik swen",
    "Finansman swen sante, depans fanmi, ak solidarite",
    "Wòl kominote dyaspora a nan sante fanmi",
    "Teknoloji mobil, mesaj sante, ak swivi a distans",
    "Fòmasyon ajan sante kominotè",
    "Mezire kalite swen san bliye moun",
    "Vizyon pou yon sistèm swen ki pale kreyòl ak respè"
)

$Books = @(
    [pscustomobject]@{
        Number = 1
        Id = "liv_01_sante_kominote_ak_medsin"
        Title = "Swen Sante Kominote ak Medsin ann Ayiti"
        Field = "swen sante kominote ak medsin"
        Subject = "sante kominote medsin prevansyon swen fanmi"
        People = "fanmi, ajan sante, enfimyè, doktè, pwofesè, machann, jèn, granmoun aje"
        Places = "kay, sant sante, lopital, lekòl, mache, legliz, lakou, zòn riral, katye lavil"
        Tools = "dosye pasyan, mesaj sante, afich, telefòn, medikaman, ekipman ijyèn, kalandriye swivi"
        Risks = "rimè, reta nan swen, move itilizasyon medikaman, depans twòp, panik, baryè lang, mank swivi"
        Values = "diyite, konfyans, prevansyon, vi prive, solidarite, presizyon, respè pou pasyan"
        Chapters = $Liv01Chapters
    },
    [pscustomobject]@{
        Number = 2
        Id = "liv_02_edikasyon_ak_lang_manman"
        Title = "Edikasyon ak Lang Manman"
        Field = "edikasyon ak lang manman"
        Subject = "lekòl pedagoji aprantisaj kreyòl"
        People = "elèv, pwofesè, paran, direktè, konseye pedagojik, kominote, ekriven, etidyan"
        Places = "sal klas, lakou lekòl, bibliyotèk, kay, legliz, sant fòmasyon, inivèsite, gwoup etid"
        Tools = "liv, kaye, tablo, kesyon, jwèt aprantisaj, lekti, evalyasyon, istwa, diksyonè"
        Risks = "wont lang, echèk lekòl, aprantisaj pa kè, baryè lekti, inegalite, pinisyon, materyèl ki pa adapte"
        Values = "dwa pou aprann, respè lang manman, pasyans, kiryozite, jistis, ankourajman, klète"
        Chapters = $null
    },
    [pscustomobject]@{
        Number = 3
        Id = "liv_03_agrikilti_ak_ekonomi_peyizan"
        Title = "Agrikilti ak Ekonomi Peyizan"
        Field = "agrikilti ak ekonomi peyizan"
        Subject = "tè dlo rekòt koperativ manje"
        People = "peyizan, fanmi, agronòm, machann, koperativ, jèn riral, elvè, achtè"
        Places = "jaden, mòn, plenn, ravin, mache, depo, sous dlo, lakou, sant agrikòl"
        Tools = "semans, zouti, wouze, depo, konpost, kalandriye rekòt, bèt, tè, kredi, chimen mache"
        Risks = "sechrès, inondasyon, ewozyon, maladi plant, pri ki bese, entèmedyè ki pwofite, pèt rekòt"
        Values = "sekirite alimantè, respè tè, travay kolektif, jistis pri, swen dlo, eritaj peyizan"
        Chapters = $null
    },
    [pscustomobject]@{
        Number = 4
        Id = "liv_04_finans_blokchen_ak_ekonomi_ayiti"
        Title = "Finans Blòkchèn ak Ekonomi Ayiti"
        Field = "finans, blòkchèn, ak ekonomi Ayiti"
        Subject = "lajan risk mache bank dijital"
        People = "fanmi, machann, antreprenè, dyaspora, kliyan, bankye, koperativ, jèn teknoloji"
        Places = "mache, bank, telefòn mobil, ti biznis, kay fanmi, dyaspora, fwontyè, sèvis transfè"
        Tools = "bidjè, bous dijital, kle sekirite, kontra, dosye tranzaksyon, pri, echanj, plan ekonomi"
        Risks = "fwod, pèt kle, move pwomès pwofi, dèt, volatilite, mank konpreyansyon, vòl enfòmasyon"
        Values = "pridans, transparans, edikasyon finansye, sekirite, onètete, pwoteksyon fanmi"
        Chapters = $null
    },
    [pscustomobject]@{
        Number = 5
        Id = "liv_05_leta_lalwa_ak_jistis"
        Title = "Leta, Lalwa, ak Jistis"
        Field = "leta, lalwa, ak jistis"
        Subject = "dwa devwa sèvis piblik jistis"
        People = "sitwayen, jij, avoka, majistra, ajan leta, kominote, temwen, viktim"
        Places = "tribinal, meri, komisarya, biwo leta, katye, lekòl, asanble kominotè, achiv"
        Tools = "lwa, kontra, plent, dosye, temwayaj, kat idantite, pwosedi, desizyon, rapò"
        Risks = "abi pouvwa, reta, koripsyon, fo papye, vyolans, laperèz, inegalite devan sèvis"
        Values = "dwa moun, jistis, responsablite, transparans, patisipasyon, lapè, respè lalwa"
        Chapters = $null
    },
    [pscustomobject]@{
        Number = 6
        Id = "liv_06_istwa_eritaj_ak_idantite"
        Title = "Istwa, Eritaj, ak Idantite Ayiti"
        Field = "istwa, eritaj, ak idantite Ayiti"
        Subject = "memwa revolisyon kilti idantite"
        People = "zansèt, fanmi, istoryen, pwofesè, atis, jèn, kominote, dyaspora"
        Places = "lakou, lekòl, mize, fò, simityè, mòn, vil istorik, espas seremoni, achiv fanmi"
        Tools = "temwayaj, chante, dokiman, objè, foto, kat, pawòl granmoun, liv, rit, non kote"
        Risks = "bliye memwa, move entèpretasyon, mepri kilti, divizyon, istwa ki sèvi enterè etwat"
        Values = "memwa, fyète, verite, respè zansèt, solidarite, libète, idantite"
        Chapters = $null
    },
    [pscustomobject]@{
        Number = 7
        Id = "liv_07_dezas_ijans_ak_rezilyans"
        Title = "Dezas, Ijans, ak Rezilyans Kominote"
        Field = "dezas, ijans, ak rezilyans kominote"
        Subject = "siklòn tranblemanntè sekou preparasyon"
        People = "fanmi, komite katye, sekouris, lekòl, lopital, meri, jèn, moun aje"
        Places = "kay, abri, ravin, bò lanmè, mòn, lekòl, sant sante, wout, plas piblik"
        Tools = "plan ijans, sak sekou, radyo, lis fanmi, kat risk, dlo, manje, medikaman, abri"
        Risks = "siklòn, tranblemanntè, inondasyon, glisman tè, dife, panik, rimè, blokaj wout"
        Values = "preparasyon, solidarite, kalm, verifikasyon, swen pou vilnerab, rapidite, disiplin"
        Chapters = $null
    },
    [pscustomobject]@{
        Number = 8
        Id = "liv_08_teknoloji_dijital_ak_entelijans_atifisyel"
        Title = "Teknoloji Dijital ak Entèlijans Atifisyèl"
        Field = "teknoloji dijital ak entèlijans atifisyèl"
        Subject = "lojisyèl done sekirite zouti dijital"
        People = "itilizatè, devlopè, pwofesè, etidyan, antreprenè, teknisyen, fanmi, kominote"
        Places = "telefòn, òdinatè, lekòl, biwo, mache, rezo, sant done, atelye teknoloji"
        Tools = "lojisyèl, done, modpas, sovgad, aplikasyon, rezo, mesaj, algorit, modèl lang"
        Risks = "vòl done, fo nouvèl, depandans, move modpas, patipri, siveyans, pèt travay san preparasyon"
        Values = "sekirite, aksè, klète, vi prive, responsabilite, aprantisaj, itilite sosyal"
        Chapters = $null
    },
    [pscustomobject]@{
        Number = 9
        Id = "liv_09_medya_mizik_ak_kilti"
        Title = "Medya, Mizik, ak Kilti Ayisyen"
        Field = "medya, mizik, ak kilti ayisyen"
        Subject = "radyo televizyon mizik jounalis fim"
        People = "jounalis, mizisyen, animatè, kreyatè, piblik, atis, fanatik, kominote"
        Places = "radyo, estidyo, sèn, lari, lakou, rezo sosyal, teyat, fèt, lekòl"
        Tools = "mikwofòn, kamera, chante, rit, afich, montaj, atik, entèvyou, achiv, son"
        Risks = "fo nouvèl, jouman, kopi san dwa, eksplwatasyon atis, bri twòp, mesaj ki blese"
        Values = "verite, kreyativite, respè dwa otè, memwa kilti, lang kreyòl, responsabilite piblik"
        Chapters = $null
    },
    [pscustomobject]@{
        Number = 10
        Id = "liv_10_metye_pratik_ak_enfrastrikti"
        Title = "Metye Pratik ak Enfrastrikti"
        Field = "metye pratik ak enfrastrikti"
        Subject = "mekanik chapant dlo elektrisite batiman"
        People = "bòs, apranti, enjenyè, kliyan, fanmi, teknisyen, ouvriye, kominote"
        Places = "chantye, atelye, kay, wout, pon, sous dlo, rezo elektrik, mache, depo materyo"
        Tools = "zouti, plan, mezi, materyo, ekipman sekirite, kontra, antretyen, pyès, nivo, kab"
        Risks = "aksidan, move konstriksyon, kouran danjere, dlo sal, materyo febli, depans kache"
        Values = "sekirite, presizyon, aprantisaj metye, onètete, antretyen, kalite, sèvis dirab"
        Chapters = $null
    }
)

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
    $s = [regex]::Replace($s, "[^a-z0-9]+", "_")
    $s = $s.Trim("_")
    if ($s.Length -gt 70) {
        $s = $s.Substring(0, 70).Trim("_")
    }
    return $s
}

function Get-Chapters {
    param([object]$Book)

    if ($Book.Chapters) {
        return $Book.Chapters
    }

    $chapters = New-Object System.Collections.Generic.List[string]
    foreach ($frame in $CommonFrames) {
        $chapters.Add($frame.Replace("{field}", $Book.Field)) | Out-Null
    }
    return $chapters.ToArray()
}

function New-Bullets {
    param([string[]]$Items)
    return (($Items | ForEach-Object { "- $_" }) -join "`n")
}

function New-Keywords {
    param(
        [object]$Book,
        [string]$ChapterTitle
    )

    $items = New-Object System.Collections.Generic.List[string]
    foreach ($raw in @($Book.Field, $Book.Subject, $ChapterTitle, $Book.People, $Book.Tools, $Book.Values)) {
        foreach ($token in [regex]::Split($raw.ToLowerInvariant(), "[,; ]+")) {
            $word = $token.Trim(" .")
            if ($word.Length -gt 4 -and -not $items.Contains($word)) {
                $items.Add($word) | Out-Null
            }
            if ($items.Count -ge 16) { break }
        }
        if ($items.Count -ge 16) { break }
    }
    return $items.ToArray()
}

function Clean-Paragraph {
    param([string]$Text)
    return (($Text -replace "\s+", " ").Trim())
}

function New-ChapterBody {
    param(
        [object]$Book,
        [int]$Number,
        [string]$ChapterTitle
    )

    $field = $Book.Field
    $liv = $Book.Title
    $people = $Book.People
    $places = $Book.Places
    $tools = $Book.Tools
    $risks = $Book.Risks
    $values = $Book.Values
    $lowerTitle = $ChapterTitle.ToLowerInvariant()
    $lowerField = $field.ToLowerInvariant()

    $paragraphs = @(
@"
Chapit sa a antre nan $lowerTitle kòm yon pati enpòtan nan liv $liv. Objektif li se bay yon baz solid pou moun ki vle konprann sijè a nan lang kreyòl ayisyen, ak egzanp ki soti nan lavi reyèl. Lè yon domèn ekri nan lang moun sèvi chak jou, li vin pi fasil pou poze kesyon, konpare eksperyans, esplike danje, epi pran desizyon san wont. Se poutèt sa chapit la pa rete nan definisyon kout; li mete mo kle yo nan sitiyasyon, li bay rezon, li montre konsekans, epi li mete aksan sou sa ki itil pou fanmi, lekòl, travay, kominote, ak enstitisyon.
"@,
@"
Nan kontèks Ayiti, $lowerField pa janm yon bagay ki izole. Li mare ak lajan, tan, wout, kouran, dlo, sekirite, konfyans, lang, ak relasyon sosyal. Moun ki patisipe yo se $people. Yo pa tout gen menm fòmasyon, menm pouvwa, oswa menm aksè ak resous, men yo tout pote yon moso eksperyans. Yon liv long dwe aprann modèl lang lan wè diferans sa yo. Li dwe montre kijan yon menm lide ka parèt nan bouch yon paran, yon pwofesè, yon travayè, yon espesyalis, yon jèn, oswa yon lidè kominotè.
"@,
@"
Premye etap la se bay mo yo sans. Nan chapit sa a, vokabilè a dwe ede lektè a konprann sa k ap fèt, kiyès ki fè li, poukisa li fèt, ak ki siy ki montre travay la mache byen. Mo teknik yo pa dwe lage tankou baryè. Yo dwe vini ak egzanp, ak konparezon, ak fraz ki kapab tounen kesyon natirèl. Lè yon moun tande yon mo nouvo, li dwe kapab mande: Ki bagay sa a touche? Ki pwoblèm li ede rezoud? Ki risk li genyen? Ki moun ki dwe patisipe? Ki prèv ki montre rezilta a serye?
"@,
@"
Espas kote sijè a pran lavi yo anpil: $places. Chak espas gen kondisyon pa li. Sa ki mache nan yon sal klas pa toujou mache nan yon lakou. Sa ki mache nan yon biwo ki gen kouran pa toujou mache nan yon zòn ki gen pann souvan. Sa ki parèt senp pou moun ki gen telefòn ak koneksyon ka difisil pou moun ki pa gen zouti sa yo. Se poutèt sa bon analiz la dwe gade kote moun yo ye, sa yo genyen, sa yo pa genyen, ak fason yo deja òganize lavi yo.
"@,
@"
Zouti ak materyèl yo gen plas yo tou: $tools. Men zouti pa ranplase metòd. Yon zouti ka ede si moun konnen poukisa yo sèvi avè l, kijan pou yo verifye li, kijan pou yo kenbe li, epi kijan pou yo esplike rezilta li bay. Lè zouti vin chè, ra, oswa difisil pou repare, kominote a bezwen lòt chwa ki pi senp. Bon planifikasyon pa mande sèlman achte materyèl; li mande konnen ki moun ki pral sèvi avè l, ki moun ki pral okipe antretyen, ki kote l ap rete, epi ki jan yo pral mezire itilite li.
"@,
@"
Yon chapit pwofon dwe pale sou risk san li pa fè moun pè. Nan domèn sa a, risk yo ka gen ladan $risks. Risk pa toujou parèt touswit. Genyen ki grandi dousman: yon move abitid, yon fo enfòmasyon, yon mank swivi, yon ti erè ki repete, yon pwomès ki pa respekte, oswa yon sèvis ki pa tande moun. Pale de risk vle di bay moun kapasite pou prevwa, pou poze bon kesyon, pou mande prèv, epi pou sispann yon pratik lè li kòmanse bay siy danje.
"@,
@"
Etik la se zo rèl do chapit la. Valè tankou $values pa dwe parèt sèlman nan lis bèl pawòl. Yo dwe gide fason moun pran desizyon. Respè vle di moun pa sèvi ak konesans pou imilye lòt moun. Transparans vle di moun esplike sa yo konnen, sa yo pa konnen, ak limit travay yo. Responsabilite vle di moun pa lage konsekans yo sou zepòl moun ki pi fèb. Lè etik la klè, yon domèn vin pi itil, paske li pwoteje konfyans ki nesesè pou tout lòt bagay mache.
"@,
@"
Pou aprann sijè a, moun bezwen wè etap yo. Yo bezwen konnen kisa pou obsève anvan aksyon an, kisa pou fè pandan aksyon an, kisa pou verifye apre, epi ki jan pou korije erè. Yon bon metòd ka kòmanse ak yon kesyon senp: ki pwoblèm nou ap eseye rezoud? Apre sa li gade resous ki la, moun ki disponib, tan ki nesesè, ak konsekans posib. Lè etap yo ekri an kreyòl klè, yo vin tounen yon zouti pou fòmasyon, pou reyinyon, pou atelye, ak pou dyalòg ant jenerasyon.
"@,
@"
Nan anpil kominote, pi gwo konesans la pa toujou ekri. Li nan bouch granmoun, nan men atizan, nan abitid machann, nan eksperyans pwofesè, nan fason paran pran swen timoun, nan jan jèn sèvi ak telefòn, nan chante, nan pwovèb, nan obsèvasyon moun ki travay chak jou. Chapit sa a ankouraje ekri konesans sa yo san fè yo pèdi natirèl yo. Lè konesans oral antre nan ekriti ak respè, li pa vin pi pòv; li vin pi fasil pou pataje, verifye, amelyore, epi pase bay lòt moun.
"@,
@"
Dokimantasyon se yon lòt pwen ki merite atansyon. Ekri dat, non moun ki patisipe, desizyon ki pran, materyèl ki sèvi, pwoblèm ki parèt, ak rezilta ki jwenn pa yon travay vid. Se fason pou memwa pa disparèt. Se fason pou evite menm erè a repete. Se fason pou yon lòt moun antre nan travay la san li pa oblije devine tout bagay. Nan lang kreyòl, dokiman yo ka rete klè, kout, epi itil, sitou lè yo sèvi ak tit, lis, egzanp, ak fraz ki pa twò lou.
"@,
@"
Ekonomi sijè a dwe parèt tou. Chak desizyon gen pri, menm lè moun pa wè lajan an touswit. Gen pri materyèl, pri tan, pri transpò, pri fòmasyon, pri antretyen, pri erè, ak pri reta. Yon bon liv pa dwe fè moun kwè solisyon yo tonbe fasil. Li dwe montre kijan pou mezire depans, kijan pou chwazi sa ki pi ijan, kijan pou pa gaspiye, epi kijan pou chèche patenarya san pèdi diyite. Lè ekonomi an byen esplike, moun pran desizyon ki pi solid.
"@,
@"
Kominikasyon klè se youn nan pi gwo fòs chapit la. Gen pawòl ki dwe sèvi pou mande enfòmasyon, pawòl pou bay avètisman, pawòl pou esplike yon rezilta, pawòl pou di gen limit, ak pawòl pou chèche konsantman. Yon moun ka di: ann gade sa nou konnen deja; ann separe rimè ak sa nou ka verifye; ann mete moun ki pi vilnerab yo nan mitan plan an; ann tounen sou desizyon an apre kèk jou pou wè si li mache. Fraz konsa fè konesans lan antre nan lavi.
"@,
@"
Teknoloji ka soutni $lowerField, men li dwe rete anba kontwòl moun. Telefòn, tablo, mesaj, aplikasyon, foto, achiv, oswa aparèy mezi ka ede rasanble enfòmasyon. Men yo pa dwe fè moun bliye vi prive, konfyans, ak verifikasyon. Lè done antre nan yon zouti, moun dwe konnen kiyès ki wè yo, poukisa yo sèvi, ki jan yo pwoteje, epi ki sa k ap fèt si gen erè. Yon chapit ki pale de teknoloji dwe toujou raple ke zouti ki pi modèn lan pa ranplase bon jijman.
"@,
@"
Pou ansèyman, chapit sa a ka sèvi ak twa kalite egzèsis. Premye a se obsèvasyon: mande lektè a dekri yon sitiyasyon nan zòn li. Dezyèm nan se analiz: mande li idantifye moun ki patisipe, risk ki la, zouti ki disponib, ak solisyon posib. Twazyèm nan se dyalòg: fè de oswa twa moun pale sou menm pwoblèm nan ak respè. Egzèsis sa yo ede moun aprann pa sèlman reponn, men poze kesyon ki pi bon.
"@,
@"
Pou yon modèl lang ki fèt pou sèvi Ayiti, kalite chapit sa a gen anpil valè. Li bay fraz long, fraz kout, definisyon, avètisman, rezònman, lis, egzanp, ak sitiyasyon kote moun bezwen klète. Li montre kijan kreyòl ayisyen kapab pale sou sijè pwofon san li pa pèdi chalè moun. Li montre tou kijan yon repons dwe evite awogans. Lè gen dout, li dwe ankouraje verifikasyon, mande plis enfòmasyon, epi respekte limit li. Lang lan vin yon zouti pou ede moun reflechi.
"@,
@"
Konklizyon chapit la se yon envitasyon pou aji ak plis presizyon. $ChapterTitle pa dwe rete yon sijè pou kèk espesyalis sèlman. Li dwe tounen konesans ki sikile nan fanmi, lekòl, travay, sèvis piblik, ak espas kominotè. Lè moun gen mo pou dekri pwoblèm yo, yo gen plis chans pou òganize solisyon. Lè yo gen egzanp ki sanble ak lavi yo, yo konprann pi vit. Lè yo santi lang yo respekte, yo patisipe plis. Se konsa liv $liv ka sèvi kòm yon baz solid pou aprantisaj, ekriti, ak aksyon.
"@
    )

    return (($paragraphs | ForEach-Object { Clean-Paragraph $_ }) -join "`n`n")
}

function New-ChapterDocument {
    param(
        [object]$Book,
        [int]$Number,
        [string]$ChapterTitle
    )

    $numberText = "{0:00}" -f $Number
    $keywords = New-Keywords -Book $Book -ChapterTitle $ChapterTitle
    $keywordText = New-Bullets $keywords
    $subtopics = @(
        "Definisyon ak limit chapit la",
        "Vokabilè kreyòl ki nesesè pou sijè a",
        "Wòl fanmi, kominote, enstitisyon, ak pwofesyonèl",
        "Risk, prevansyon, sekirite, ak etik",
        "Egzanp Ayiti, zòn riral, vil, ak dyaspora",
        "Metòd aprantisaj, dokimantasyon, ak evalyasyon",
        "Teknoloji, vi prive, done, ak bon jijman",
        "Kesyon pou refleksyon ak aplikasyon pratik"
    )
    $subtopicText = New-Bullets $subtopics
    $body = New-ChapterBody -Book $Book -Number $Number -ChapterTitle $ChapterTitle
    $lowerTitle = $ChapterTitle.ToLowerInvariant()

    return @"
# Chapit $numberText - $ChapterTitle

## Metadone

- Sous: Koleksyon Antwanèt
- Kalite dokiman: chapit liv long
- Liv: $($Book.Title)
- Chapit: $Number
- Lang: kreyòl ayisyen
- Sijè prensipal: $lowerTitle
- Rejis: fòmèl natirèl, pedagojik, kominotè
- Itilizasyon: done ekriti pou modèl lang Antwanèt

## Rezime

Chapit sa a devlope $lowerTitle nan liv $($Book.Title). Li bay vokabilè, analiz, egzanp kominotè, prekosyon, kesyon etik, ak metòd pratik pou sèvi ak sijè a nan kontèks Ayiti. Tèks la fèt pou soutni aprantisaj pwofon, ekriti natirèl, ak konpreyansyon klè nan kreyòl ayisyen.

## Mo Kle

$keywordText

## Sou-sijè

$subtopicText

## Chapit

$body
"@
}

function Write-TableOfContents {
    param(
        [object]$Book,
        [string[]]$Chapters
    )

    $bookDir = Join-Path $LivRoot $Book.Id
    New-Item -ItemType Directory -Force -Path $bookDir | Out-Null
    $items = for ($i = 0; $i -lt $Chapters.Count; $i++) {
        "$($i + 1). $($Chapters[$i])"
    }
    $itemsText = $items -join "`n"
    $toc = @"
# Tab Matyè Liv $("{0:00}" -f $Book.Number) - $($Book.Title)

## Metadone

- Sous: Koleksyon Antwanèt
- Kalite dokiman: plan liv long
- Lang: kreyòl ayisyen
- Sijè prensipal: $($Book.Subject)
- Objektif longè: anviwon 300 paj lè tout chapit yo fin ekri
- Kantite chapit: 30

## Chapit Yo

$itemsText
"@
    [System.IO.File]::WriteAllText((Join-Path $bookDir "TAB_MATYE.md"), $toc, $Utf8)
}

$Written = New-Object System.Collections.Generic.List[object]
$Skipped = New-Object System.Collections.Generic.List[object]
$Issues = New-Object System.Collections.Generic.List[string]

foreach ($book in $Books) {
    $chapters = Get-Chapters $book
    $bookDir = Join-Path $LivRoot $book.Id
    New-Item -ItemType Directory -Force -Path $bookDir | Out-Null
    Write-TableOfContents -Book $book -Chapters $chapters

    for ($i = 0; $i -lt $chapters.Count; $i++) {
        $chapterNumber = $i + 1
        $numberText = "{0:00}" -f $chapterNumber
        $existing = @(Get-ChildItem -LiteralPath $bookDir -File -Filter "chapit_$numberText*.md" -ErrorAction SilentlyContinue)
        if ($existing.Count -gt 0) {
            $Skipped.Add([pscustomobject]@{ Liv = $book.Id; Chapit = $numberText; Rezon = "egziste deja" }) | Out-Null
            continue
        }

        $title = $chapters[$i]
        $slug = Convert-ToSlug $title
        $fileName = "chapit_$numberText`_$slug.md"
        $path = Join-Path $bookDir $fileName
        $text = New-ChapterDocument -Book $book -Number $chapterNumber -ChapterTitle $title
        $words = $WordRegex.Matches($text).Count
        if ($words -lt 1500 -or $words -gt 2500) {
            $Issues.Add("Kantite mo pa bon: $fileName $words") | Out-Null
            continue
        }
        if ([regex]::IsMatch($text, "LLM|metadata|source|content|sample|synthetic|\bthe\b|\band\b|\bwith\b|\bfrom\b|\bfor\b|\bof\b|Haiti Libre|Matin\.ht|Ayisyen\.com|Ã|Â|�", [System.Text.RegularExpressions.RegexOptions]::IgnoreCase)) {
            $Issues.Add("Mo entèdi oswa karaktè kraze: $fileName") | Out-Null
            continue
        }
        [System.IO.File]::WriteAllText($path, $text, $Utf8)
        $Written.Add([pscustomobject]@{ Liv = $book.Id; Chapit = $numberText; Mo = $words; Fichye = $fileName }) | Out-Null
    }
}

[pscustomobject]@{
    ChapitEkri = $Written.Count
    ChapitSote = $Skipped.Count
    Pwoblem = $Issues.Count
}

if ($Issues.Count -gt 0) {
    $Issues | Select-Object -First 50
    exit 1
}
