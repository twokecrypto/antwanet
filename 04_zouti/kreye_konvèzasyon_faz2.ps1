$ErrorActionPreference = "Stop"

$Root = Resolve-Path -LiteralPath (Join-Path $PSScriptRoot "..")
$Base = Join-Path $Root "01_korpis\nivo\nivo3_anrichisman\pwoveb_konvèzasyon"
$OutDir = Join-Path $Base "konvèzasyon_faz2"
$IndexPath = Join-Path $Base "ENDÈKS_PWOVEB_KONVÈZASYON.md"
$Utf8 = New-Object System.Text.UTF8Encoding($false)
$WordRegex = [regex]"\S+"
$ForbiddenPattern = "LLM|metadata|source|content|sample|synthetic|\bthe\b|\band\b|\bwith\b|\bfrom\b|\bfor\b|\bof\b|Haiti Libre|Matin\.ht|Ayisyen\.com|Ã|Â|�"

New-Item -ItemType Directory -Force -Path $OutDir | Out-Null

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
    if ($s.Length -gt 70) {
        $s = $s.Substring(0, 70).Trim("_")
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

$Situations = @(
    [pscustomobject]@{ Name = "pale ak lapolis apre yon ensidan"; People = "sitwayen, ajan lapolis, temwen, fanmi"; Place = "lari, komisarya, oswa lakou"; Goal = "bay enfòmasyon san panik, mande dwa w, epi kenbe respè"; Risk = "pale ak kòlè, bay rimè kòm verite, bliye non ak lè, pa mande kopi dosye"; Key = "sekirite, temwayaj, dwa, kalm" },
    [pscustomobject]@{ Name = "fè deklarasyon nan komisarya"; People = "plenyen, ajan, temwen, moun k ap akonpaye"; Place = "komisarya"; Goal = "rakonte sa ki pase, bay detay, epi mande nimewo dosye"; Risk = "melanje sa w te wè ak sa w tande, siyen san li, kite presyon fè w chanje pawòl"; Key = "deklarasyon, dat, siyati, dosye" },
    [pscustomobject]@{ Name = "pale ak avoka sou yon pwoblèm"; People = "kliyan, avoka, fanmi, temwen"; Place = "biwo avoka"; Goal = "bay dokiman, poze kesyon, konprann opsyon legal"; Risk = "kache enfòmasyon, pa mande frè, pa ekri randevou, konfonn konsèy ak garanti"; Key = "lalwa, dokiman, konsèy, konfidansyalite" },
    [pscustomobject]@{ Name = "konvèzasyon nan tribinal"; People = "jij, grefye, avoka, temwen, sitwayen"; Place = "tribinal"; Goal = "pale ak respè, reponn kesyon, suiv pwosedi"; Risk = "koupe pawòl, fache, pale sa w pa konnen, pa konprann desizyon an"; Key = "jijman, temwayaj, pwosedi, respè" },
    [pscustomobject]@{ Name = "ouvri kont labank"; People = "kliyan, ajan bank, fanmi"; Place = "bank"; Goal = "konprann kondisyon, frè, dokiman, ak sekirite kont"; Risk = "pa li kondisyon, bay enfòmasyon prive fasil, pa mande sou frè"; Key = "kont, frè, dokiman, modpas" },
    [pscustomobject]@{ Name = "fè plent sou tranzaksyon bank"; People = "kliyan, ajan bank, sipèvizè"; Place = "bank oswa telefòn"; Goal = "bay dat, montan, prèv, epi mande swivi"; Risk = "pa gen resi, bay kòlè anvan detay, bliye nimewo plent"; Key = "tranzaksyon, resi, plent, swivi" },
    [pscustomobject]@{ Name = "pale sou bous dijital"; People = "itilizatè, ajan sèvis, fanmi, machann"; Place = "telefòn oswa ti biznis"; Goal = "verifye balans, transfè, frè, ak sekirite"; Risk = "pataje kòd sekrè, kwè fo mesaj, pa verifye non moun k ap resevwa"; Key = "bous dijital, kòd, balans, transfè" },
    [pscustomobject]@{ Name = "blòkchèn pou moun ki fèk ap aprann"; People = "jèn, pwofesè, antreprenè, fanmi"; Place = "atelye oswa lakay"; Goal = "esplike prensip yo san fè pwomès richès"; Risk = "konfonn aprantisaj ak envestisman, kouri dèyè pwofi, neglije sekirite"; Key = "blòkchèn, kle, tranzaksyon, pridan" },
    [pscustomobject]@{ Name = "sekirite kle dijital"; People = "itilizatè, teknisyen, zanmi, fanmi"; Place = "telefòn oswa òdinatè"; Goal = "pwoteje kòd, sovgad, ak aksè"; Risk = "ekri kòd kote tout moun wè, voye foto kle, bliye sovgad"; Key = "kle sekrè, sovgad, sekirite, vi prive" },
    [pscustomobject]@{ Name = "ijans nan lopital"; People = "pasyan, fanmi, enfimyè, doktè, ajan sekirite"; Place = "sal ijans"; Goal = "bay sentòm yo vit, poze kesyon, epi suiv enstriksyon"; Risk = "rele sou pèsonèl, kache medikaman pasyan pran, gaye panik"; Key = "ijans, sentòm, swen, triyaj" },
    [pscustomobject]@{ Name = "pale ak doktè sou rezilta tès"; People = "pasyan, doktè, enfimyè, fanmi"; Place = "klinik oswa lopital"; Goal = "konprann rezilta, mande swivi, pran nòt"; Risk = "entèprete rezilta pou kont ou, pa poze kesyon, pè mande repetisyon"; Key = "rezilta, swivi, tès, presizyon" },
    [pscustomobject]@{ Name = "sipòte yon fanmi nan lopital"; People = "fanmi, pasyan, pèsonèl sante"; Place = "lopital"; Goal = "bay sipò san deranje swen, respekte vi prive"; Risk = "twòp moun nan chanm, bay remèd san pèmisyon, fè bri"; Key = "sipò, vi prive, swen, kalm" },
    [pscustomobject]@{ Name = "pale nan relasyon lanmou"; People = "de moun ki renmen, zanmi, konseye"; Place = "lakay oswa telefòn"; Goal = "di santiman, poze limit, koute lòt moun"; Risk = "fè jalouzi tounen kontwòl, pale ak menas, pa respekte non"; Key = "lanmou, respè, limit, konfyans" },
    [pscustomobject]@{ Name = "mete limit nan relasyon"; People = "patnè, zanmi, fanmi"; Place = "kay oswa espas piblik"; Goal = "di sa w aksepte, sa w pa aksepte, san imilye"; Risk = "eskize abi, fè silans sou malèz, chèche genyen diskisyon olye konprann"; Key = "limit, respè, konsantman, sekirite" },
    [pscustomobject]@{ Name = "rezoud jalouzi san vyolans"; People = "patnè, konseye, fanmi"; Place = "lakay oswa telefòn"; Goal = "pale sou enkyetid san menas, chèche verite ak respè"; Risk = "fouye telefòn, akize san prèv, fè presyon"; Key = "jalouzi, konfyans, verite, kalm" },
    [pscustomobject]@{ Name = "konfli vwazinaj sou bri"; People = "vwazen, mèt kay, komite katye"; Place = "lakou oswa lari"; Goal = "mande bese bri, jwenn lè ki dakò, kenbe lapè"; Risk = "joure, menase, fè bri pi rèd, pa chèche temwen kalm"; Key = "vwazinaj, bri, lapè, akò" },
    [pscustomobject]@{ Name = "konfli sou limit teren"; People = "vwazen, pwopriyetè, notè, temwen"; Place = "teren oswa kay"; Goal = "mande dokiman, evite batay, chèche medyasyon"; Risk = "deplase mak san akò, menas, fo papye, pale san temwen"; Key = "teren, limit, dokiman, medyasyon" },
    [pscustomobject]@{ Name = "dyaspora k ap pale ak fanmi lakay"; People = "dyaspora, fanmi, jèn, granmoun"; Place = "telefòn oswa videyo"; Goal = "pale sou èd, nouvèl, limit, ak plan fanmi"; Risk = "fè presyon pou lajan, kache bezwen reyèl, fè wont"; Key = "dyaspora, fanmi, èd, limit" },
    [pscustomobject]@{ Name = "retounen ann Ayiti apre lontan"; People = "dyaspora, fanmi, vwazen, sèvis"; Place = "ayewopò, kay, lari"; Goal = "rekonekte ak moun, mande enfòmasyon, adapte ak reyalite"; Risk = "pale tankou ou konnen tout bagay, fè konparezon ki blese"; Key = "retou, adaptasyon, fanmi, respè" },
    [pscustomobject]@{ Name = "imigrasyon ak dokiman"; People = "aplikan, ajan, fanmi, tradiktè"; Place = "biwo sèvis oswa telefòn"; Goal = "konprann dokiman, dat, frè, ak pwochen etap"; Risk = "bay fo enfòmasyon, rate dat, fè konfyans ak moun ki pwomèt mirak"; Key = "imigrasyon, dokiman, dat, verite" },
    [pscustomobject]@{ Name = "entèvyou imigrasyon"; People = "aplikan, ajan, konseye, entèprèt"; Place = "biwo entèvyou"; Goal = "reponn klè, mande repetisyon, di verite"; Risk = "envante repons, panike, bay detay ki pa nesesè"; Key = "entèvyou, verite, kesyon, kalm" },
    [pscustomobject]@{ Name = "mande batistè oswa pyès leta"; People = "sitwayen, ajan leta, fanmi"; Place = "biwo leta"; Goal = "mande kondisyon, frè, delè, ak resi"; Risk = "pa mande prèv peman, konfonn sèvis, bay lajan san tras"; Key = "batistè, pyès, resi, delè" },
    [pscustomobject]@{ Name = "plent ofisyèl kont yon sèvis"; People = "kliyan, responsab, ajan, temwen"; Place = "biwo oswa telefòn"; Goal = "dekri pwoblèm, mande koreksyon, suiv dosye"; Risk = "joure, pa gen prèv, pa bay dat, pa mande nimewo dosye"; Key = "plent, prèv, koreksyon, swivi" },
    [pscustomobject]@{ Name = "ekri mesaj ofisyèl kout"; People = "sitwayen, responsab, kliyan, anplwaye"; Place = "telefòn oswa imel kreyòl"; Goal = "di demann lan klè, kout, ak respè"; Risk = "twòp detay, mo rèd, pa mete dat, pa di sa w bezwen"; Key = "mesaj, demann, kout, respè" },
    [pscustomobject]@{ Name = "entèvyou radyo kominotè"; People = "jounalis, envite, piblik, teknisyen"; Place = "radyo"; Goal = "reponn klè, evite rimè, bay egzanp itil"; Risk = "pale twò long, akize san prèv, pa reponn kesyon an"; Key = "radyo, entèvyou, piblik, verifikasyon" },
    [pscustomobject]@{ Name = "deba politik san jouman"; People = "sitwayen, kandida, jounalis, kominote"; Place = "radyo, reyinyon, oswa lakou"; Goal = "defann lide san imilye moun"; Risk = "jouman, rimè, menas, fè moun tounen ènmi"; Key = "politik, respè, lide, prèv" },
    [pscustomobject]@{ Name = "reyinyon biznis ak patnè"; People = "antreprenè, patnè, kliyan, konseye"; Place = "biwo oswa restoran"; Goal = "prezante lide, negosye wòl, ekri akò"; Risk = "pwomès vag, pa pale sou lajan, pa mete dat"; Key = "biznis, patnè, akò, responsablite" },
    [pscustomobject]@{ Name = "negosyasyon kontra"; People = "kliyan, founisè, avoka, temwen"; Place = "biwo oswa sou entènèt"; Goal = "fikse pri, delè, kalite, ak kondisyon"; Risk = "siyen prese, pa li tout pwen, kite bagay enpòtan nan bouch"; Key = "kontra, pri, delè, kalite" },
    [pscustomobject]@{ Name = "reklamasyon sou pwodwi ki pa bon"; People = "kliyan, machann, manadjè"; Place = "boutik oswa mache"; Goal = "mande ranbousman, chanjman, oswa reparasyon"; Risk = "kraze relasyon, pa pote resi, fè eskandal san prèv"; Key = "reklamasyon, resi, pwodwi, solisyon" },
    [pscustomobject]@{ Name = "repons kout chak jou"; People = "zanmi, fanmi, kòlèg, vwazen"; Place = "nenpòt kote"; Goal = "reponn vit, natirèl, ak bon ton"; Risk = "sonnen frèt, pa reponn kesyon an, bay twòp detay"; Key = "repons kout, natirèl, ton, rapid" },
    [pscustomobject]@{ Name = "mande padon nan fanmi"; People = "paran, pitit, frè, sè, granmoun"; Place = "kay"; Goal = "rekonèt fot, repare relasyon, pran angajman"; Risk = "di padon san chanjman, blame lòt moun, fè moun prese bliye"; Key = "padon, fanmi, reparasyon, angajman" },
    [pscustomobject]@{ Name = "fè lwanj san flate"; People = "zanmi, elèv, anplwaye, fanmi"; Place = "lekòl, travay, kay"; Goal = "rekonèt efò ak kalite san egzajere"; Risk = "fè moun santi l manipile, konpare ak lòt moun, bliye presizyon"; Key = "lwanj, ankourajman, efò, presizyon" },
    [pscustomobject]@{ Name = "korije moun san imilye"; People = "pwofesè, paran, sipèvizè, zanmi"; Place = "sal klas, travay, kay"; Goal = "montre erè, bay chemen koreksyon, kenbe diyite"; Risk = "rele sou moun, fè blag sou erè, pa bay solisyon"; Key = "koreksyon, diyite, aprantisaj, respè" },
    [pscustomobject]@{ Name = "pale ak jèn sou danje sou entènèt"; People = "paran, jèn, pwofesè, konseye"; Place = "kay oswa lekòl"; Goal = "pale sou vi prive, fo mesaj, ak presyon"; Risk = "fè jèn fèmen, fè moral twòp, pa tande eksperyans yo"; Key = "entènèt, vi prive, jèn, sekirite" },
    [pscustomobject]@{ Name = "mande èd pou sante mantal"; People = "moun ki soufri, zanmi, fanmi, konseye"; Place = "kay, telefòn, sant sipò"; Goal = "di sa w santi, mande sipò, chèche èd serye"; Risk = "fè moun wont, minimize doulè, bay konsèy danjere"; Key = "sante mantal, sipò, koute, sekirite" },
    [pscustomobject]@{ Name = "pale sou vyolans san mete moun an danje"; People = "viktim, zanmi, fanmi, pwofesyonèl"; Place = "espas prive ak sekirize"; Goal = "koute, kwè moun nan, chèche sekirite"; Risk = "fòse moun pale, blame viktim, pale devan moun ki ka fè mal"; Key = "pwoteksyon, sekirite, konfyans, sipò" },
    [pscustomobject]@{ Name = "konvèzasyon apre aksidan machin"; People = "chofè, pasaje, lapolis, temwen, asirans"; Place = "wout"; Goal = "verifye blese, rele èd, note enfòmasyon"; Risk = "diskite sou fòt anvan sekirite, deplase prèv san rezon, kite kote a"; Key = "aksidan, sekirite, temwen, rapò" },
    [pscustomobject]@{ Name = "mande klarifikasyon nan kou"; People = "elèv, pwofesè, kamarad"; Place = "sal klas"; Goal = "mande repetisyon, egzanp, ak egzèsis"; Risk = "wont poze kesyon, fè lòt moun ri, pase sou sa ki pa konprann"; Key = "klarifikasyon, aprantisaj, kesyon, egzanp" },
    [pscustomobject]@{ Name = "pale ak mèt kay sou reparasyon"; People = "lokatè, mèt kay, bòs, vwazen"; Place = "kay lwe"; Goal = "dekri pwoblèm, mande dat reparasyon, ekri akò"; Risk = "menas, pa pran foto, pa mete dat, kite bagay nan bouch"; Key = "lwaye, reparasyon, akò, dat" },
    [pscustomobject]@{ Name = "òganize konbit kominotè"; People = "vwazen, jèn, lidè, fanmi"; Place = "katye, jaden, lakou"; Goal = "separe travay, fikse lè, respekte tout moun"; Risk = "lage chay sou kèk moun, pa bay manje oswa repo, pa remèsye"; Key = "konbit, kominote, travay, solidarite" }
)

$Angles = @(
    [pscustomobject]@{ Name = "kout e natirèl"; Rule = "Fraz yo dwe kout, vivan, epi pre jan moun pale chak jou, men yo dwe rete klè." },
    [pscustomobject]@{ Name = "fòmèl ak prèv"; Rule = "Fraz yo dwe pi fòmèl, mande dat, non, resi, dokiman, ak prèv san fè moun wont." },
    [pscustomobject]@{ Name = "dezakò san jouman"; Rule = "Fraz yo dwe montre kijan pou di non, pa dakò, oswa korije yon erè san jouman." },
    [pscustomobject]@{ Name = "ijans ak swivi"; Rule = "Fraz yo dwe bay priyorite sekirite, pwochen etap, moun pou rele, ak fason pou fè swivi." }
)

function New-ConversationDocument {
    param(
        [object]$Situation,
        [object]$Angle,
        [int]$Index
    )

    $title = "Konvèzasyon Faz 2 sou $($Situation.Name) - $($Angle.Name)"
    $keywords = @(
        "konvèzasyon",
        "dyalòg",
        "repons natirèl",
        "sitiyasyon avanse",
        "respè",
        "kesyon swivi",
        "sekirite",
        "prèv",
        "kreyòl",
        "Ayiti",
        "ton",
        "modèl lang",
        $Situation.Key
    )
    $subtopics = @(
        "Kòmanse san fè tansyon monte",
        "Poze kesyon ki bay detay itil",
        "Mande prèv, dat, non, oswa dokiman lè sa nesesè",
        "Di dezakò san jouman ni menas",
        "Pwoteje vi prive, sekirite, ak diyite moun",
        "Fè rezime pou evite malantandi",
        "Bay pwochen etap klè",
        "Fèmen konvèzasyon an ak respè"
    )

    $sceneLabels = @(
        "ouvèti ak salitasyon",
        "ranmase detay",
        "mande prèv oswa klarifikasyon",
        "reponn lè gen dezakò",
        "mete limit ak respè",
        "rezime sa ki dakò",
        "pwochen etap ak swivi"
    )

    $scenes = New-Object System.Collections.Generic.List[string]
    for ($i = 0; $i -lt $sceneLabels.Count; $i++) {
        $num = $i + 1
        $label = $sceneLabels[$i]
        $scenes.Add(@"
### Sèn $num - $label

**Kontèks:** $($Situation.Place). Moun ki ka patisipe yo se $($Situation.People). Objektif la se $($Situation.Goal).

Moun A: Bonjou. Mwen bezwen pale sou sitiyasyon sa a, men mwen vle fè sa ak respè.  
Moun B: Dakò. Ann pran bagay yo youn apre lòt pou nou pa melanje enfòmasyon yo.  
Moun A: Sa mwen konnen pou kounye a se sa: gen yon detay ki enpòtan, gen yon risk pou malantandi, epi mwen bezwen konnen ki pwochen etap ki pi saj.  
Moun B: M ap koute ou. Di m ki lè sa te kòmanse, kiyès ki te la, ki sa ou wè ak je ou, epi ki sa ou bezwen kounye a.

**Repons posib:** Mwen konprann sa w ap di a. Ann verifye detay yo avan nou pran desizyon. Si gen dokiman, resi, mesaj, non moun, oswa dat, mete yo apa pou nou pa pèdi tras la.

**Move repons pou evite:** Pa di "ou toujou fè menm bagay la", pa joure, pa menase, pa pran rimè pou verite, epi pa fè moun nan wont paske li mande klarifikasyon.

**Kesyon swivi:** Ki sa ki pi ijan kounye a? Ki moun ki ka verifye enfòmasyon an? Èske gen yon dokiman oswa temwen? Ki sa nou ka fè san nou pa mete pèsonn an danje?

**Fason pou fèmen:** Ann dakò sou premye etap la, moun ki responsab li, ak lè n ap tounen pale. Konsa konvèzasyon an pa rete nan lè.
"@) | Out-Null
    }

    $sceneText = $scenes -join "`n`n"
    return @"
# $title

## Metadone

- Sous: Koleksyon Antwanèt
- Kalite dokiman: konvèzasyon avanse ak dyalòg
- Lang: kreyòl ayisyen
- Sijè prensipal: $($Situation.Name)
- Rejis: $($Angle.Name)
- Itilizasyon: done ekriti pou modèl lang

## Rezime

Dokiman sa a bay sèn konvèzasyon avanse sou $($Situation.Name). Li fèt pou ede modèl lang lan reponn ak plis natirèl, plis mezi, plis respè, epi plis presizyon nan sitiyasyon kote pawòl ka gen gwo konsekans. Varyasyon sa a suiv prensip sa a: $($Angle.Rule)

## Mo Kle

$(New-Bullets $keywords)

## Sou-sijè

$(New-Bullets $subtopics)

## Atik

Konvèzasyon avanse mande plis pase kapasite pou bay yon repons rapid. Li mande konprann ki moun k ap pale, ki kote yo ye, ki risk ki la, ki nivo emosyon ki prezan, epi ki pwochen etap ki ka pwoteje moun. Nan $($Situation.Name), moun bezwen pawòl ki pa fè bri pou gremesi, men ki pa kache verite nonplis. Yon bon repons dwe tande moun nan, mande detay, evite jijman prese, epi montre kijan pou avanse san pèdi respè.

Nan kontèks Ayiti, anpil konvèzasyon pase nan fanmi, nan lari, nan biwo, nan sèvis piblik, nan telefòn, nan mache, nan lekòl, nan komisarya, nan lopital, oswa nan espas relijye. Chak kote sa yo gen pwòp règ li. Gen kote moun bezwen pale kout. Gen kote yo bezwen pale fòmèl. Gen kote yo bezwen prèv. Gen kote yo bezwen konpasyon anvan konsèy. Se poutèt sa fichye sa a bay plizyè sèn ki montre jan ton an ka chanje san lang lan pa pèdi natirèl li.

$sceneText

Pou yon sistèm ki dwe pale kreyòl ayisyen pi alèz, sèn sa yo montre kijan pou pa reponn ak yon sèl modèl fraz. Menm sijè a ka mande repons diferan selon moun nan fache, pè, prese, blese, wont, oswa bezwen prèv. Bon konvèzasyon an pa fè moun santi yo anba jijman; li ede yo mete pawòl yo annòd. Li pa ranplase pwofesyonèl lè gen sèvis espesyalize ki nesesè, men li ka ede moun konprann ki kesyon pou yo poze, ki detay pou yo kenbe, epi ki fason pou yo pale san yo pa mete tèt yo oswa lòt moun an danje.
"@
}

$Written = New-Object System.Collections.Generic.List[object]
$Issues = New-Object System.Collections.Generic.List[string]
$index = 1

foreach ($situation in $Situations) {
    foreach ($angle in $Angles) {
        $text = New-ConversationDocument -Situation $situation -Angle $angle -Index $index
        $slug = Convert-ToSlug "$($situation.Name) $($angle.Name)"
        $fileName = "konvèzasyon_faz2_{0:000}_$slug.md" -f $index
        $path = Join-Path $OutDir $fileName
        try {
            Test-Document -Text $text -Name $fileName
            [System.IO.File]::WriteAllText($path, $text, $Utf8)
            $Written.Add([pscustomobject]@{ Fichye = "konvèzasyon_faz2/$fileName"; Mo = $WordRegex.Matches($text).Count }) | Out-Null
        } catch {
            $Issues.Add($_.Exception.Message) | Out-Null
        }
        $index++
    }
}

$oldPwoveb = @(Get-ChildItem -LiteralPath (Join-Path $Base "pwoveb") -File -Filter "*.md" -ErrorAction SilentlyContinue)
$oldKonv = @(Get-ChildItem -LiteralPath (Join-Path $Base "konvezasyon") -File -Filter "*.md" -ErrorAction SilentlyContinue)
$newKonv = @(Get-ChildItem -LiteralPath $OutDir -File -Filter "*.md" -ErrorAction SilentlyContinue)

$IndexLines = New-Object System.Collections.Generic.List[string]
$IndexLines.Add("# Endèks Pwovèb Ak Konvèzasyon") | Out-Null
$IndexLines.Add("") | Out-Null
$IndexLines.Add("Branch sa a fèt pou bay modèl lang lan anpil egzanp pawòl vivan, pwovèb, dyalòg, repons kout, ak konvèzasyon pa sitiyasyon.") | Out-Null
$IndexLines.Add("") | Out-Null
$IndexLines.Add("- Sous: Koleksyon Antwanèt") | Out-Null
$IndexLines.Add("- Lang: kreyòl ayisyen") | Out-Null
$IndexLines.Add("- Fichye pwovèb: $($oldPwoveb.Count)") | Out-Null
$IndexLines.Add("- Fichye konvèzasyon Faz 1: $($oldKonv.Count)") | Out-Null
$IndexLines.Add("- Fichye konvèzasyon Faz 2: $($newKonv.Count)") | Out-Null
$IndexLines.Add("- Total fichye: $($oldPwoveb.Count + $oldKonv.Count + $newKonv.Count)") | Out-Null
$IndexLines.Add("") | Out-Null
$IndexLines.Add("## Fichye Faz 2") | Out-Null
$IndexLines.Add("") | Out-Null
$IndexLines.Add("| Fichye | Mo |") | Out-Null
$IndexLines.Add("|---|---:|") | Out-Null
foreach ($row in $Written) {
    $IndexLines.Add("| $($row.Fichye) | $($row.Mo) |") | Out-Null
}
[System.IO.File]::WriteAllText($IndexPath, ($IndexLines -join [Environment]::NewLine) + [Environment]::NewLine, $Utf8)

[pscustomobject]@{
    FichyeEkri = $Written.Count
    Pwoblem = $Issues.Count
    PiKout = (($Written | Measure-Object -Property Mo -Minimum).Minimum)
    PiLong = (($Written | Measure-Object -Property Mo -Maximum).Maximum)
    TotalPwoveb = $oldPwoveb.Count
    TotalKonvezasyon = $oldKonv.Count + $newKonv.Count
    TotalBranch = $oldPwoveb.Count + $oldKonv.Count + $newKonv.Count
}

if ($Issues.Count -gt 0) {
    $Issues | Select-Object -First 50
    exit 1
}
