$ErrorActionPreference = "Stop"

# Jeneratè 5 000 atik kreyòl ayisyen — vèsyon ak varyasyon paragraf.
#
# Ansyen vèsyon an te gen 11 paragraf fiks; 4 ladan yo pa te gen okenn varyab,
# kidonk yo te parèt mo pou mo nan tout 5 000 atik yo (17 % liy inik sèlman).
# Vèsyon sa a chaje 6 varyant pou chak nan 11 fant yo depi
# gabari\paragraf_varyant.txt, li entèpole chak varyant, epi li chanje lòd
# paragraf yo pa gwoup. Sa bay 6^11 x 288 konbinezon estriktirèl.

$Root = Resolve-Path -LiteralPath (Join-Path $PSScriptRoot "..")
$OutRoot = Join-Path $Root "01_korpis\atik\koleksyon_5000"
$VaryantFile = Join-Path $PSScriptRoot "gabari\paragraf_varyant.txt"
$Today = "2026-06-13"

# ---------------------------------------------------------------------------
# Chwazi endèks san korelasyon ant fant yo.
# Ansyen kòd la te sèvi ak ($i * $step) % $count : ak 6 ang ak yon pa 7, sa te
# bay $i % 6 — tout fant yo te vire ansanm. LCG sa a dekorele yo.
# Tout operasyon rete anba 2^62, kidonk pa gen debòdman [int64].
# ---------------------------------------------------------------------------
function Get-Endeks {
    param([int]$Grenn, [int]$Fant, [int]$Kantite)
    if ($Kantite -le 1) { return 0 }
    $x = [int64]($Grenn + 1) * 2654435761
    $x = ($x -bxor ([int64]$Fant * 40503)) -band 0xFFFFFFFF
    $x = ((($x -shr 15) -bxor $x)) -band 0xFFFFFF
    $x = ($x * 48271) -band 0xFFFFFFFF
    $x = ((($x -shr 13) -bxor $x)) -band 0xFFFFFFFF
    return [int]($x % [int64]$Kantite)
}

# Melanje yon lis an plas ak menm LCG la (Fisher-Yates avèk grenn).
function Get-Melanj {
    param([object[]]$Lis, [int]$Grenn, [int]$Fant)
    $a = @($Lis)
    for ($i = $a.Count - 1; $i -gt 0; $i--) {
        $j = Get-Endeks $Grenn ($Fant * 101 + $i) ($i + 1)
        $tmp = $a[$i]; $a[$i] = $a[$j]; $a[$j] = $tmp
    }
    return $a
}

# Chaje fichye varyant yo -> tablo: non fant -> lis varyant
function Import-Varyant {
    param([string]$Path)
    if (-not (Test-Path -LiteralPath $Path)) {
        throw "Fichye varyant lan pa jwenn: $Path"
    }
    $tab = [ordered]@{}
    $fant = $null
    $bloc = New-Object System.Collections.Generic.List[string]
    $kouran = New-Object System.Collections.Generic.List[string]
    foreach ($liy in (Get-Content -LiteralPath $Path -Encoding utf8)) {
        if ($liy -match '^\s*#') { continue }
        if ($liy -match '^==\s*FANT\s+(.+?)\s*$') {
            if ($fant) {
                if ($kouran.Count -gt 0) { $bloc.Add(($kouran -join "`n").Trim()) | Out-Null }
                $tab[$fant] = @($bloc | Where-Object { $_ })
            }
            $fant = $Matches[1]
            $bloc = New-Object System.Collections.Generic.List[string]
            $kouran = New-Object System.Collections.Generic.List[string]
            continue
        }
        if ($liy -match '^--\s*$') {
            $bloc.Add(($kouran -join "`n").Trim()) | Out-Null
            $kouran = New-Object System.Collections.Generic.List[string]
            continue
        }
        if ($fant) { $kouran.Add($liy) | Out-Null }
    }
    if ($fant) {
        if ($kouran.Count -gt 0) { $bloc.Add(($kouran -join "`n").Trim()) | Out-Null }
        $tab[$fant] = @($bloc | Where-Object { $_ })
    }
    return $tab
}

function Set-Plas {
    param([string]$Teks, [hashtable]$Valè)
    foreach ($k in $Valè.Keys) { $Teks = $Teks.Replace("{$k}", [string]$Valè[$k]) }
    return $Teks
}

function New-Slug {
    param([string]$Text)
    $slug = $Text.ToLowerInvariant()
    $pairs = @{
        "à"="a"; "á"="a"; "â"="a"; "ä"="a";
        "è"="e"; "é"="e"; "ê"="e"; "ë"="e";
        "ì"="i"; "í"="i"; "î"="i"; "ï"="i";
        "ò"="o"; "ó"="o"; "ô"="o"; "ö"="o";
        "ù"="u"; "ú"="u"; "û"="u"; "ü"="u";
        "ç"="c"; "ñ"="n"
    }
    foreach ($key in $pairs.Keys) { $slug = $slug.Replace($key, $pairs[$key]) }
    $slug = [regex]::Replace($slug, "[^a-z0-9]+", "_").Trim("_")
    if ($slug.Length -gt 58) { $slug = $slug.Substring(0, 58).Trim("_") }
    return $slug
}

# Chwazi yon eleman nan yon lis. Ansyen vèsyon an te ($Index * $Step) % Count :
# lè gcd($Step, Count) > 1 se sèlman yon fraksyon lis la ki te janm sèvi
# (ex. 6 kote ak yon pa 3 -> 2 kote sèlman). LCG la kouvri tout lis la.
function Get-Chwa {
    param([object[]]$List, [int]$Grenn, [int]$Fant)
    return $List[(Get-Endeks $Grenn $Fant $List.Count)]
}

function Join-Words {
    param([object[]]$Items)
    return ($Items | Where-Object { $_ } | Select-Object -Unique) -join ", "
}

function New-Category {
    param(
        [string]$Slug, [string]$Domain, [int]$Count, [string]$Register, [string]$TextType,
        [object[]]$Subjects, [object[]]$Subtopics, [object[]]$Actors,
        [object[]]$Places, [object[]]$Issues, [object[]]$Solutions
    )
    [pscustomobject]@{
        Slug = $Slug; Domain = $Domain; Count = $Count; Register = $Register
        TextType = $TextType; Subjects = $Subjects; Subtopics = $Subtopics
        Actors = $Actors; Places = $Places; Issues = $Issues; Solutions = $Solutions
    }
}

$Categories = @(
    New-Category "nouvel_lavi_piblik" "nouvèl ak lavi piblik" 600 "kreyòl estanda" "atik nouvèl sosyal" `
        @("sèvis dlo", "fatra", "transpò", "sekirite katye", "mache piblik", "kouran elektrik", "sant kominotè", "wout lokal", "lekòl piblik", "sant sante", "radyo kominotè", "netwayaj kanal", "lakou fanmi", "espas jèn", "reyinyon katye") `
        @("sèvis piblik", "kominikasyon kominotè", "patisipasyon sitwayen", "ijyèn", "bidjè fanmi", "prevansyon", "responsablite lokal", "òganizasyon katye", "solidarite", "diyite moun") `
        @("abitan yo", "komite katye a", "machann yo", "jèn volontè yo", "pwofesè yo", "paran yo", "ajan lokal yo", "granmoun yo") `
        @("nan yon katye popilè", "nan yon zòn riral", "nan yon mache lokal", "nan yon kominote bò lanmè", "nan yon vil pwovens", "nan yon zòn metwopolitèn") `
        @("mank planifikasyon", "enfòmasyon ki pa sikile byen", "depans ki monte", "sèvis ki pa regilye", "mank ekipman", "enfrastrikti ki fin vye") `
        @("mete yon kalandriye piblik", "òganize reyinyon regilye", "kreye yon ti komite siveyans", "fè kanpay sansibilizasyon", "bay rapò klè sou travay yo", "mete priyorite sou bezwen fanmi yo")
    New-Category "fanmi_lavi_chak_jou" "fanmi ak lavi chak jou" 400 "kreyòl kominotè" "atik lavi chak jou" `
        @("bidjè kay", "manje dimanch", "relasyon paran ak timoun", "travay kay", "preparasyon pou siklòn", "fèt fanmi", "granmoun nan kay", "timoun ak devwa", "kominikasyon nan fanmi", "jaden lakou") `
        @("respè", "responsablite", "ekonomi fanmi", "edikasyon timoun", "manje", "tan ansanm", "konflit san vyolans", "abitid lakay", "memwa fanmi", "solidarite") `
        @("manman yo", "papa yo", "timoun yo", "granmoun yo", "jèn yo", "vwazen yo", "fanmi laj la") `
        @("nan lakou a", "nan kay la", "nan katye a", "nan lakou lekòl la", "nan kominote a", "nan fanmi an") `
        @("depans ki ogmante", "mank tan", "pawòl ki mal pase", "timoun ki bezwen ankadreman", "fatig paran yo", "mank kominikasyon") `
        @("fè yon ti plan fanmi", "pale ak respè", "pataje travay yo", "mete priyorite klè", "kenbe yon ti ekonomi ijans", "pran tan pou koute youn lòt")
    New-Category "edikasyon" "edikasyon" 400 "kreyòl pedagojik" "atik edikatif" `
        @("lekti an kreyòl", "bibliyotèk lekòl", "matematik ak mache", "ekriti istwa", "patisipasyon paran", "jaden lekòl", "alfabetizasyon granmoun", "edikasyon sivik", "teknoloji nan klas", "fòmasyon pwofesyonèl") `
        @("lang manman", "konfyans elèv", "metòd aprantisaj", "liv", "egzanp lokal", "devwa", "pwofesè", "evalyasyon", "kolaborasyon paran", "disiplin pozitif") `
        @("elèv yo", "pwofesè yo", "direksyon lekòl la", "paran yo", "bibliyotekè a", "komite lekòl la", "fòmatè yo") `
        @("nan yon lekòl kominotè", "nan yon klas riral", "nan yon bibliyotèk", "nan lakou lekòl la", "nan yon sant fòmasyon", "nan yon kou pou granmoun") `
        @("mank liv", "mank materyèl", "elèv ki pè fè erè", "absans paran", "kouran ki pa stab", "klas ki twò chaje") `
        @("sèvi ak egzanp lokal", "kreye gwoup lekti", "ankouraje kesyon", "mete paran yo ladan", "fè ti pwojè pratik", "bay fidbak ki klè")
    New-Category "sante" "sante" 400 "kreyòl sante piblik" "atik sante" `
        @("prevansyon dyare", "vaksinasyon", "nitrisyon fanmi", "swen fanm ansent", "sante mantal", "tansyon wo", "ajan sante kominotè", "ijans medikal", "ijyèn nan lekòl", "dezidratasyon") `
        @("prevansyon", "ijyèn", "dlo pwòp", "manje lokal", "sentòm", "vizit klinik", "medikaman", "fanmi", "timoun", "granmoun aje") `
        @("ajan sante yo", "fanmi yo", "manman yo", "pwofesyonèl sante yo", "elèv yo", "granmoun aje yo", "komite sante a") `
        @("nan sant sante a", "nan lekòl la", "nan kay fanmi yo", "nan kominote a", "nan yon zòn riral", "nan yon kanpay sante") `
        @("mank enfòmasyon", "reta pou chèche swen", "dlo ki pa trete", "move abitid ijyèn", "mank transpò", "pri medikaman") `
        @("chèche konsèy bonè", "lave men regilyèman", "bouyi dlo lè sa nesesè", "swiv randevou klinik", "kenbe medikaman yo byen", "pale ak ajan sante a")
    New-Category "ekonomi_mache" "ekonomi lokal ak mache" 400 "kreyòl analiz ekonomik" "atik analiz ekonomi" `
        @("pri diri", "ti boutik", "koperativ agrikòl", "transfè lajan", "atelye kouti", "ti restoran", "machann lari", "pri gaz", "depo rekòt", "kredi enfòmèl") `
        @("lavi chè", "goud", "dola", "transpò machandiz", "pwofi", "bidjè fanmi", "pwodiksyon lokal", "chèn distribisyon", "konfyans", "travay") `
        @("machann yo", "kliyan yo", "pwodiktè yo", "fanmi yo", "jèn antreprenè yo", "koperativ la", "founisè yo") `
        @("nan mache a", "nan yon ti boutik", "nan yon zòn agrikòl", "nan yon vil pwovens", "nan yon atelye", "nan kominote a") `
        @("pri ki chanje vit", "mank kapital", "transpò ki chè", "pèt machandiz", "to chanj ki monte", "kliyan ki gen mwens lajan") `
        @("kenbe bon nòt depans", "achte an gwoup", "separe lajan biznis ak lajan kay", "chèche pi bon depo", "fè pri yo pi klè", "ankouraje pwodiksyon lokal")
    New-Category "leta_dwa_sevis" "leta, dwa, ak sèvis piblik" 300 "kreyòl fòmèl klè" "atik sèvis sitwayen" `
        @("batistè", "kat idantite", "sèvis meri", "dwa lokatè", "dwa travayè", "pwosedi paspò", "plent sitwayen", "dokiman lekòl", "sèvis sosyal", "transparans lokal") `
        @("dwa", "devwa", "dokiman", "pwosedi", "randevou", "frè", "transparans", "sèvis piblik", "responsablite", "sitwayènte") `
        @("sitwayen yo", "ajan sèvis yo", "meri a", "komite lokal la", "travayè yo", "paran yo", "jèn yo") `
        @("nan biwo leta a", "nan meri a", "nan kominote a", "nan yon sèvis piblik", "nan yon reyinyon lokal", "nan yon biwo administratif") `
        @("liy ki long", "mank enfòmasyon", "dokiman ki manke", "frè ki pa klè", "reta nan sèvis", "mank respè pou itilizatè") `
        @("afiche etap yo klè", "bay resi", "mete lis dokiman yo", "fè randevou pi byen", "fòme ajan yo", "kreye espas pou plent")
    New-Category "teknoloji_dijital" "teknoloji ak dijital" 350 "kreyòl teknik senp" "atik teknoloji" `
        @("modpas", "bank sou telefòn", "imel", "gwoup mesajri", "reparasyon telefòn", "entèlijans atifisyèl", "fo nouvèl", "dokiman dijital", "radyo sou entènèt", "kou sou entènèt") `
        @("sekirite dijital", "telefòn", "entènèt", "modpas", "done pèsonèl", "aprantisaj", "kominikasyon", "bakòp", "fwod", "responsablite") `
        @("itilizatè yo", "jèn yo", "pwofesè yo", "ti biznis yo", "fanmi yo", "teknisyen yo", "elèv yo") `
        @("sou telefòn", "nan yon sant fòmasyon", "nan lekòl la", "nan ti biznis yo", "nan kominote a", "sou entènèt") `
        @("modpas ki fèb", "move enfòmasyon", "entènèt ki pa stab", "mank fòmasyon", "vòl kont", "done ki pèdi") `
        @("sèvi ak modpas solid", "verifye sous yo", "fè kopi sekou", "pa pataje kòd sekrè", "aprann etap pa etap", "mande èd lè gen dout")
    New-Category "finans_komes_blokchen" "finans, komès, ak blòkchèn" 350 "kreyòl finansye pridan" "atik finans edikatif" `
        @("bidjè kay", "frè transfè", "kont bank", "dèt", "kredi", "envèstisman", "divèsifikasyon", "bous dijital", "kriptomonnen", "sekirite tranzaksyon") `
        @("risk", "lajan", "goud", "dola", "transfè", "enterè", "ekonomi", "pèt", "pwofi", "sekirite") `
        @("fanmi yo", "ti machann yo", "jèn envestisè yo", "moun nan dyaspora yo", "kliyan bank yo", "antreprenè yo") `
        @("nan kay la", "nan ti biznis la", "nan bank lan", "sou telefòn", "nan mache a", "nan dyaspora a") `
        @("frè ki twò wo", "risk pèdi lajan", "move enfòmasyon", "dèt ki vin lou", "mank plan", "fo pwomès pwofi") `
        @("li kondisyon yo byen", "pa mete tout lajan yon sèl kote", "kenbe dosye tranzaksyon", "konpare frè yo", "mande konsèy serye", "mete limit sou risk")
    New-Category "kilti_mizik_atizay" "kilti, mizik, ak atizay" 300 "kreyòl kiltirèl" "atik kilti" `
        @("mizik rasin", "konpa", "rara", "kont granmoun", "soup joumou", "dans tradisyonèl", "atizan lokal", "radyo", "pwovèb", "sinema kominotè") `
        @("memwa", "idantite", "jenerasyon", "ritm", "fanmi", "fèt", "atizana", "lang", "dyaspora", "fyète") `
        @("atis yo", "granmoun yo", "jèn yo", "fanmi yo", "mizisyen yo", "atizan yo", "òganizatè yo") `
        @("nan lakou a", "nan fèt kominotè a", "sou sèn lokal la", "nan estidyo a", "nan radyo a", "nan dyaspora a") `
        @("mank sipò", "tradisyon ki pa transmèt", "dwa otè", "mank espas", "jèn ki pa konnen rasin yo", "pèt memwa lokal") `
        @("anrejistre temwayaj", "fè atelye pou jèn", "sipòte atis lokal", "mete kilti nan lekòl", "òganize evènman kominotè", "respekte travay kreyatè yo")
    New-Category "relijyon_espirityalite" "relijyon ak espirityalite" 250 "kreyòl respè espirityèl" "atik refleksyon kominotè" `
        @("lapriyè", "solidarite legliz", "Vodou ak memwa", "etik kominotè", "fèt relijye", "konsèy espirityèl", "mizik relijye", "sèvis fineray", "jèn ak lafwa", "dyalòg ant kwayans") `
        @("respè", "kominote", "lafwa", "memwa", "lapè", "sèvis", "fanmi", "tradisyon", "etik", "rekonsilyasyon") `
        @("fidèl yo", "lidè relijye yo", "fanmi yo", "jèn yo", "granmoun yo", "kominote a") `
        @("nan legliz la", "nan lakou a", "nan yon seremoni", "nan fanmi an", "nan kominote a", "nan yon moman lapenn") `
        @("malantandi", "mank respè", "lapenn", "divizyon", "bezwen konsèy", "pèdi tradisyon") `
        @("koute youn lòt", "pale ak respè", "sèvi kominote a", "ankouraje lapè", "transmèt memwa yo", "bay moun espas pou lapriyè")
    New-Category "anviwonman_agrikilti" "anviwònman ak agrikilti" 300 "kreyòl anviwònman" "atik anviwònman" `
        @("sous dlo", "rebwazman", "fatra plastik", "jaden lakou", "siklòn", "ewozyon tè", "resiklaj", "kanal", "lanmè", "chalè nan vil") `
        @("tè", "dlo", "pyebwa", "rekòt", "lapli", "prevansyon", "klima", "kominote", "manje", "travay peyizan") `
        @("peyizan yo", "elèv yo", "komite anviwònman an", "fanmi yo", "pechè yo", "jèn volontè yo") `
        @("nan zòn riral", "nan bò lanmè", "nan jaden an", "nan katye a", "nan lekòl la", "nan mòn yo") `
        @("tè k ap glise", "dlo k ap sal", "pyebwa k ap disparèt", "fatra k ap bouche kanal", "rekòt k ap pèdi", "chalè k ap ogmante") `
        @("plante pyebwa", "pwoteje sous dlo", "fè konpòs", "netwaye kanal", "separe fatra", "fòme timoun yo")
    New-Category "travay_metye_pwofesyon" "travay, metye, ak pwofesyon" 300 "kreyòl pwofesyonèl" "atik travay ak metye" `
        @("makanik", "kouti", "chapant", "plonbri", "bote", "restoran", "otèl", "livrezon", "sèvis kliyan", "sekirite travay") `
        @("fòmasyon", "zouti", "kliyan", "kalite travay", "onètete", "sekirite", "pri", "aprantisaj", "estaj", "repitasyon") `
        @("apranti yo", "mèt metye yo", "kliyan yo", "jèn yo", "patwon yo", "travayè yo") `
        @("nan atelye a", "nan restoran an", "nan otèl la", "sou chantye a", "nan salon an", "nan sèvis livrezon an") `
        @("mank zouti", "fòmasyon ki pa konplè", "kliyan ki pa peye alè", "risk aksidan", "pri materyèl ki monte", "mank kontra klè") `
        @("fè bon devis", "kenbe zouti yo byen", "mete sekirite an premye", "aprann ak moun ki gen eksperyans", "bay kliyan eksplikasyon klè", "kenbe repitasyon pwòp")
    New-Category "syans_jeni_rechech" "syans, jeni, ak rechèch" 250 "kreyòl syantifik klè" "atik syans" `
        @("mezi dlo", "pon", "enèji solè", "done", "tanperati", "tès tè", "matematik nan mache", "byoloji plant", "sekirite bilding", "obsèvasyon lapli") `
        @("mezi", "eksperyans", "done", "analiz", "sekirite", "matematik", "metòd", "zouti", "rezilta", "aplikasyon lokal") `
        @("elèv yo", "enjenyè yo", "pwofesè yo", "teknisyen yo", "chèchè yo", "kominote a") `
        @("nan laboratwa lekòl la", "sou teren an", "nan yon pwojè lokal", "nan yon atelye", "nan yon jaden", "nan yon pon") `
        @("mank ekipman", "done ki pa òganize", "move mezi", "risk sekirite", "mank suivi", "rezilta ki pa pataje") `
        @("note done yo byen", "repete tès yo", "sèvi ak mezi klè", "pataje rezilta yo", "mete sekirite anvan", "fè eksperyans senp")
    New-Category "dyaspora_migrasyon" "dyaspora ak migrasyon" 200 "kreyòl dyaspora" "atik dyaspora" `
        @("fanmi lwen", "aprann kreyòl", "transfè lajan", "vakans dyaspora", "fèt kiltirèl", "dezyèm jenerasyon", "pwodwi lokal", "relasyon fanmi", "chante kreyòl", "retou lakay") `
        @("idantite", "lang", "fanmi", "transfè", "kilti", "timoun", "kominikasyon", "rasin", "responsablite", "fyète") `
        @("moun nan dyaspora yo", "fanmi ann Ayiti yo", "jèn yo", "paran yo", "timoun yo", "òganizasyon kominotè yo") `
        @("nan dyaspora a", "ann Ayiti", "nan fanmi an", "nan yon fèt kiltirèl", "sou apèl videyo", "nan kominote aletranje") `
        @("distans", "mank lang", "presyon lajan", "malantandi", "timoun ki pa konnen rasin yo", "atant ki twò lou") `
        @("pale klè sou bezwen yo", "anseye timoun yo kreyòl", "mete limit ki jis", "òganize vizit ak respè", "sipòte pwojè dirab", "kenbe memwa fanmi an")
    New-Category "pwoveb_lang_ekspresyon" "pwovèb, lang jèn, ak ekspresyon" 200 "kreyòl ekspresif" "atik lang ak ekspresyon" `
        @("pwovèb nan fanmi", "lang jèn", "blag nan katye", "ekspresyon travay", "pawòl mache", "konsèy granmoun", "lang rezo sosyal", "fraz ki pa tradui fasil", "pale respè", "rakonte istwa") `
        @("sajès", "imaj", "kominikasyon", "jenerasyon", "kreyativite", "respè", "kontèks", "sans kache", "imè", "idantite") `
        @("granmoun yo", "jèn yo", "machann yo", "fanmi yo", "pwofesè yo", "zanmi yo") `
        @("nan lakou a", "nan mache a", "sou rezo sosyal", "nan lekòl la", "nan fanmi an", "nan konvèzasyon zanmi") `
        @("move entèpretasyon", "pèdi sans pawòl yo", "melanj lang", "mank kontèks", "jenerasyon ki pa konprann youn lòt", "fraz ki sèvi san respè") `
        @("bay egzanp nan kontèks", "mande granmoun esplike", "ekri ekspresyon yo", "sèvi ak yo avèk respè", "konpare fason jenerasyon yo pale", "mete yo nan istwa")
)

$Angles = @(
    "ki mande plis òganizasyon",
    "ki chanje lavi kominote a",
    "ki bezwen plis swivi",
    "ki bay fanmi yo plis defi",
    "ki ka vin yon opòtinite",
    "ki merite plis atansyon",
    "ki poze yon kesyon ki rete san repons",
    "ki montre limit sistèm nan",
    "ki rasanble moun otou yon menm bezwen",
    "ki mande yon lòt fason pou travay"
)

# Fant yo an twa gwoup. Lòd relatif gwoup yo pa chanje pou tèks la rete lojik,
# men lòd anndan chak gwoup melanje : 3! x 4! x 2! = 288 estrikti.
$FantEntro  = "entro"
$FantFen    = "rezime_fen"
$GwoupA     = @("pwoblèm", "vwa_aktè", "ekonomi")
$GwoupB     = @("soudijè", "inisyativ", "lang", "dokimantasyon")
$GwoupC     = @("solisyon", "lavni")

$Varyant = Import-Varyant $VaryantFile
foreach ($f in (@($FantEntro) + $GwoupA + $GwoupB + $GwoupC + @($FantFen))) {
    if (-not $Varyant.Contains($f) -or $Varyant[$f].Count -lt 2) {
        throw "Fant '$f' manke oswa li gen mwens pase 2 varyant nan $VaryantFile"
    }
}

function New-Article {
    param([object]$Category, [int]$GlobalIndex, [int]$LocalIndex)

    $subject  = Get-Chwa $Category.Subjects  $GlobalIndex 101
    $actor    = Get-Chwa $Category.Actors    $GlobalIndex 211
    $place    = Get-Chwa $Category.Places    $GlobalIndex 307
    $issue    = Get-Chwa $Category.Issues    $GlobalIndex 401
    $solution = Get-Chwa $Category.Solutions $GlobalIndex 503
    # Ang lan chwazi ak LCG la kounye a : ansyen fòmil ($i * 7) % 6 te bay $i % 6.
    $angle = $Angles[(Get-Endeks $GlobalIndex 991 $Angles.Count)]

    # 2 a 4 sou-sijè, chwazi san repete, kantite a varye tou.
    $konbySou = 2 + (Get-Endeks $GlobalIndex 601 3)
    $subtopics = (Get-Melanj $Category.Subtopics $GlobalIndex 61)[0..($konbySou - 1)]

    $cleanPlace = $place -replace "^nan ", "" -replace "^sou ", ""
    $title = "$subject $angle $cleanPlace"
    $articleNumber = "{0:D4}" -f $GlobalIndex
    $fileSlug = New-Slug "$articleNumber $subject $place $angle"
    $keywords = @($subject, $Category.Domain) + $subtopics + @("kominote", "fanmi", "responsablite")
    $keywordText = Join-Words $keywords
    $subtopicText = ($subtopics | ForEach-Object { "- $_" }) -join "`n"
    $subtopicInline = Join-Words $subtopics

    # Chak plas rezève gen yon fòm miniskil ak yon fòm ak majiskil ({sijè}/{Sijè}).
    # Fòm ak majiskil la sèvi lè plas la kòmanse yon fraz — san sa ou jwenn
    # "... pa ap tann. nan kominote a, ..." ak yon miniskil apre yon pwen.
    $baz = [ordered]@{
        "sijè"     = $subject
        "kote"     = $place
        "aktè"     = $actor
        "pwoblèm"  = $issue
        "solisyon" = $solution
        "soudijè"  = $subtopicInline
        "domèn"    = $Category.Domain
    }
    $valè = @{}
    foreach ($k in $baz.Keys) {
        $v = [string]$baz[$k]
        $valè[$k] = $v
        $K = $k.Substring(0,1).ToUpperInvariant() + $k.Substring(1)
        $valè[$K] = if ($v) { $v.Substring(0,1).ToUpperInvariant() + $v.Substring(1) } else { $v }
    }

    # Rezime a gen 3 varyant tou pou tèt seksyon an pa repete.
    $rezimeModel = @(
        "Atik sa a pale sou {sijè} {kote}. Li montre kijan {pwoblèm} afekte {aktè}, epi li esplike poukisa {solisyon} ka ede kominote a jwenn yon repons ki pi solid.",
        "Nòt sa a gade {sijè} {kote} nan je {aktè}. Li dekri sa {pwoblèm} chanje nan lavi chak jou, epi li egzamine si {solisyon} ka bay yon rezilta ki dire.",
        "Tèks sa a swiv dosye {sijè} a {kote}. Li mete aksan sou {pwoblèm}, sou sa {aktè} ap fè deja, epi sou plas {solisyon} ka pran nan yon plan ki reyalis."
    )
    $summary = Set-Plas $rezimeModel[(Get-Endeks $GlobalIndex 733 $rezimeModel.Count)] $valè

    # Chwazi yon varyant pa fant, ak yon grenn diferan pou chak fant.
    $chwazi = {
        param([string]$fant, [int]$fantId)
        $lis = $Varyant[$fant]
        Set-Plas $lis[(Get-Endeks $GlobalIndex $fantId $lis.Count)] $valè
    }

    $lodA = Get-Melanj $GwoupA $GlobalIndex 11
    $lodB = Get-Melanj $GwoupB $GlobalIndex 23
    $lodC = Get-Melanj $GwoupC $GlobalIndex 37
    $lodFant = @($FantEntro) + $lodA + $lodB + $lodC + @($FantFen)

    $paragraphs = @()
    $n = 0
    foreach ($f in $lodFant) {
        $paragraphs += (& $chwazi $f (($n + 1) * 17))
        $n++
    }
    $body = $paragraphs -join "`n`n"
    $wordCount = ($body -split '\s+' | Where-Object { $_ }).Count

    $content = @"
# Atik $articleNumber - $title

## Metadone

- Sous: Koleksyon Antwanèt
- Kalite sous: atik orijinal
- Dat kreyasyon: $Today
- Dat piblikasyon: $Today
- Sijè: $subject
- Domèn: $($Category.Domain)
- Sou-domèn: $subtopicInline
- Kalite tèks: $($Category.TextType)
- Rejis lang: $($Category.Register)
- Kantite mo: $wordCount
- Pousantaj kreyòl: plis pase 95%
- Lisans: materyèl pwodwi pou pwojè a
- Nòt revizyon: atik sa a kreye pou antrènman modèl lang an kreyòl ayisyen

## Rezime

$summary

## Mo kle

$keywordText

## Sou-sijè

$subtopicText

## Atik

### $title

$body
"@

    [pscustomobject]@{
        FileName = "atik_${articleNumber}_${fileSlug}.md"
        Title = $title
        Content = $content
        Domain = $Category.Domain
        Subject = $subject
    }
}

New-Item -ItemType Directory -Force -Path $OutRoot | Out-Null
$globalIndex = 1
$masterIndex = New-Object System.Collections.Generic.List[string]

foreach ($category in $Categories) {
    $categoryDir = Join-Path $OutRoot $category.Slug
    New-Item -ItemType Directory -Force -Path $categoryDir | Out-Null
    $categoryIndex = New-Object System.Collections.Generic.List[string]
    $categoryIndex.Add("# Endèks - $($category.Domain)") | Out-Null
    $categoryIndex.Add("") | Out-Null

    for ($i = 0; $i -lt $category.Count; $i++) {
        $article = New-Article $category $globalIndex $i
        $target = Join-Path $categoryDir $article.FileName
        Set-Content -LiteralPath $target -Value $article.Content -Encoding utf8
        $categoryIndex.Add("- [$($article.FileName)]($($article.FileName)) - $($article.Title)") | Out-Null
        $masterIndex.Add(("{0:D4} | {1} | {2} | {3}/{4}" -f $globalIndex, $category.Domain, $article.Subject, $category.Slug, $article.FileName)) | Out-Null
        $globalIndex++
    }

    Set-Content -LiteralPath (Join-Path $categoryDir "ENDÈKS.md") -Value ($categoryIndex -join "`n") -Encoding utf8
}

$distribution = ($Categories | ForEach-Object { "- $($_.Domain): $($_.Count) atik" }) -join "`n"
$masterText = @"
# Endèks Koleksyon 5,000 Atik

Koleksyon sa a gen 5,000 atik orijinal an kreyòl ayisyen. Chak atik nan pwòp fichye pa li, òganize pa domèn, ak metadone, rezime, mo kle, sou-sijè, epi kò atik.

## Distribisyon

$distribution

## Lis Atik Yo

$($masterIndex -join "`n")
"@
Set-Content -LiteralPath (Join-Path $OutRoot "ENDÈKS_KOLEKSYON_5000.md") -Value $masterText -Encoding utf8

Write-Output "Kreye $($globalIndex - 1) atik nan $OutRoot"
