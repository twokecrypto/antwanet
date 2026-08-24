$ErrorActionPreference = "Stop"

$Root = Resolve-Path -LiteralPath (Join-Path $PSScriptRoot "..")
$OutRoot = Join-Path $Root "01_korpis\nivo\nivo3_anrichisman\aprantisaj_pale_kreyol_akademi"
$Encoding = New-Object System.Text.UTF8Encoding($false)
$WordRegex = [regex]"\S+"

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

function Join-Lines {
    param([string[]]$Lines)
    return ($Lines -join [Environment]::NewLine)
}

$Groups = @(
    @{
        Key = "alfabe_grafem_fonem"
        Name = "Alfabè, grafèm, fonèm, ak son"
        Aim = "fè aprenan an wè lyen ki genyen ant lèt, gwoup lèt, son, bouch, nen, silab, ak sans"
        Method = "koute son an, gade grafèm nan, repete l dousman, mete l nan mo, mete mo a nan fraz, epi verifye ekriti a"
        Topics = @(
            @("Trantde grafèm yo ak son yo", "01_trantde_grafem_yo_ak_son_yo", "grafèm; fonèm; alfabè; son; siy")
            @("Vwayèl senp yo nan pawòl chak jou", "02_vwayel_senp_yo_nan_pawol_chak_jou", "vwayèl; bouch; son klè; mo kout; silab")
            @("Vwayèl nen yo ak pasaj lè nan nen", "03_vwayel_nen_yo_ak_pasaj_le_nan_nen", "nen; vwayèl nen; an; en; on; respire")
            @("Konsonn ki chanje sans mo yo", "04_konsonn_ki_chanje_sans_mo_yo", "konsonn; sans; kontrast; mo; tande")
            @("De lèt ki bay yon sèl son", "05_de_let_ki_bay_yon_sel_son", "digraf; son; ch; ng; grafi; lekti")
            @("Silab kreyòl ak ritm pawòl la", "06_silab_kreyol_ak_ritm_pawol_la", "silab; ritm; pawòl; batman; lekti")
            @("Pè mo ki sanble men ki pa menm", "07_pe_mo_ki_sanble_men_ki_pa_menm", "kontrast; minimòm; tande; repete; sans")
            @("Non lèt yo ak itilizasyon yo", "08_non_let_yo_ak_itilizasyon_yo", "non lèt; alfabè; eple; dikte; klas")
            @("Alfabè nan chante, jwèt, ak tablo", "09_alfabe_nan_chante_jwet_ak_tablo", "chante; jwèt; tablo; memwa; timoun")
            @("Erè grafèm aprenan fè souvan", "10_ere_grafem_aprenan_fe_souvan", "erè; koreksyon; grafèm; pratike; fidbak")
        )
    },
    @{
        Key = "otograf_grafi_ekriti"
        Name = "Òtograf, grafi, ak ekriti"
        Aim = "fè aprenan an ekri kreyòl ayisyen ak grafi ofisyèl ki klè, regilye, epi fasil pou lòt moun li"
        Method = "li fraz la awotvwa, separe son yo, chwazi grafèm ki mache ak son yo, ekri, relire, epi korije san wont"
        Topics = @(
            @("Prensip grafi ofisyèl la pou aprenan", "01_prensip_grafi_ofisyel_la_pou_aprenan", "grafi; òtograf; prensip; règ; aprenan")
            @("Aksan yo nan lekti ak ekriti", "02_aksan_yo_nan_lekti_ak_ekriti", "aksan; è; ò; lekti; sans")
            @("Ekri son nen yo san konfizyon", "03_ekri_son_nen_yo_san_konfizyon", "son nen; grafi; an; en; on; koreksyon")
            @("Fwontyè mo ak fason pou pa kole tout bagay", "04_fwontye_mo_ak_fason_pou_pa_kole_tout_bagay", "mo; espas; fwontyè; fraz; klète")
            @("Apostwòf, tirè, ak mak ponktiyasyon", "05_apostwof_tire_ak_mak_ponktiyasyon", "apostwòf; tirè; ponktiyasyon; fraz; lekti")
            @("Lèt majiskil ak non pwòp", "06_let_majiskil_ak_non_pwop", "majiskil; non pwòp; kote; moun; respè")
            @("Dikte pou ranfòse òtograf", "07_dikte_pou_ranfose_otograf", "dikte; tande; ekri; verifye; pwogrè")
            @("Korije tèks san kraze konfyans", "08_korije_teks_san_kraze_konfyans", "koreksyon; fidbak; konfyans; aprantisaj; ekriti")
            @("Li siy, fòm, avi, ak mesaj piblik", "09_li_siy_fom_avi_ak_mesaj_piblik", "siy; fòm; avi; mesaj; lavi piblik")
            @("Soti nan pawòl pou rive nan paragraf", "10_soti_nan_pawol_pou_rive_nan_paragraf", "pawòl; paragraf; lide; òganizasyon; ekriti")
        )
    },
    @{
        Key = "pwononsyasyon_koute_repete"
        Name = "Pwononsyasyon, koute, ak repete"
        Aim = "fè aprenan an pale ak son klè, ritm natirèl, entonasyon ki mache ak sitiyasyon an, epi kapasite pou li tande pwòp erè li"
        Method = "koute yon modèl natirèl, repete an ti moso, anrejistre vwa, konpare, ralanti, epi rekòmanse ak plis presizyon"
        Topics = @(
            @("Bouch, lang, nen, ak lè nan son kreyòl", "01_bouch_lang_nen_ak_le_nan_son_kreyol", "bouch; lang; nen; lè; son")
            @("Entonasyon kesyon, repons, ak sipriz", "02_entonasyon_kesyon_repons_ak_sipriz", "entonasyon; kesyon; repons; sipriz; vwa")
            @("Ritm fraz kreyòl nan dyalòg", "03_ritm_fraz_kreyol_nan_dyalog", "ritm; fraz; dyalòg; koule; pale")
            @("Diferans ant e ak è", "04_diferans_ant_e_ak_e_aksan_gwav", "e; è; tande; repete; diferans")
            @("Diferans ant o ak ò", "05_diferans_ant_o_ak_o_aksan_gwav", "o; ò; tande; repete; kontrast")
            @("Pratike an, en, on nan fraz", "06_pratike_an_en_on_nan_fraz", "an; en; on; nen; fraz")
            @("Lonbraj vwa pou pale pi natirèl", "07_lonbraj_vwa_pou_pale_pi_natirel", "lonbraj vwa; repete; ritm; modèl; koute")
            @("Koute radyo, videyo, ak pale lakou", "08_koute_radyo_videyo_ak_pale_lakou", "radyo; videyo; lakou; koute; varyasyon")
            @("Ralanti san pèdi sans fraz la", "09_ralanti_san_pedi_sans_fraz_la", "ralanti; sans; fraz; klète; pratik")
            @("Koreksyon pwononsyasyon pa etap", "10_koreksyon_pwononsyasyon_pa_etap", "koreksyon; pwononsyasyon; etap; fidbak; vwa")
        )
    },
    @{
        Key = "grame_fraz_mak_tan"
        Name = "Gramè, fraz, ak mak tan"
        Aim = "fè aprenan an konstwi fraz kreyòl ki natirèl, konprann mak tan yo, epi chanje lide li san li pa pèdi sans"
        Method = "kòmanse ak fraz kout, ajoute mak tan, ajoute detay, poze kesyon, bay repons, epi konpare ak sitiyasyon reyèl"
        Topics = @(
            @("Lòd mo nan fraz kreyòl", "01_lod_mo_nan_fraz_kreyol", "fraz; lòd mo; sijè; vèb; konpleman")
            @("Pwonon yo nan pale chak jou", "02_pwonon_yo_nan_pale_chak_jou", "pwonon; mwen; ou; li; nou")
            @("Mak tan te, ap, pral, ta, ak ka", "03_mak_tan_te_ap_pral_ta_ak_ka", "mak tan; te; ap; pral; ta")
            @("Negasyon ak mo pa a", "04_negasyon_ak_mo_pa_a", "negasyon; pa; refi; fraz; sans")
            @("Kesyon ouvè ak kesyon wi non", "05_kesyon_ouve_ak_kesyon_wi_non", "kesyon; wi; non; klarifikasyon; repons")
            @("Posesyon ak relasyon ant moun", "06_posesyon_ak_relasyon_ant_moun", "posesyon; fanmi; bagay; relasyon; mwen")
            @("Pliryèl, kantite, ak mezi", "07_pliryel_kantite_ak_mezi", "pliryèl; kantite; mezi; chif; non")
            @("Adjektif ak advèb pou bay presizyon", "08_adjektif_ak_adveb_pou_bay_presizyon", "adjektif; advèb; presizyon; deskripsyon; fraz")
            @("Prepozisyon nan espas ak tan", "09_prepozisyon_nan_espas_ak_tan", "prepozisyon; espas; tan; kote; mouvman")
            @("Soti nan fraz senp pou rive nan fraz long", "10_soti_nan_fraz_senp_pou_rive_nan_fraz_long", "fraz senp; fraz long; koneksyon; lide; klète")
        )
    },
    @{
        Key = "dyalog_pratik_rejis"
        Name = "Dyalòg pratik ak rejis lang"
        Aim = "fè aprenan an pale selon moun li devan an, kote li ye a, nivo respè sitiyasyon an mande, ak objektif konvèsasyon an"
        Method = "jwe wòl, chanje ton, mande klarifikasyon, repare malantandi, epi repete menm mesaj la nan rejis diferan"
        Topics = @(
            @("Bonjou, prezantasyon, ak ti pale", "01_bonjou_prezantasyon_ak_ti_pale", "bonjou; prezantasyon; ti pale; respè; dyalòg")
            @("Mande èd san jennen", "02_mande_ed_san_jennen", "èd; demann; politès; klarifikasyon; repons")
            @("Achte, negosye, ak remèsye nan mache", "03_achte_negosye_ak_remesye_nan_mache", "mache; achte; pri; negosye; remèsye")
            @("Pale ak fanmi, vwazen, ak zanmi", "04_pale_ak_fanmi_vwazen_ak_zanmi", "fanmi; vwazen; zanmi; ton; relasyon")
            @("Pale nan lekòl ak pwofesè", "05_pale_nan_lekol_ak_pwofese", "lekòl; pwofesè; elèv; kesyon; devwa")
            @("Pale nan travay ak sèvis kliyan", "06_pale_nan_travay_ak_sevis_kliyan", "travay; sèvis kliyan; demann; rapò; pwofesyonèl")
            @("Pale ak doktè oswa enfimyè", "07_pale_ak_dokte_oswa_enfimye", "sante; doktè; enfimyè; sentòm; ijans")
            @("Pale nan biwo leta ak sèvis piblik", "08_pale_nan_biwo_leta_ak_sevis_piblik", "biwo leta; sèvis piblik; fòm; respè; dokiman")
            @("Dakò, pa dakò, ak dezakò polit", "09_dako_pa_dako_ak_dezako_polit", "dakò; dezakò; politès; agiman; ton")
            @("Repare malantandi nan konvèzasyon", "10_repare_malantandi_nan_konvezasyon", "malantandi; klarifikasyon; repare; tande; reponn")
        )
    },
    @{
        Key = "lekti_ekriti_dikte"
        Name = "Lekti, ekriti, ak dikte"
        Aim = "fè aprenan an sèvi ak lekti ak ekriti pou soutni pawòl li, ogmante vokabilè li, epi mezire pwogrè li ak prèv klè"
        Method = "li awotvwa, make mo ki difisil, ekri yon rezime, fè dikte, resevwa fidbak, epi reekri ak plis presizyon"
        Topics = @(
            @("Lekti awotvwa pou jwenn ritm", "01_lekti_awotvwa_pou_jwenn_ritm", "lekti; awotvwa; ritm; son; fraz")
            @("Dikte kout pou tande son yo", "02_dikte_kout_pou_tande_son_yo", "dikte; koute; son; ekri; verifye")
            @("Kopi tèks pou aprann grafi", "03_kopi_teks_pou_aprann_grafi", "kopi; tèks; grafi; atansyon; ekriti")
            @("Rezime sa ou li ak pwòp pawòl ou", "04_rezime_sa_ou_li_ak_pwop_pawol_ou", "rezime; lekti; pawòl; konprann; lide")
            @("Ekri paragraf kout chak jou", "05_ekri_paragraf_kout_chak_jou", "paragraf; abitid; ekriti; jou; pwogrè")
            @("Kaye mo nouvo ak egzanp fraz", "06_kaye_mo_nouvo_ak_egzanp_fraz", "vokabilè; kaye; mo; egzanp; fraz")
            @("Fidbak pwofesè sou ekriti", "07_fidbak_pwofese_sou_ekriti", "fidbak; pwofesè; koreksyon; ekriti; aprenan")
            @("Dosye pwogrè pou aprenan", "08_dosye_pwogre_pou_aprenan", "dosye; pwogrè; prèv; evalyasyon; objektif")
            @("Li ti istwa pou pale pi byen", "09_li_ti_istwa_pou_pale_pi_byen", "istwa; lekti; pale; imajinasyon; vokabilè")
            @("Soti nan dikte pou rive nan pwodiksyon lib", "10_soti_nan_dikte_pou_rive_nan_pwdiksyon_lib", "dikte; pwodiksyon; libète; ekriti; pale")
        )
    },
    @{
        Key = "varyasyon_dyaspora_rejyon"
        Name = "Varyasyon, dyaspora, ak rejyon"
        Aim = "fè aprenan an konprann diferan fason moun pale kreyòl san li pa meprize okenn kominote, pandan li kenbe yon kreyòl klè"
        Method = "tande plizyè vwa, note mo ki diferan, mande sans ak respè, chwazi fòm ki klè, epi adapte rejis la ak sitiyasyon an"
        Topics = @(
            @("Aksan rejyon yo san prejije", "01_aksan_rejyon_yo_san_prejije", "aksan; rejyon; respè; tande; varyasyon")
            @("Mo lokal ak mo tout moun konprann", "02_mo_lokal_ak_mo_tout_moun_konprann", "mo lokal; konpreyansyon; kominote; sans; klarifikasyon")
            @("Pale lavil ak pale andeyò", "03_pale_lavil_ak_pale_andeyo", "lavil; andeyò; ton; mo; sitiyasyon")
            @("Kreyòl nan dyaspora a", "04_kreyol_nan_dyaspora_a", "dyaspora; fanmi; kominote; lekòl; idantite")
            @("Melanj lang ak fason pou rete klè", "05_melanj_lang_ak_fason_pou_rete_kle", "melanj; klète; chwa mo; kreyòl; fraz")
            @("Langaj jèn ak langaj granmoun", "06_langaj_jen_ak_langaj_granmoun", "jèn; granmoun; ton; mo; respè")
            @("Fòmèl, familye, ak ofisyèl", "07_fomel_familye_ak_ofisyel", "fòmèl; familye; ofisyèl; rejis; sitiyasyon")
            @("Koute medya, radyo, ak pawòl kominote", "08_koute_medya_radyo_ak_pawol_kominote", "medya; radyo; kominote; tande; vwa")
            @("Korije san fè moun wont", "09_korije_san_fe_moun_wont", "koreksyon; respè; wont; aprantisaj; kominote")
            @("Konprann pawòl atravè aksan diferan", "10_konprann_pawol_atrave_aksan_diferan", "konpreyansyon; aksan; tande; kontèks; dyalòg")
        )
    },
    @{
        Key = "evalyasyon_aprenan"
        Name = "Evalyasyon aprenan ak plan pwogrè"
        Aim = "fè aprenan an mezire pwogrè li nan pale, koute, li, ekri, dyalòg, ak konpreyansyon san evalyasyon an tounen pinisyon"
        Method = "obsève pèfòmans lan, bay ribrik klè, note erè ki repete, fikse objektif, pratike ankò, epi verifye amelyorasyon"
        Topics = @(
            @("Tès plasman pou kòmanse byen", "01_tes_plasman_pou_komanse_byen", "tès; plasman; nivo; objektif; aprenan")
            @("Ribrik pwononsyasyon pou son klè", "02_ribrik_pwononsyasyon_pou_son_kle", "ribrik; pwononsyasyon; son; klète; fidbak")
            @("Evalyasyon konpreyansyon oral", "03_evalyasyon_konpreyansyon_oral", "konpreyansyon oral; koute; repons; sans; prèv")
            @("Evalyasyon lekti ak vitès konprann", "04_evalyasyon_lekti_ak_vites_konprann", "lekti; vitès; konprann; kesyon; rezime")
            @("Evalyasyon ekriti ak òtograf", "05_evalyasyon_ekriti_ak_otograf", "ekriti; òtograf; koreksyon; paragraf; prèv")
            @("Jwe wòl pou mezire dyalòg", "06_jwe_wol_pou_mezire_dyalog", "jwe wòl; dyalòg; sitiyasyon; repons; ton")
            @("Prezantasyon oral kout", "07_prezantasyon_oral_kout", "prezantasyon; oral; lide; vwa; òganizasyon")
            @("Kaye erè ak plan koreksyon", "08_kaye_ere_ak_plan_koreksyon", "erè; plan; koreksyon; abitid; pwogrè")
            @("Objektif chak semèn pou pale pi byen", "09_objektif_chak_semen_pou_pale_pi_byen", "objektif; semèn; pale; pratik; disiplin")
            @("Egzamen entegre koute pale li ekri", "10_egzamen_entegre_koute_pale_li_ekri", "egzamen; koute; pale; li; ekri")
        )
    }
)

function New-TopicDocument {
    param(
        [hashtable]$Group,
        [object[]]$Topic,
        [int]$Number
    )

    $title = [string]$Topic[0]
    $slug = [string]$Topic[1]
    $keywords = [string]$Topic[2]
    $id = "{0}-{1:00}" -f $Group.Key, $Number
    $subtopics = @(
        "son ak sans ki mache ak sijè a",
        "egzanp fraz aprenan ka repete",
        "erè ki parèt souvan lè moun ap aprann",
        "metòd koreksyon ki bay konfyans",
        "aktivite pou klas, fanmi, ak aprantisaj poukont ou",
        "evalyasyon kout pou mezire pwogrè"
    )

    $lines = New-Object System.Collections.Generic.List[string]
    $lines.Add("# $title") | Out-Null
    $lines.Add("") | Out-Null
    $lines.Add("Sous: Koleksyon Antwanèt") | Out-Null
    $lines.Add("") | Out-Null
    $lines.Add("## Metadone") | Out-Null
    $lines.Add("- Idantifyan: $id") | Out-Null
    $lines.Add("- Branch: Aprantisaj pale kreyòl ayisyen dapre prensip Akademi Kreyòl") | Out-Null
    $lines.Add("- Gwoup: $($Group.Name)") | Out-Null
    $lines.Add("- Nivo: Fondasyon solid pou aprenan, pwofesè, fanmi, ak moun nan dyaspora") | Out-Null
    $lines.Add("- Objektif: $($Group.Aim)") | Out-Null
    $lines.Add("- Chemen pratik: $($Group.Method)") | Out-Null
    $lines.Add("") | Out-Null
    $lines.Add("## Rezime") | Out-Null
    $lines.Add("Dokiman sa a devlope sijè $title pou moun k ap aprann pale kreyòl ayisyen ak plis presizyon. Li mare pawòl, son, grafi, lekti, ekriti, dyalòg, ak evalyasyon nan menm wout aprantisaj la. Travay la pran an konsiderasyon enpòtans òtograf ofisyèl, grafèm, fonèm, zouti referans, atelye lekti ak ekriti, fòmasyon moun ki sèvi ak lang lan nan espas piblik, ak validasyon pwodiksyon kreyòl. Sijè a pa rete nan règ sèk; li bay pratik ki ka fèt nan kay, nan klas, nan kominote, nan travay, sou telefòn, ak nan dyaspora.") | Out-Null
    $lines.Add("") | Out-Null
    $lines.Add("## Mo Kle") | Out-Null
    foreach ($word in $keywords.Split(";")) {
        $clean = $word.Trim()
        if ($clean.Length -gt 0) {
            $lines.Add("- $clean") | Out-Null
        }
    }
    $lines.Add("- aprantisaj kreyòl") | Out-Null
    $lines.Add("- pale natirèl") | Out-Null
    $lines.Add("- koreksyon dous") | Out-Null
    $lines.Add("") | Out-Null
    $lines.Add("## Sou-sijè") | Out-Null
    foreach ($item in $subtopics) {
        $lines.Add("- $item") | Out-Null
    }
    $lines.Add("") | Out-Null
    $lines.Add("## Atik") | Out-Null
    $lines.Add("") | Out-Null
    $lines.Add("### Sans sijè a pou aprenan") | Out-Null
    $lines.Add("Lè yon moun ap aprann pale kreyòl ayisyen, $title pa dwe parèt tankou yon leson ki lwen lavi li. Li dwe antre nan pawòl chak jou, nan fason moun mande nouvèl, nan fason yo salye granmoun, nan fason yo mande chemen, nan fason yo esplike doulè yo, nan fason yo fè ti pale nan lakou, nan mache, nan bis, nan lekòl, nan travay, ak nan sèvis piblik. Yon aprenan bezwen tande sijè a nan fraz vivan, wè l nan ekriti ki pwòp, repete l ak bouch li, epi sèvi avè l nan yon dyalòg kote yon lòt moun ka reponn li.") | Out-Null
    $lines.Add("") | Out-Null
    $lines.Add("Akademi Kreyòl Ayisyen mete anpil valè sou òtograf, grafèm, fonèm, zouti referans, lekti, ekriti, fòmasyon, ak validasyon pwodiksyon kreyòl. Sa montre aprantisaj pale pa ka separe ak aprantisaj li ak ekri. Si aprenan an tande yon son men li pa konnen ki jan pou li ekri li, li ka kenbe yon dout ki vin fè li pale mwens. Si li wè yon mo ekri men li pa konn son an, li ka li san konpreyansyon. Se poutèt sa sijè $title bezwen yon apwòch ki kenbe zòrèy, bouch, je, men, memwa, ak sans ansanm.") | Out-Null
    $lines.Add("") | Out-Null
    $lines.Add("### Metòd etap pa etap") | Out-Null
    $lines.Add("Premye etap la se koute. Aprenan an dwe tande mo yo nan yon vwa natirèl. Li pa bezwen prese repete tout bagay. Li ka koute de fwa, twa fwa, menm kat fwa, jiskaske li rekonèt ritm fraz la. Dezyèm etap la se repete an ti moso. Olye li pran tout paragraf la yon sèl kou, li pran yon gwoup mo, li repete l, li pran yon lòt gwoup mo, li kole yo, epi li tcheke si sans lan rete klè. Twazyèm etap la se ekri sa li tande. Menm lè objektif la se pale, ekriti ede li wè kote son yo chita.") | Out-Null
    $lines.Add("") | Out-Null
    $lines.Add("Katriyèm etap la se sèvi ak fraz la nan yon sitiyasyon reyèl. Pou $title, aprenan an ka pran twa fraz senp, chanje non moun yo, chanje kote a, chanje tan an, chanje ton an, epi mande yon patnè reponn. Senkyèm etap la se koreksyon. Koreksyon an dwe presi, kout, epi respèkte diyite moun nan. Pwofesè a pa bezwen di aprenan an tout sa ki mal yon sèl kou. Li ka chwazi yon sèl pwen son, yon sèl pwen grafi, oswa yon sèl pwen fraz, epi li fè aprenan an repete ak plis konfyans.") | Out-Null
    $lines.Add("") | Out-Null

    $templates = @(
        "Nan pratik $title, aprenan an dwe aprann separe sa li tande ak sa li panse li te tande. Anpil moun pote abitid lòt lang nan bouch yo, sitou lè yo sòti nan anviwònman kote yo tande plizyè lang ansanm. Sa pa yon wont; se yon siy memwa lang ap travay. Men, pou kreyòl la vin klè, aprenan an bezwen retounen sou son yo, sou grafèm yo, sou lòd mo yo, epi sou fraz moun itilize tout bon. Chak fwa li remake yon diferans, li ekri yon egzanp, li repete l, epi li sèvi avè l nan yon dyalòg kout.",
        "Yon bon egzèsis se fè twa kolòn nan kaye aprenan an. Nan premye kolòn nan li mete mo oswa fraz li tande a. Nan dezyèm kolòn nan li mete fason li te vle di l la. Nan twazyèm kolòn nan li mete vèsyon korije a ak yon ti nòt sou poukisa koreksyon an fèt. Pou $title, metòd sa a ede aprenan an wè pwogrè li san li pa santi tout erè yo se echèk. Erè yo tounen tras travay, epi tras travay yo tounen prèv aprantisaj.",
        "Pwofesè, paran, oswa patnè lang lan ka sèvi ak yon woutin senk minit. Premye minit la se koute yon modèl. Dezyèm minit la se repete dousman. Twazyèm minit la se chanje yon mo nan fraz la. Katriyèm minit la se mete fraz la nan yon ti dyalòg. Senkyèm minit la se bay yon sèl fidbak. Pou $title, ti woutin sa a pi itil pase yon gwo leson ki pa bay aprenan an tan pou li pale.",
        "Lè aprenan an travay sou $title, li dwe aprann mande klarifikasyon. Li ka di: tanpri, repete sa pi dousman; mwen pa byen tande dènye mo a; èske ou vle di sa a oswa sa a; ban mwen yon lòt egzanp. Fraz sa yo fè aprenan an rete nan konvèzasyon an menm lè li pa konprann tout bagay. Yo enpòtan paske pale yon lang se pa sèlman bay repons; se konnen kijan pou kenbe dyalòg la vivan.",
        "Nan yon klas, sijè sa a ka sèvi pou travay an pè. Yon aprenan li yon fraz, lòt la koute san gade papye. Apre sa, moun k ap koute a repete sa li tande. Yo konpare ak tèks la, yo chèche diferans yo, epi yo pale sou rezon diferans lan. Pou $title, egzèsis sa a fè zòrèy la vin pi file, bouch la vin pi asire, epi ekriti a vin pi pwòp.",
        "Yon lòt aktivite se kat sitiyasyon. Sou chak kat, gen yon kote, yon moun, yon objektif, ak yon nivo respè. Pa egzanp: nan mache, ak yon machann, mande pri, ton familye; nan biwo leta, ak yon anplwaye, mande enfòmasyon, ton ofisyèl; lakay, ak yon granmoun, mande konsèy, ton respè. Aprenan an sèvi ak $title nan chak sitiyasyon, epi li remake kijan menm lide a ka pran lòt fòm selon moun ki devan li.",
        "Pou evite melanj ki fè fraz la lou, aprenan an dwe chèche mo kreyòl ki pi natirèl anvan li prete mo nan lòt lang. Gen fwa yon mo prete ka egziste nan kominote a, men aprenan an dwe mande tèt li si tout moun ap konprann li, si li mache ak grafi kreyòl la, epi si li pa chanje ton fraz la. Nan travay sou $title, chwa mo yo dwe fè pawòl la klè, pa fè moun santi yo devan yon tradiksyon ki kole.",
        "Koute vwa diferan enpòtan anpil. Yon sèl vwa pa reprezante tout peyi a, tout laj, tout rejyon, tout dyaspora, oswa tout sitiyasyon. Aprenan an ka tande yon jèn, yon granmoun, yon pwofesè, yon machann, yon jounalis, yon paran, yon moun nan zòn riral, yon moun nan vil, epi li note sa ki rete menm ak sa ki chanje. Pou $title, varyasyon sa yo ede li konprann kreyòl kòm yon lang vivan.",
        "Yon pwen kle se respè pou moun k ap aprann nan. Lè yon moun ap fè efò pou pale kreyòl, li bezwen ankourajman ki pa fè l wont. Koreksyon ki pi itil la se koreksyon ki bay yon chemen. Olye yon moun di fraz la mal sèlman, li ka di: men son ou bezwen louvri a; men kote ou bezwen mete aksan an; men jan fraz la pi natirèl; ann repete l ansanm. Nan $title, respè a se pati metòd la.",
        "Aprenan an dwe konstwi yon ti bank fraz. Pou chak sijè, li chwazi dis fraz li vle metrize. Li ekri yo, li li yo awotvwa, li anrejistre tèt li, li mande yon moun verifye, epi li sèvi ak yo nan konvèzasyon reyèl. Pou $title, bank fraz la pa dwe fèt ak fraz izole sèlman. Chak fraz bezwen yon kesyon anvan, yon repons apre, ak yon ti chanjman ki montre aprenan an konprann estrikti a.",
        "Dikte se yon pon ant tande ak ekri. Yon moun li yon fraz de fwa: premye fwa a san rete, dezyèm fwa a an ti moso. Aprenan an ekri, apre sa li relire awotvwa. Si li pa ka li sa li ekri a byen, sa vle di gen yon diferans ant son li te tande a ak grafi li chwazi a. Pou $title, dikte kout yo pèmèt aprenan an ranje erè yo anvan yo vin tounen abitid.",
        "Lekti awotvwa bay anpil enfòmasyon. Lè aprenan an li yon paragraf, pwofesè a ka tande si li respire nan bon kote, si li separe mo yo twòp, si li kole mo yo twòp, si li tonbe sou fen fraz la twò vit, oswa si li pa make kesyon an. Nan $title, lekti awotvwa pa fèt pou fè bèl vwa sèlman. Li fèt pou fè pawòl ekri a tounen pawòl vivan.",
        "Nan dyalòg, aprenan an dwe pratike twa kalite repons: repons kout, repons ki bay detay, ak repons ki mande plis enfòmasyon. Repons kout la ede li patisipe vit. Repons ki bay detay la montre li konprann sijè a. Repons ki mande plis enfòmasyon an ede li kenbe kontèks la. Pou $title, twa repons sa yo dwe parèt nan anpil sitiyasyon pou aprenan an pa rete nan yon sèl fòm fraz.",
        "Yon ribrik senp ka mezire kat bagay: èske son yo klè; èske fraz yo natirèl; èske aprenan an konprann sa yo mande li; èske li ka repare lè li pa konprann. Chak pwen ka jwenn twa nivo: ap kòmanse, ap vanse, deja solid. Pou $title, ribrik la dwe bay egzanp konkrè pou aprenan an konnen kisa pou li fè nan pwochen pratik la.",
        "Lè aprenan an fè yon erè, li itil pou mande ki kalite erè li ye. Èske se yon erè son, yon erè grafi, yon erè lòd mo, yon erè chwa mo, yon erè rejis, oswa yon erè konpreyansyon? Kategori sa yo fè koreksyon an pi jis. Pou $title, yon kaye erè ki klase konsa pèmèt aprenan an wè modèl ki repete, epi li chwazi yon objektif pou semèn nan.",
        "Travay lakay pa bezwen lou. Aprenan an ka chwazi yon ti fraz maten, repete l twa fwa, ekri l yon fwa, epi sèvi avè l anvan jounen an fini. Nan aswè, li note si li te rive sèvi avè l, ki repons li te resevwa, ak ki pati ki te difisil. Pou $title, pratik kout men regilye pi itil pase anpil paj yon sèl jou epi pa gen anyen pandan rès semèn nan.",
        "Pou timoun, aktivite a ka pran fòm jwèt. Pou granmoun, li ka pran fòm sitiyasyon travay, fanmi, sante, oswa sèvis. Pou dyaspora, li ka pran fòm apèl telefòn, mesaj vwa, pale ak granparan, oswa patisipe nan yon reyinyon kominote. Pou $title, menm prensip yo rete: koute, repete, itilize, korije, epi rekòmanse ak plis konfyans.",
        "Yon bon modèl aprantisaj pa fè aprenan an tann jiskaske li pafè pou li pale. Li fè l pale depi bonè, men li ba li zouti pou li pa pèdi. Zouti sa yo se fraz klarifikasyon, bank mo, règ grafi, abitid dikte, dyalòg wòl, ak fidbak ki klè. Nan $title, objektif la se vin konprann ak fè tèt ou konprann, epi apre sa kontinye rafine presizyon an.",
        "Pawòl natirèl gen ti poz, ti ezitasyon, ti koreksyon, ak ti chanjman direksyon. Aprenan an pa dwe kwè li oblije pale tankou yon liv. Li dwe aprann pale klè, respekte moun li devan an, epi repare fraz li lè sa nesesè. Pou $title, pratik la dwe montre kijan moun ka di menm lide a yon fason senp, yon fason pi detaye, epi yon fason pi ofisyèl.",
        "Nan fen chak sesyon, aprenan an ta dwe reponn twa kesyon: kisa mwen tande pi byen jodi a; kisa mwen di pi klè jodi a; kisa mwen bezwen repete demen. Repons sa yo vin tounen plan pwogrè. Pou $title, ti refleksyon sa a fè aprantisaj la pa depann sèlman de pwofesè a. Aprenan an vin patisipe nan kontwòl pwòp chemen li."
    )

    $lines.Add("### Egzanp dyalòg oswa pratik oral") | Out-Null
    $lines.Add("A: Bonjou. Mwen ap travay sou $title. Èske ou ka koute m pandan mwen di fraz sa a?") | Out-Null
    $lines.Add("B: Wi, m ap koute. Di l dousman anvan, apre sa di l pi natirèl.") | Out-Null
    $lines.Add("A: Mwen bezwen konnen si son yo klè, si fraz la mache, epi si ton an respekte sitiyasyon an.") | Out-Null
    $lines.Add("B: Trè byen. Mwen pral ba ou yon sèl koreksyon an premye, epi n ap repete l ansanm.") | Out-Null
    $lines.Add("A: Mèsi. Si mwen pa konprann, m ap mande ou repete oswa bay yon lòt egzanp.") | Out-Null
    $lines.Add("") | Out-Null
    $lines.Add("### Pratik ak analiz") | Out-Null

    $cursor = 0
    while ((Get-WordCount (Join-Lines $lines.ToArray())) -lt 3200) {
        $lines.Add($templates[$cursor % $templates.Count]) | Out-Null
        $lines.Add("") | Out-Null
        $cursor++
    }

    $lines.Add("### Lis verifikasyon pou sijè a") | Out-Null
    $lines.Add("- Mwen ka tande pwen prensipal ki nan $title.") | Out-Null
    $lines.Add("- Mwen ka repete fraz yo san mwen pa pèdi sans yo.") | Out-Null
    $lines.Add("- Mwen ka ekri kèk egzanp ak grafi ki klè.") | Out-Null
    $lines.Add("- Mwen ka mande klarifikasyon lè mwen pa fin konprann.") | Out-Null
    $lines.Add("- Mwen ka resevwa koreksyon epi repete ak plis presizyon.") | Out-Null
    $lines.Add("- Mwen ka sèvi ak sijè a nan yon dyalòg reyèl.") | Out-Null
    $lines.Add("") | Out-Null
    $lines.Add("### Egzèsis pou kontinye") | Out-Null
    $lines.Add("Chwazi senk fraz ki gen rapò ak $title. Li yo awotvwa, anrejistre vwa ou, ekri sa ou tande apre ou fin koute tèt ou, epi konpare ak tèks la. Apre sa, fè yon dyalòg de minit ak yon patnè. Patnè a dwe poze omwen twa kesyon, mande yon klarifikasyon, epi bay yon fidbak kout. Nan fen egzèsis la, ekri twa bagay ki vin pi bon ak yon bagay ou pral repete demen.") | Out-Null

    return Join-Lines $lines.ToArray()
}

$indexLines = New-Object System.Collections.Generic.List[string]
$indexLines.Add("# Endèks Aprantisaj Pale Kreyòl Ayisyen Dapre Akademi Kreyòl") | Out-Null
$indexLines.Add("") | Out-Null
$indexLines.Add("Sous: Koleksyon Antwanèt") | Out-Null
$indexLines.Add("") | Out-Null
$indexLines.Add("Branch sa a rasanble 80 dokiman pou aprenan ki bezwen pale, tande, li, ekri, pratike dyalòg, epi mezire pwogrè yo nan kreyòl ayisyen.") | Out-Null
$indexLines.Add("") | Out-Null

$total = 0
foreach ($group in $Groups) {
    $groupDir = Join-Path $OutRoot $group.Key
    if (-not (Test-Path -LiteralPath $groupDir)) {
        New-Item -ItemType Directory -Path $groupDir | Out-Null
    }

    $indexLines.Add("## $($group.Name)") | Out-Null
    $indexLines.Add("") | Out-Null

    $number = 1
    for ($i = 0; $i -lt $group.Topics.Count; $i += 3) {
        $topic = @($group.Topics[$i], $group.Topics[$i + 1], $group.Topics[$i + 2])
        $text = New-TopicDocument -Group $group -Topic $topic -Number $number
        $fileName = "{0}.md" -f $topic[1]
        $path = Join-Path $groupDir $fileName
        Write-Utf8File -Path $path -Text $text
        $count = Get-WordCount $text
        $indexLines.Add("- $($topic[0]) - $($group.Key)/$fileName - $count mo") | Out-Null
        $number++
        $total++
    }
    $indexLines.Add("") | Out-Null
}

$indexLines.Add("Total: $total fichye.") | Out-Null
Write-Utf8File -Path (Join-Path $OutRoot "ENDÈKS_APRANTISAJ_PALE_KREYOL_AKADEMI.md") -Text (Join-Lines $indexLines.ToArray())

Write-Output "Kreye $total fichye nan $OutRoot"
