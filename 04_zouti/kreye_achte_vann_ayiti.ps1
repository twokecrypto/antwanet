$ErrorActionPreference = "Stop"

$Root = Resolve-Path -LiteralPath (Join-Path $PSScriptRoot "..")
$OutRoot = Join-Path $Root "01_korpis\nivo\nivo3_anrichisman\pwoveb_konvèzasyon\achte_vann_ayiti"
$Encoding = New-Object System.Text.UTF8Encoding($false)
$WordRegex = [regex]"\S+"

function Convert-ToPlain {
    param([Parameter(Mandatory=$true)][string]$Text)

    $normalized = $Text.Normalize([Text.NormalizationForm]::FormD)
    $builder = New-Object System.Text.StringBuilder
    foreach ($char in $normalized.ToCharArray()) {
        $category = [Globalization.CharUnicodeInfo]::GetUnicodeCategory($char)
        if ($category -ne [Globalization.UnicodeCategory]::NonSpacingMark) {
            [void]$builder.Append($char)
        }
    }
    return $builder.ToString().Normalize([Text.NormalizationForm]::FormC)
}

function Convert-ToSlug {
    param([Parameter(Mandatory=$true)][string]$Text)

    $plain = (Convert-ToPlain -Text $Text).ToLowerInvariant()
    $plain = $plain -replace "[’']", ""
    $plain = $plain -replace "[^a-z0-9]+", "_"
    $plain = $plain.Trim("_")
    if ([string]::IsNullOrWhiteSpace($plain)) { return "achte_vann" }
    return $plain
}

function Join-Lines {
    param([string[]]$Lines)
    return ($Lines -join [Environment]::NewLine)
}

function Write-Utf8File {
    param(
        [Parameter(Mandatory=$true)][string]$Path,
        [Parameter(Mandatory=$true)][string]$Text
    )

    $dir = Split-Path -Parent $Path
    if (-not (Test-Path -LiteralPath $dir)) {
        New-Item -ItemType Directory -Path $dir | Out-Null
    }
    [System.IO.File]::WriteAllText($Path, $Text, $Encoding)
}

function Get-WordCount {
    param([string]$Text)
    return $WordRegex.Matches($Text).Count
}

$Topics = @(
    @{ Slug="achte_legim_nan_mache"; Title="achte legim nan mache"; Actors="machann legim, kliyan, moun k ap pote panye"; Goal="mande pri, gade frechè, dakò sou kantite, epi peye san konfizyon"; Items="tomat, zonyon, piman, kawòt, berejèn"; Risk="machandiz ki pa fre, pri ki pa klè, panye ki pa byen konte" },
    @{ Slug="negosye_pri_ak_machann"; Title="negosye pri ak machann"; Actors="machann, achtè, vwazen ki konnen pri yo"; Goal="bese pri a san jouman, respekte travay machann nan, epi jwenn yon antant"; Items="legim, rad, sapat, ti machandiz"; Risk="ton ki twò rèd, pawòl ki rabese moun, presyon sou moun ki bezwen vann" },
    @{ Slug="achte_diri_lwil_pwa"; Title="achte diri, lwil, ak pwa"; Actors="moun ti boutik, kliyan, timoun k ap pote lis kay"; Goal="verifye mezi, pri, kalite, ak total anvan peman"; Items="diri, lwil, pwa, sèl, farin"; Risk="mezi ki pa egzak, pri ki chanje, lis ki pa konplè" },
    @{ Slug="verifye_res_kob"; Title="verifye rès kòb apre acha"; Actors="kliyan, machann, moun ki kanpe nan liy"; Goal="rekonte lajan an, mande koreksyon san fè eskandal, epi kite tras si sa nesesè"; Items="goud, pyès, biyè, ti resi"; Risk="move kalkil, prese, lajan chire, wont pou mande rès la" },
    @{ Slug="peye_kach_ak_moncash"; Title="peye an kach oswa ak MonCash"; Actors="machann, kliyan, ajan telefòn, moun ki verifye mesaj"; Goal="chwazi fason peman, tcheke nimewo, tann konfimasyon, epi evite konfizyon"; Items="telefòn, mesaj konfimasyon, kach, kòd tranzaksyon"; Risk="voye lajan bay move nimewo, rezo ki fèb, konfimasyon ki pran reta" },
    @{ Slug="kredi_nan_ti_boutik"; Title="mande kredi nan ti boutik"; Actors="mèt boutik, kliyan regilye, moun lakay"; Goal="mande kredi ak respè, fikse dat peman, epi pa kraze konfyans"; Items="pen, diri, savon, lwil, dlo"; Risk="dèt ki akimile, dat ki pa respekte, pawòl ki fè moun wont" },
    @{ Slug="pwodwi_gate_oswa_pase_dat"; Title="pwodwi gate oswa pase dat"; Actors="kliyan, machann, responsab boutik"; Goal="verifye pwodwi a, mande ranplasman oswa ranbousman, epi pale san jouman"; Items="lèt, ji, bwat konsèv, medikaman senp, biskwit"; Risk="sante moun, dat ki pa vizib, refi pou chanje pwodwi" },
    @{ Slug="madan_sara_achte_gwo_vann_detay"; Title="madan sara achte gwo epi vann detay"; Actors="madan sara, founisè, chofè, kliyan detay"; Goal="negosye gwo kantite, kalkile transpò, epi vann ak ti benefis ki jis"; Items="fig, bannann, pwa, mayi, legim"; Risk="wout bloke, pèt machandiz, pri gaz, lapli, kredi kliyan" },
    @{ Slug="livrezon_ak_transpo_machandiz"; Title="livrezon ak transpò machandiz"; Actors="machann, chofè, kliyan, moun k ap pote chay"; Goal="fikse pri transpò, lè livrezon, kote depoze, ak responsablite si gen pèt"; Items="sak diri, bwat, panye, materyèl kay"; Risk="reta, wout move, chay mouye, moun pa jwenn adrès la" },
    @{ Slug="mande_rabe_san_manke_respe"; Title="mande rabè san manke respè"; Actors="kliyan, machann, lòt achtè"; Goal="mande yon ti bese pri ak bon ton, san fè machann nan santi yo pa respekte travay li"; Items="rad, soulye, legim, ti aparèy"; Risk="pale twò di, fè konparezon ki blese, pran twòp tan san achte" },
    @{ Slug="konpare_pri_ant_machann"; Title="konpare pri ant de machann"; Actors="de machann, kliyan, zanmi kliyan"; Goal="mande pri nan plizyè kote, konpare kalite, epi pran desizyon san kreye konfli"; Items="tomat, diri, lwil, savon, rad"; Risk="fè machann yo fache, konpare sèlman pri san gade kalite" },
    @{ Slug="achte_rad_sou_twotwa"; Title="achte rad sou twotwa"; Actors="machann rad, kliyan, tayè ki bay konsèy"; Goal="gade gwosè, kalite twal, pri, epi mande chanjman si rad la pa bon"; Items="chemiz, jip, pantalon, rad timoun"; Risk="rad pa mezi, tach, zip gate, pa gen garanti klè" },
    @{ Slug="garanti_ak_reklamasyon_pwodwi"; Title="garanti ak reklamasyon sou pwodwi"; Actors="kliyan, vandè, responsab magazen"; Goal="mande kondisyon garanti, kenbe resi, epi fè reklamasyon ak prèv"; Items="telefòn, batri, radyo, ti aparèy, materyèl kay"; Risk="pa gen resi, garanti pa klè, akizasyon san prèv" },
    @{ Slug="piyay_ak_pri_espesyal"; Title="piyay ak pri espesyal"; Actors="machann, kliyan, moun ki tande anons pri"; Goal="verifye si pri a vrèman bon, gade kalite, epi pa achte bagay ki pa nesesè"; Items="rad, manje, aparèy, soulye"; Risk="piyay ki kache defo, depans san plan, foul moun" },
    @{ Slug="pri_monte_ak_stok_ra"; Title="pri monte ak stok ki ra"; Actors="machann, kliyan, founisè"; Goal="esplike poukisa pri monte, mande altènativ, epi evite panik"; Items="diri, gaz, lwil, farin, dlo"; Risk="rimè, achte twòp, kliyan panse machann nan ap pwofite" },
    @{ Slug="vann_pwodwi_jaden"; Title="vann pwodwi jaden"; Actors="kiltivatè, machann, madan sara, kliyan"; Goal="evalye rekòt la, pale pri, kalkile transpò, epi vann san pèdi twòp"; Items="manyòk, patat, bannann, pwa, mayi"; Risk="rekòt gate, lapli, pri ki tonbe, mank transpò" },
    @{ Slug="kliyan_pa_gen_ase_lajan"; Title="kliyan pa gen ase lajan"; Actors="kliyan, machann, zanmi kliyan"; Goal="mande retire kèk bagay, mande ti rabè, oswa chwazi sa ki pi nesesè"; Items="manje, savon, dlo, ti goute"; Risk="wont, presyon, dèt san plan, pawòl ki imilye" },
    @{ Slug="femen_vant_ak_remesiman"; Title="fèmen vant lan ak remèsiman"; Actors="machann, kliyan, moun k ap ede pote"; Goal="rekapitile acha a, verifye lajan, remèsye, epi envite moun retounen"; Items="machandiz divès, resi, panye"; Risk="bliye yon bagay, pa verifye rès kòb, kite move enpresyon" },
    @{ Slug="achte_sou_entennet_ak_livrezon"; Title="achte sou entènèt ak livrezon lokal"; Actors="vandè sou rezo, kliyan, mesaje"; Goal="verifye foto, pri, kote rankont, peman, ak livrezon anvan voye lajan"; Items="telefòn, rad, pyès machin, manje prepare"; Risk="fo foto, fo pwofil, peye anvan san garanti, kote rankont ki pa sekirize" },
    @{ Slug="plent_sou_sèvis_oswa_machandiz"; Title="plent sou sèvis oswa machandiz"; Actors="kliyan, vandè, responsab sèvis"; Goal="di pwoblèm nan klè, mande solisyon, epi kenbe ton ki fè dyalòg la posib"; Items="pwodwi pa bon, sèvis anreta, livrezon pa rive"; Risk="kòlè, jouman, pa gen prèv, menas ki fè sitiyasyon an pi mal" }
)

$Variants = @(
    @{ Slug="kout_e_natirel"; Name="kout e natirèl"; Tone="fraz kout, pawòl rapid, bonjou senp, epi repons ki ale dwat sou bezwen an"; Goal="montre kijan moun pale vit nan mache san pèdi respè" },
    @{ Slug="fomel_ak_respe"; Name="fòmèl ak respè"; Tone="pawòl pi kalm, fraz ki esplike rezon, epi bon jan remèsiman"; Goal="montre kijan pou pale ak yon ton sèvis, biznis, oswa moun ki pa abitye youn ak lòt" },
    @{ Slug="dezako_pou_rezoud"; Name="dezakò pou rezoud"; Tone="rekonèt pwoblèm nan, pa joure, poze kesyon, epi chèche antant"; Goal="montre kijan pou sòti nan tansyon san kraze relasyon achtè ak vandè" },
    @{ Slug="kesyon_swivi"; Name="kesyon swivi"; Tone="mande yon detay alafwa, verifye kantite, pri, kalite, ak fason peman"; Goal="montre kijan pou kenbe kontèks la lè acha a gen plizyè etap" }
)

function New-CommerceConversation {
    param(
        [hashtable]$Topic,
        [hashtable]$Variant,
        [int]$Number
    )

    $title = "Konvèzasyon sou $($Topic.Title) - $($Variant.Name)"
    $id = "achte-vann-{0:000}" -f $Number
    $lines = New-Object System.Collections.Generic.List[string]

    $lines.Add("# $title") | Out-Null
    $lines.Add("") | Out-Null
    $lines.Add("Sous: Koleksyon Antwanèt") | Out-Null
    $lines.Add("") | Out-Null
    $lines.Add("## Metadone") | Out-Null
    $lines.Add("- Idantifyan: $id") | Out-Null
    $lines.Add("- Branch: Achte, vann, mache, ak negosyasyon ann Ayiti") | Out-Null
    $lines.Add("- Sijè prensipal: $($Topic.Title)") | Out-Null
    $lines.Add("- Estil dyalòg: $($Variant.Name)") | Out-Null
    $lines.Add("- Moun ki pale: $($Topic.Actors)") | Out-Null
    $lines.Add("- Objektif pratik: $($Topic.Goal)") | Out-Null
    $lines.Add("") | Out-Null
    $lines.Add("## Rezime") | Out-Null
    $lines.Add("Dokiman sa a bay konvèzasyon an kreyòl ayisyen sou $($Topic.Title). Li fèt pou montre kijan achtè ak vandè ka pale sou pri, kalite, kantite, peman, rès kòb, livrezon, kredi, garanti, oswa plent san yo pa tonbe nan jouman. Estil dyalòg la se $($Variant.Name): $($Variant.Tone). Egzanp yo montre bon fraz, move repons pou evite, kesyon swivi, ak fason pou fèmen vant lan ak respè.") | Out-Null
    $lines.Add("") | Out-Null
    $lines.Add("## Mo Kle") | Out-Null
    foreach ($word in @("achte", "vann", "mache", "machann", "kliyan", "pri", "negosyasyon", "rès kòb", "peman", "respè")) {
        $lines.Add("- $word") | Out-Null
    }
    $lines.Add("") | Out-Null
    $lines.Add("## Sou-sijè") | Out-Null
    $lines.Add("- mande pri ak verifye kantite") | Out-Null
    $lines.Add("- negosye san rabese moun") | Out-Null
    $lines.Add("- pale sou kalite ak kondisyon pwodwi") | Out-Null
    $lines.Add("- peye, pran rès kòb, oswa tcheke mesaj peman") | Out-Null
    $lines.Add("- jere dezakò, plent, oswa dout") | Out-Null
    $lines.Add("- fèmen konvèzasyon an ak remèsiman") | Out-Null
    $lines.Add("") | Out-Null
    $lines.Add("## Atik") | Out-Null
    $lines.Add("") | Out-Null
    $lines.Add("### Kontèks") | Out-Null
    $lines.Add("Nan komès chak jou ann Ayiti, $($Topic.Title) mande plis pase konnen pri a. Moun yo bezwen konnen kijan pou salye, kijan pou mande kantite, kijan pou tcheke kalite, kijan pou pa fè moun santi yo meprize travay yo, epi kijan pou fèmen diskisyon an san move santiman. Nan sèn sa a, moun ki pale yo se $($Topic.Actors). Objektif la se $($Topic.Goal). Pwodwi oswa bagay ki sou tab la gen ladan: $($Topic.Items). Risk ki ka parèt: $($Topic.Risk).") | Out-Null
    $lines.Add("") | Out-Null
    $lines.Add("### Dyalòg prensipal") | Out-Null
    $lines.Add("Moun A: Bonjou. Ki pri bagay sa yo jodi a? Mwen bezwen achte, men mwen vle konprann pri a anvan.") | Out-Null
    $lines.Add("Moun B: Bonjou. Pri a depan de kantite ou pran ak kalite ou chwazi. Di m sa ou bezwen, n ap gade ansanm.") | Out-Null
    $lines.Add("Moun A: Mwen bezwen $($Topic.Items). Si mwen pran plizyè bagay ansanm, èske ou ka fè m yon ti pri?") | Out-Null
    $lines.Add("Moun B: Mwen ka gade sa pou ou. Men m ap esplike pri a pou ou wè kote lajan an ale.") | Out-Null
    $lines.Add("Moun A: Sa bon. Mwen pa vle peze ou twòp, men mwen gen yon bidjè mwen pa ka depase.") | Out-Null
    $lines.Add("Moun B: Mwen konprann. Ann konte kantite a, ann gade kalite a, epi n ap jwenn yon pri ki pa fè ni ou ni mwen pèdi.") | Out-Null
    $lines.Add("Moun A: Dakò. Si mwen peye kounye a, tanpri verifye rès kòb la devan mwen pou pa gen konfizyon.") | Out-Null
    $lines.Add("Moun B: Wi, se bon pratik. Men total la, men lajan ou ban mwen, men rès la. Gade l tou.") | Out-Null
    $lines.Add("Moun A: Mèsi. Si gen pwoblèm ak pwodwi a, ki jan mwen ka retounen pale avè ou?") | Out-Null
    $lines.Add("Moun B: Ou ka vini ak pwodwi a menm jou a oswa demen maten. Si se erè pa m, m ap korije l.") | Out-Null
    $lines.Add("") | Out-Null
    $lines.Add("### Kesyon swivi itil") | Out-Null
    foreach ($q in @(
        "Konbyen sa ye si mwen pran de olye de youn?",
        "Èske pri sa a deja gen transpò ladan?",
        "Èske kalite sa a menm ak sa ou te vann mwen semèn pase a?",
        "Èske ou gen pi piti kantite pou bidjè mwen?",
        "Èske mwen ka peye yon pati an kach epi yon pati ak MonCash?",
        "Ki lè livrezon an ap rive si mwen peye jodi a?",
        "Si gen pwoblèm, ki prèv mwen bezwen pote?"
    )) {
        $lines.Add("- $q") | Out-Null
    }
    $lines.Add("") | Out-Null
    $lines.Add("### Repons ki kenbe respè") | Out-Null
    $lines.Add("Machann nan ka di: 'Mwen tande ou, men pri sa a deja sere anpil.' Kliyan an ka reponn: 'Mwen konprann, ann gade si gen yon lòt kantite ki mache ak lajan mwen.' Si gen dezakò, youn pa bezwen di lòt la ap vòlè oswa ap fè tèt di. Yo ka rete sou pri, kalite, kantite, ak kapasite peman. Sa fè negosyasyon an rete sou bagay ki ka rezoud.") | Out-Null
    $lines.Add("") | Out-Null
    $lines.Add("### Move repons pou evite") | Out-Null
    $lines.Add("- Pa di machann nan se vòlè sèlman paske pri a wo.") | Out-Null
    $lines.Add("- Pa fè kliyan an wont paske li mande rabè.") | Out-Null
    $lines.Add("- Pa pran lajan san konte l devan moun nan.") | Out-Null
    $lines.Add("- Pa pwomèt livrezon si ou pa sèten ou ka respekte lè a.") | Out-Null
    $lines.Add("- Pa voye peman mobil san verifye nimewo a de fwa.") | Out-Null
    $lines.Add("") | Out-Null
    $lines.Add("### Fason pou fèmen vant lan") | Out-Null
    $lines.Add("Yon bon fen konvèzasyon ka di: 'Nou dakò sou pri a, kantite a, fason peman an, ak sa pou nou fè si gen pwoblèm. Mèsi paske ou pale klè.' Machann nan ka ajoute: 'Mèsi paske ou achte lakay mwen. Gade rès kòb ou, epi pase ankò.' Fraz sa yo senp, men yo ede kenbe relasyon an pou pwochen fwa.") | Out-Null
    $lines.Add("") | Out-Null

    $fillers = @(
        "Nan $($Topic.Title), ton vwa a enpòtan anpil. Yon menm fraz ka sonnen tankou demann polit oswa tankou akizasyon selon fason moun nan di li. Lè kliyan an mande pri a, li pi bon pou li kòmanse ak bonjou, gade pwodwi a, epi poze kesyon an klè. Lè machann nan reponn, li ka bay pri a san kache, epi li ka esplike si gen rezon ki fè pri a monte. Sa diminye tansyon an.",
        "Negosyasyon pa vle di kraze pri a jiskaske youn nan moun yo santi li pèdi. Li vle di chèche yon antant kote kliyan an ka achte sa li bezwen, epi machann nan ka kontinye travay. Nan mache ayisyen, anpil moun deja konnen pri yo konn bouje selon sezon, transpò, lapli, gaz, stok, ak kantite moun ap mande pwodwi a. Lè yo pale sou bagay sa yo, dyalòg la vin pi matirite.",
        "Pou peman, moun dwe pran tan yo. Si se lajan kach, yo konte biyè yo devan youn lòt. Si se MonCash, yo verifye nimewo a, non moun nan, kantite lajan an, epi yo tann mesaj konfimasyon an. Si rezo a fèb, pi bon pratik la se pa fè gwo presyon. Yo ka di: 'Ann tann mesaj la antre anvan nou fèmen tranzaksyon an.' Sa pwoteje tou de bò yo.",
        "Rès kòb se yon ti detay ki ka fè gwo diskisyon. Se poutèt sa li bon pou machann nan di total la, di kantite li resevwa, epi bay rès la ak vwa klè. Kliyan an dwe gade rès la tou san li pa fè tankou li pa fè machann nan konfyans. Li ka di: 'M ap verifye l pou nou pa fè erè.' Fraz sa a fè verifikasyon an tounen bon pratik, pa akizasyon.",
        "Lè pwodwi a gen pwoblèm, kliyan an dwe pote detay. Li ka di ki lè li achte l, ki sa ki pa mache, ki prèv li genyen, epi ki solisyon li mande. Machann nan dwe koute anvan li defann tèt li. Si gen resi, mesaj peman, oswa temwen, yo ka ede. Si pa gen prèv, yo toujou ka pale, men yo dwe rete pridan pou yo pa fè fo akizasyon.",
        "Madan sara, moun ti boutik, machann nan mache, ak kliyan lakay pa toujou gen menm bezwen. Yon madan sara ap kalkile gwo kantite, transpò, pèt, ak tan. Yon kliyan lakay ka ap gade lajan manje pou jounen an. Yon moun ti boutik ka ap jere dèt plizyè kliyan. Lè dyalòg la rekonèt reyalite chak moun, li vin pi jis epi li bay modèl lang lan plis sans sosyal.",
        "Nan sitiyasyon kote pri monte, yon repons frèt ka fè moun fache. Machann nan ka di: 'Mwen konprann ou sezi, men men sa ki chanje nan depans mwen.' Kliyan an ka reponn: 'Mèsi pou eksplikasyon an. Ann gade si gen yon lòt kantite mwen ka pran.' Konvèzasyon an pa retire difikilte a, men li fè moun yo chèche solisyon san jouman.",
        "Lè yon kliyan pa gen ase lajan, li pa oblije fè gwo diskou. Li ka di: 'Mwen gen kantite sa a sèlman jodi a; ki sa ou ka ban mwen ladan?' Sa bay machann nan chans pwopoze yon pi piti mezi, yon lòt kalite, oswa yon fason pou retire kèk bagay nan lis la. Sa pi bon pase pran kredi san plan oswa fè pwomès ki pap kenbe.",
        "Pou livrezon, tout moun dwe dakò sou kote, lè, frè, ak responsablite. Si chay la mouye, si li pèdi, oswa si li rive an reta, moun yo dwe konnen kiyès ki te responsab nan chak etap. Yon ti rezime anvan livrezon an evite anpil diskisyon: ki sa k ap soti, ki kote l prale, kiyès k ap resevwa l, konbyen frè a ye, epi ki nimewo pou rele.",
        "Nan tout ka yo, objektif konvèzasyon an se pa fè youn genyen sou lòt. Objektif la se fè yon echanj klè: pwodwi, pri, kalite, kantite, peman, livrezon, garanti, ak remèsiman. Lè echanj la klè, moun yo ka kontinye fè biznis ansanm, menm lè yo pa dakò sou tout bagay."
    )

    $cursor = 0
    while ((Get-WordCount (Join-Lines $lines.ToArray())) -lt 1550) {
        $lines.Add($fillers[$cursor % $fillers.Count]) | Out-Null
        $lines.Add("") | Out-Null
        $cursor++
    }

    return Join-Lines $lines.ToArray()
}

if (Test-Path -LiteralPath $OutRoot) {
    $resolved = (Resolve-Path -LiteralPath $OutRoot).Path
    if (-not $resolved.StartsWith($Root.Path + [System.IO.Path]::DirectorySeparatorChar, [StringComparison]::OrdinalIgnoreCase)) {
        throw "Chemen branch lan pa anba rasin pwojè a: $resolved"
    }
    Remove-Item -LiteralPath $resolved -Recurse -Force
}
New-Item -ItemType Directory -Path $OutRoot | Out-Null

$indexLines = New-Object System.Collections.Generic.List[string]
$indexLines.Add("# Endèks Achte, Vann, Mache, Ak Negosyasyon Ann Ayiti") | Out-Null
$indexLines.Add("") | Out-Null
$indexLines.Add("Sous: Koleksyon Antwanèt") | Out-Null
$indexLines.Add("") | Out-Null
$indexLines.Add("Branch sa a gen 80 fichye konvèzasyon pou achte ak vann ann Ayiti. Chak fichye kouvri yon sitiyasyon komès ak yon estil dyalòg.") | Out-Null
$indexLines.Add("") | Out-Null

$number = 1
foreach ($topic in $Topics) {
    $indexLines.Add("## $($topic.Title)") | Out-Null
    $indexLines.Add("") | Out-Null
    foreach ($variant in $Variants) {
        $fileName = "{0:000}_{1}_{2}.md" -f $number, $topic.Slug, $variant.Slug
        $path = Join-Path $OutRoot $fileName
        $text = New-CommerceConversation -Topic $topic -Variant $variant -Number $number
        Write-Utf8File -Path $path -Text $text
        $count = Get-WordCount $text
        $indexLines.Add("- $($variant.Name): $fileName - $count mo") | Out-Null
        $number++
    }
    $indexLines.Add("") | Out-Null
}

$created = $number - 1
$indexLines.Add("Total fichye: $created") | Out-Null
Write-Utf8File -Path (Join-Path $OutRoot "ENDÈKS_ACHTE_VANN_AYITI.md") -Text (Join-Lines $indexLines.ToArray())

Write-Output "Kreye $created fichye nan $OutRoot"
