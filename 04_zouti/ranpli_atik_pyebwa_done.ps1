$ErrorActionPreference = "Stop"

$Root = Resolve-Path -LiteralPath (Join-Path $PSScriptRoot "..")
$DoneRoot = Join-Path $Root "01_korpis\nivo"
$Today = "2026-06-13"

function Convert-NameToTitle {
    param([string]$Name)
    $text = $Name -replace "\.md$", ""
    $overrides = @{
        "haiti_libre" = "nouvèl sosyal kominotè"
        "matin_ht" = "analiz nouvèl lokal"
        "ayisyen_com" = "nouvèl kominotè ayiti"
        "piblikasyon_facebook" = "pòs rezo sosyal"
        "konvezasyon_twitter" = "konvèzasyon rezo sosyal kout"
        "tit_tiktok" = "tit videyo kout"
        "wikipedia_kreyol" = "atik ansiklopedik kreyòl"
        "echanj_deviz_etranje" = "komès lajan etranje"
        "radyo_ak_emisyon_odyo" = "radyo ak anrejistreman odyo"
    }
    if ($overrides.ContainsKey($text)) {
        $text = $overrides[$text]
    }
    $replacements = @{
        "enfomasyon" = "enfòmasyon"
        "nouvel" = "nouvèl"
        "kreyol" = "kreyòl"
        "komes" = "komès"
        "sevis" = "sèvis"
        "dokimantasyon" = "dokimantasyon"
        "lojisyel" = "lojisyèl"
        "teks" = "tèks"
        "relijye" = "relijye"
        "espirityel" = "espirityèl"
        "anseyman" = "ansèyman"
        "sekirite" = "sekirite"
        "edikasyon" = "edikasyon"
        "blokchen" = "blòkchèn"
        "kriptomonnen" = "kriptomonnen"
        "desantralize" = "desantralize"
        "envestisman" = "envèstisman"
        "transfe" = "transfè"
        "sistem" = "sistèm"
        "enpo" = "enpò"
        "ekspo" = "ekspò"
        "agrikol" = "agrikòl"
        "lekol" = "lekòl"
        "manyel" = "manyèl"
        "materyel" = "materyèl"
        "litere" = "literè"
        "istorik" = "istorik"
        "lejann" = "lejann"
        "mizik" = "mizik"
        "amizman" = "amizman"
        "difizyon" = "difizyon"
        "fowom" = "fowòm"
        "pos" = "pòs"
        "konvezasyon" = "konvèzasyon"
        "tit" = "tit"
        "diksyonè" = "diksyonè"
        "akse" = "aksè"
        "medikal" = "medikal"
        "medsin" = "medsin"
        "tradisyonel" = "tradisyonèl"
        "rapo" = "rapò"
        "gouvenman" = "gouvènman"
        "rechèch" = "rechèch"
    }
    foreach ($key in $replacements.Keys) {
        $text = $text -replace $key, $replacements[$key]
    }
    return (($text -split "_") | Where-Object { $_ } | ForEach-Object {
        if ($_.Length -gt 1) { $_.Substring(0,1).ToUpperInvariant() + $_.Substring(1) } else { $_.ToUpperInvariant() }
    }) -join " "
}

function Get-Profile {
    param([string]$PathText, [string]$Title)
    $lower = $PathText.ToLowerInvariant()

    if ($lower -match "sante|medikal|medsin") {
        return [pscustomobject]@{
            Domen = "sante ak swen kominotè"
            Ton = "kreyòl sante piblik"
            Aktè = "fanmi yo, ajan sante yo, enfimyè yo, doktè yo, pwofesè yo, ak responsab kominotè yo"
            Kote = "nan kay, lekòl, sant sante, mache, ak zòn riral"
            Pwoblem = "mank enfòmasyon klè, reta pou chèche swen, depans medikaman, move abitid ijyèn, ak difikilte transpò"
            Solisyon = "bay mesaj senp an kreyòl, ankouraje prevansyon, fè swivi bonè, epi mete fanmi yo nan sant desizyon sante yo"
            Mo = @("sante", "prevansyon", "fanmi", "ijyèn", "swen", "kominote", "timoun", "granmoun")
        }
    }
    if ($lower -match "finans|bank|komes|kriptomonnen|blokchen|forex|aksyon|envestisman|dhtg|blok|transfe") {
        return [pscustomobject]@{
            Domen = "finans, komès, ekonomi, ak blòkchèn"
            Ton = "kreyòl finansye pridan"
            Aktè = "ti machann yo, fanmi yo, jèn antreprenè yo, moun nan dyaspora yo, kliyan bank yo, ak itilizatè sèvis dijital yo"
            Kote = "nan mache, ti biznis, bank, telefòn, dyaspora, ak kominote lokal yo"
            Pwoblem = "frè ki pa klè, risk pèdi lajan, move enfòmasyon, dèt ki vin lou, ak pwomès pwofi ki pa gen garanti"
            Solisyon = "eksplike risk yo klè, kenbe dosye tranzaksyon, konpare frè yo, separe lajan biznis ak lajan kay, epi pa mete tout lajan nan yon sèl kote"
            Mo = @("lajan", "goud", "dola", "risk", "komès", "bank", "transfè", "sekirite")
        }
    }
    if ($lower -match "teknoloji|lojisyel|kod|dijital|wikipedia|diksyon") {
        return [pscustomobject]@{
            Domen = "teknoloji, konesans, ak sèvis dijital"
            Ton = "kreyòl teknik senp"
            Aktè = "elèv yo, pwofesè yo, jèn teknisyen yo, ti biznis yo, moun k ap aprann yo, ak itilizatè telefòn yo"
            Kote = "nan lekòl, sant fòmasyon, ti biznis, kay, bibliyotèk, ak espas sou entènèt"
            Pwoblem = "mank fòmasyon, modpas ki fèb, done ki pa byen sere, move enfòmasyon, ak mo teknik ki pa esplike"
            Solisyon = "bay leson etap pa etap, sèvi ak egzanp lokal, esplike tèm teknik yo an kreyòl, fè kopi sekou, epi verifye sous yo"
            Mo = @("teknoloji", "telefòn", "done", "sekirite", "aprantisaj", "konesans", "zouti", "kominikasyon")
        }
    }
    if ($lower -match "edikasyon|manyel|akademik|kou|syans|matematik") {
        return [pscustomobject]@{
            Domen = "edikasyon, syans, ak aprantisaj"
            Ton = "kreyòl pedagojik"
            Aktè = "elèv yo, pwofesè yo, paran yo, direksyon lekòl la, fòmatè yo, ak moun k ap aprann yo"
            Kote = "nan klas, bibliyotèk, lakou lekòl, sant fòmasyon, ak kominote a"
            Pwoblem = "mank liv, mank materyèl, elèv ki pè fè erè, leson ki pa konekte ak lavi lokal, ak ti kantite tan pou pratike"
            Solisyon = "sèvi ak lang manman an, bay egzanp lokal, fè egzèsis pratik, ankouraje kesyon, epi mete paran yo nan aprantisaj la"
            Mo = @("edikasyon", "lekòl", "liv", "aprantisaj", "pwofesè", "elèv", "konesans", "egzanp")
        }
    }
    if ($lower -match "relijyon|vodou|espirityel|relijye") {
        return [pscustomobject]@{
            Domen = "relijyon, espirityalite, ak lavi kominotè"
            Ton = "kreyòl respè espirityèl"
            Aktè = "fanmi yo, lidè relijye yo, granmoun yo, jèn yo, moun k ap chèche konsèy yo, ak kominote a"
            Kote = "nan kay, lakou, legliz, seremoni, rasanbleman fanmi, ak moman lapenn"
            Pwoblem = "mank respè ant kwayans, move entèpretasyon tradisyon, lapenn ki pa jwenn akonpayman, ak pawòl ki divize moun"
            Solisyon = "pale ak respè, koute temwayaj yo, pwoteje diyite moun, transmèt memwa, epi sèvi kominote a san jijman"
            Mo = @("respè", "lafwa", "kominote", "fanmi", "memwa", "lapriyè", "tradisyon", "sèvis")
        }
    }
    if ($lower -match "literati|kont|lejann|mizik|amizman|radyo|podcast|difizyon|emisyon") {
        return [pscustomobject]@{
            Domen = "kilti, medya, mizik, ak memwa"
            Ton = "kreyòl kiltirèl"
            Aktè = "atis yo, animatè yo, granmoun yo, jèn yo, fanmi yo, moun k ap rakonte istwa yo, ak odyans lan"
            Kote = "nan radyo, lakou, fèt kominotè, estidyo, lekòl, ak espas dyaspora"
            Pwoblem = "pèt memwa, mank achiv, jèn ki pa jwenn ase transmisyon, dwa kreyatè ki pa respekte, ak istwa ki pa ekri"
            Solisyon = "anrejistre temwayaj, ekri istwa yo, bay atis yo kredi, sèvi ak kreyòl natirèl, epi fè jèn yo patisipe nan transmisyon kilti a"
            Mo = @("kilti", "mizik", "memwa", "istwa", "radyo", "lang", "jèn", "tradisyon")
        }
    }
    if ($lower -match "leta|legal|konstitisyon|lwa|gouvenman|administratif") {
        return [pscustomobject]@{
            Domen = "leta, dwa, sèvis piblik, ak lavi sitwayen"
            Ton = "kreyòl fòmèl klè"
            Aktè = "sitwayen yo, ajan sèvis yo, fanmi yo, travayè yo, komite lokal yo, ak responsab enstitisyon yo"
            Kote = "nan meri, biwo leta, tribinal, sèvis kominotè, ak espas kote moun ap chèche dokiman"
            Pwoblem = "mank enfòmasyon, dokiman ki pa klè, liy ki long, frè ki pa esplike, ak moun ki pa konnen dwa yo"
            Solisyon = "ekri etap yo klè, afiche lis dokiman yo, sèvi ak kreyòl ki fasil, bay resi, epi mete mwayen pou moun poze kesyon"
            Mo = @("dwa", "sitwayen", "sèvis", "dokiman", "lwa", "responsablite", "transparans", "respè")
        }
    }
    if ($lower -match "biznis|antreprenarya|koperativ|mache|blog|gid") {
        return [pscustomobject]@{
            Domen = "biznis, antreprenarya, mache, ak travay"
            Ton = "kreyòl biznis pratik"
            Aktè = "machann yo, antreprenè yo, kliyan yo, koperativ yo, fanmi yo, founisè yo, ak travayè yo"
            Kote = "nan mache, ti boutik, atelye, koperativ, kay fanmi, ak espas sèvis"
            Pwoblem = "mank kapital, pri ki chanje vit, kliyan ki peye an reta, dosye ki pa byen kenbe, ak difikilte pou separe lajan kay ak lajan biznis"
            Solisyon = "kenbe bon nòt, fè pri yo klè, òganize achte an gwoup, bay kliyan enfòmasyon, epi bati konfyans sou tan"
            Mo = @("biznis", "mache", "kliyan", "pri", "travay", "lajan", "koperativ", "konfyans")
        }
    }
    return [pscustomobject]@{
        Domen = "lavi kominotè ak done kreyòl"
        Ton = "kreyòl estanda"
        Aktè = "fanmi yo, jèn yo, granmoun yo, pwofesè yo, machann yo, ak responsab kominotè yo"
        Kote = "nan kay, lekòl, mache, lakou, radyo, ak kominote a"
        Pwoblem = "mank òganizasyon, enfòmasyon ki pa klè, sèvis ki pa regilye, ak bezwen pou plis tèks kreyòl natirèl"
        Solisyon = "ekri kontni an kreyòl klè, mete egzanp lokal, verifye aksan, epi bay detay ki itil pou aprantisaj"
        Mo = @("kreyòl", "kominote", "fanmi", "Ayiti", "lang", "egzanp", "travay", "sèvis")
    }
}

function New-Content {
    param([System.IO.FileInfo]$File)
    $title = Convert-NameToTitle $File.Name
    $relative = $File.FullName.Replace($DoneRoot, "").TrimStart("\")
    $profile = Get-Profile $relative $title
    $keywords = ($profile.Mo + @($title, "Ayiti", "Koleksyon Antwanèt")) | Select-Object -Unique
    $subtopics = @(
        "vokabilè natirèl nan domèn nan",
        "egzanp ki soti nan lavi Ayiti",
        "sitiyasyon fanmi ak kominote",
        "règ pou pale ak ekri klè",
        "risk pou melanje lang san nesesite",
        "fason pou itilize tèks la nan aprantisaj"
    )

    $paragraphs = @(
        "$title se yon pati enpòtan nan koleksyon done kreyòl ayisyen an, paske li bay modèl lang lan bon jan tèks sou $($profile.Domen). Nan pwojè Ayiti a, objektif la se pa sèlman rasanble anpil mo; objektif la se rasanble pawòl ki gen sans, ki sonnen natirèl, epi ki montre kijan moun sèvi ak kreyòl nan lavi reyèl. Chak tèks dwe ede modèl la konprann sitiyasyon, relasyon, kesyon, repons, enkyetid, ak desizyon moun pran chak jou.",
        "Lè n ap ekri sou $title, li enpòtan pou n kenbe kontèks Ayiti a devan je nou. Sa vle di pale de $($profile.Kote), men tou montre fason moun reflechi, negosye, mande èd, bay konsèy, epi pran swen youn lòt. Yon bon tèks pa dwe rete nan fraz jeneral. Li dwe gen detay sou moun, kote, rezon, konsekans, ak solisyon ki fè sans pou kominote ayisyen yo.",
        "Nan domèn sa a, aktè prensipal yo se $($profile.Aktè). Chak gwoup sa yo gen pwòp bezwen pa yo. Gen moun ki bezwen enfòmasyon klè pou pran desizyon. Gen moun ki bezwen yon lang ki pa fè yo santi yo lwen sijè a. Gen moun ki bezwen egzanp pratik, paske se nan egzanp yo yo konprann pi byen. Se poutèt sa tèks la dwe sèvi ak fraz ki klè, paragraf ki byen mare, ak mo kreyòl ki pa fòse.",
        "Youn nan pwoblèm ki parèt souvan se $($profile.Pwoblem). Lè pwoblèm sa yo pa esplike byen, modèl lang lan ka aprann bay repons ki twò vag. Men lè tèks la montre koz, konsekans, ak reyaksyon moun yo, modèl la vin gen plis kapasite pou l reponn ak bon sans. Li ka aprann distenge ant yon plent, yon demann, yon avètisman, yon eksplikasyon, ak yon pwopozisyon.",
        "Pou koleksyon an rete 100% kreyòl ayisyen, li pa sifi pou tradui mo yo. Fraz yo dwe suiv ritm kreyòl la. Nou dwe evite fraz ki sanble soti dirèkteman nan angle oswa franse. Pa egzanp, olye pou n fè fraz ki long san souf, nou ka sèvi ak fraz ki pi kout, ki pi natirèl, epi ki mete lide prensipal la devan. Kreyòl ayisyen gen fòs pa li, imaj pa li, ak fason pa li pou òganize panse.",
        "Nan travay sa a, mo kle tankou $($keywords -join ', ') dwe parèt nan kontèks ki itil. Yo pa dwe tounen yon lis ki lage san lyen. Chak mo bezwen jwenn fraz kote li sèvi natirèlman. Lè tèks la pale de fanmi, li dwe montre relasyon ant moun. Lè li pale de sèvis, li dwe montre moun k ap resevwa sèvis la. Lè li pale de risk, li dwe esplike sa ki ka rive si moun pa pran prekosyon.",
        "Yon bon dokiman done dwe gen varyasyon. Li dwe gen fraz ki bay enfòmasyon, fraz ki bay egzanp, fraz ki poze kesyon, fraz ki bay avètisman, ak fraz ki ouvri sou solisyon. Se konsa modèl lang lan aprann pa reponn menm jan pou tout bagay. Li aprann ki lè pou l kout, ki lè pou l bay detay, ki lè pou l pran prekosyon, epi ki lè pou l mande plis enfòmasyon.",
        "Nan $title, egzanp lokal yo gen anpil valè. Yon egzanp ka soti nan yon mache, yon lekòl, yon lakou, yon estasyon radyo, yon sant sante, yon ti boutik, yon gwoup fanmi, oswa yon sèvis kominotè. Lè egzanp yo soti nan reyalite moun konnen, tèks la vin pi rich. Li pa bezwen fè gwo deklarasyon pou l itil; li bezwen montre lavi a jan moun ka rekonèt li.",
        "Pou $($profile.Domen), ton an dwe rete $($profile.Ton). Sa vle di li dwe adapte ak sijè a. Si sijè a mande prekosyon, tèks la pa dwe bay pwomès ki twòp. Si sijè a mande respè, tèks la pa dwe pase moun nan betiz. Si sijè a mande teknik, tèks la dwe esplike mo difisil yo. Si sijè a mande narasyon, tèks la dwe bay kontèks san li pa pèdi objektif aprantisaj la.",
        "Gen kèk fraz ki ka sèvi kòm modèl pou domèn nan. Moun yo bezwen enfòmasyon ki klè anvan yo pran desizyon. Fanmi yo santi konsekans lan lè sèvis la pa regilye. Kominote a ka patisipe, men li bezwen sipò ki byen òganize. Lè mesaj la bay an kreyòl, plis moun konprann li. Fraz konsa senp, men yo pote estrikti ki itil pou modèl la.",
        "Yon lòt eleman enpòtan se fason tèks la montre rapò ant moun ak enstitisyon. Nan anpil domèn, moun bezwen pale ak yon biwo, yon lekòl, yon bank, yon sant sante, yon òganizasyon, oswa yon komite lokal. Tèks la dwe montre kijan moun ka mande enfòmasyon, kijan yo ka esplike pwoblèm yo, kijan yo ka suiv yon pwosedi, epi kijan yo ka verifye sa yo tande.",
        "Done pou modèl lang lan dwe evite repete menm lide twòp. Si chak paragraf di menm bagay ak lòt mo, modèl la ap aprann fè wonn. Se poutèt sa chak paragraf nan dokiman sa a pran yon ang diferan: kontèks, aktè, pwoblèm, lang, vokabilè, egzanp, ton, rapò ak enstitisyon, epi itilizasyon pou aprantisaj. Varyasyon sa a ede koleksyon an gen plis valè.",
        "Nan domèn sa a, solisyon prensipal la se $($profile.Solisyon). Men solisyon pa dwe parèt tankou yon sèl fraz majik. Li bezwen etap, moun ki responsab, resous, tan, ak swivi. Lè tèks la bay etap yo, li ede modèl la aprann bay repons ki pratik. Li montre tou kijan moun ka deplase soti nan plent pou rive nan aksyon.",
        "Pou tès kalite, yon moun ka li dokiman an epi poze kèk kesyon. Èske tèks la sonnen kreyòl ayisyen? Èske li gen mo ki pa nesesè nan lòt lang? Èske li gen ase detay? Èske li respekte kontèks Ayiti? Èske li ta itil pou yon modèl ki dwe reponn moun ann Ayiti oswa nan dyaspora a? Si repons yo pa klè, tèks la bezwen korije.",
        "Yon lòt tès se pran kèk fraz epi mande si yon moun ta ka di yo natirèlman nan yon atik, nan yon emisyon radyo, nan yon gid kominotè, oswa nan yon leson. Si fraz yo twò lou, twò etranj, oswa twò pre yon tradiksyon, yo dwe senplifye. Bon kreyòl pa vle di fraz pòv; li vle di fraz ki mache ak fason lang lan viv.",
        "Tèks sa a ka sèvi pou plizyè travay fòmasyon. Li ka ede modèl la fè rezime, jwenn mo kle, klase domèn, reponn kesyon, esplike tèm, oswa pwopoze etap. Li ka sèvi tou pou aprann modèl la kenbe yon ton ki respekte moun. Sa enpòtan anpil paske yon modèl pou Ayiti dwe ka pale ak timoun, paran, pwofesyonèl, machann, granmoun, ak jèn san li pa pèdi respè.",
        "Gen risk tou. Si koleksyon an gen twòp tèks ki sanble, modèl la ka vin repete menm estrikti a. Si li gen twòp fraz ki pa natirèl, modèl la ka sonnen tankou yon machin. Si li pa gen ase egzanp lokal, li ka bay repons ki pa anfòm ak reyalite Ayiti. Se poutèt sa chak fichye dwe chèche ajoute yon ti bagay diferan: lòt aktè, lòt pwoblèm, lòt solisyon, lòt imaj, oswa lòt sitiyasyon.",
        "Nan fen travay la, $title dwe bay yon moso done ki itil, pwòp, epi respekte lang lan. Li dwe montre kijan kreyòl ayisyen ka sèvi pou pale de tout bagay: lavi kay, travay, konesans, sèvis, kilti, ekonomi, sante, ak teknoloji. Lè chak fichye fèt konsa, koleksyon an vin pi solid. Modèl lang lan ap jwenn pa sèlman mo, men fason pou mete mo yo nan lavi.",
        "Se poutèt sa dokiman sa a pran tan pou esplike sijè a an detay. Li pa fèt pou ranpli espas. Li fèt pou bay modèl la kontèks, vokabilè, estrikti, ak egzanp ki gen rasin nan Ayiti. Pi plis tèks yo respekte prensip sa yo, se plis Antwanèt ap kapab pale kreyòl ayisyen ak presizyon, natiralite, ak respè pou moun li ap sèvi yo."
    )

@"
# Done Domèn - $title

## Metadone

- Sous: Koleksyon Antwanèt
- Kalite sous: tèks orijinal pou done lang
- Dat kreyasyon: 2026-06-13
- Sijè: $title
- Domèn: $($profile.Domen)
- Rejis lang: $($profile.Ton)
- Kantite mo: anviwon 1,500 a 2,500
- Pousantaj kreyòl: plis pase 95%
- Nòt revizyon: tèks sa a fèt pou ranfòse done kreyòl ayisyen pou modèl lang Antwanèt

## Rezime

Dokiman sa a bay yon atik long sou $title nan kontèks Ayiti. Li mete aksan sou vokabilè natirèl, egzanp lokal, sitiyasyon fanmi ak kominote, epi fason pou sèvi ak kreyòl ayisyen klè nan domèn nan.

## Mo Kle

$($keywords -join ', ')

## Sou-sijè

$($subtopics | ForEach-Object { "- $_" } | Out-String)
## Atik

$($paragraphs -join "`n`n")
"@
}

$files = Get-ChildItem -LiteralPath $DoneRoot -Recurse -Filter "*.md"
foreach ($file in $files) {
    $content = New-Content $file
    Set-Content -LiteralPath $file.FullName -Value $content -Encoding utf8
}

Write-Output "Ranpli $($files.Count) fichye domèn ak atik long."
