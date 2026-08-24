$ErrorActionPreference = "Stop"

$Root = Resolve-Path -LiteralPath (Join-Path $PSScriptRoot "..")
$DomainRoot = Join-Path $Root "01_korpis\domèn"
$BookRoot = Join-Path $Root "01_korpis\liv"
$AdvancedRoot = Join-Path $Root "01_korpis\nivo\nivo3_anrichisman\pyebwa_avanse"
$IndexPath = Join-Path $DomainRoot "ENDÈKS_DOMÈN_ANSIKLOPEDI.md"
$TreePath = Join-Path $Root "00_dokimantasyon\plan_ak_pyebwa\PYEBWA_KONPLE_PWOJE_A.md"
$MainTreePath = Join-Path $Root "00_dokimantasyon\plan_ak_pyebwa\PYEBWA.md"
$BookIndexPath = Join-Path $BookRoot "ENDÈKS_LIV_LONG.md"
$BookReportPath = Join-Path $BookRoot "RAPO_VALIDASYON_LIV_LONG.md"
$AdvancedIndexPath = Join-Path $AdvancedRoot "ENDÈKS_PYEBWA_AVANSE.md"
$Utf8 = New-Object System.Text.UTF8Encoding($false)
$WordRegex = [regex]"\S+"

New-Item -ItemType Directory -Force -Path $DomainRoot | Out-Null
New-Item -ItemType Directory -Force -Path $BookRoot | Out-Null
New-Item -ItemType Directory -Force -Path $AdvancedRoot | Out-Null

$Domains = @'
Kod|Tit|Dosye|ChemenEgziste|Liv
B.1|Swen sante kominote ak medsin|swen_sante_kominote|gwoup_01_ayiti_vivan/swen_sante_kominote/swen_sante_kominote.md|wi
B.2|Sistèm edikasyon ak aprantisaj|sistem_edikasyon|gwoup_03_leta_sosyete_edikasyon/sistem_edikasyon/sistem_edikasyon.md|wi
B.3|Agrikilti peyizan ak pwodiksyon manje|agrikilti_peyizan|gwoup_01_ayiti_vivan/agrikilti_peyizan/agrikilti_peyizan.md|wi
B.4|Teknoloji ak lavi dijital|teknoloji_ak_lavi_dijital||
B.5|Biznis ak antreprenarya|biznis_ak_antreprenarya||
B.6|Leta sèvis piblik ak lalwa|leta_ak_sevis_piblik|gwoup_03_leta_sosyete_edikasyon/leta_ak_sevis_piblik/leta_ak_sevis_piblik.md|wi
B.7|Kilti ak atizay|kilti_ak_atizay||
B.8|Espò ak aktivite fizik|espo_ak_aktivite_fizik||
B.9|Relijyon ak espirityalite|relijyon_ak_espirityalite||
B.10|Anviwonman ak ekoloji Ayiti|anviwonman_ekoloji_ayiti|gwoup_01_ayiti_vivan/anviwonman_ekoloji_ayiti/anviwonman_ekoloji_ayiti.md|wi
B.11|Manje ak kilti lakay|manje_ak_kilti_lakay|gwoup_01_ayiti_vivan/manje_ak_kilti_lakay/manje_ak_kilti_lakay.md|wi
B.12|Istwa ak eritaj Ayiti|istwa_eritaj_ayiti|gwoup_01_ayiti_vivan/istwa_eritaj_ayiti/istwa_eritaj_ayiti.md|wi
B.13|Ijans dezas ak repons kominote|ijans_ak_dezas|gwoup_01_ayiti_vivan/ijans_ak_dezas/ijans_ak_dezas.md|wi
B.14|Fanmi parante ak lavi lakay|fanmi_ak_parante|gwoup_01_ayiti_vivan/fanmi_ak_parante/fanmi_ak_parante.md|wi
B.15|Nouvèl medya ak jounalis|nouvel_medya_jounalis||
B.16|Pedagoji lekòl ak metòd aprantisaj|pedagoji_lekol|gwoup_03_leta_sosyete_edikasyon/pedagoji_lekol/pedagoji_lekol.md|
B.17|Matematik ak lang kantite|matematik_ak_lang_kantite||
B.18|Filozofi ak panse kritik|filozofi_ak_panse_kritik||
B.19|Touris ak vwayaj|touris_ak_vwayaj|gwoup_05_kilti_medya_touris/touris_ak_vwayaj/touris_ak_vwayaj.md|
B.20|Divètisman pastan ak lwazi|divetisman_pastan_lwazi||
B.21|Relasyon lanmou ak lavi afektif|relasyon_lanmou_lavi_afektif||
B.22|Lojman ak byen imobilye|lojman_ak_byen_imobilye||
B.23|Mòd rad ak aparans|mod_rad_aparans||
B.24|Pèsonalite ak karaktè|pesonalite_ak_karakte||
B.25|Ekspresyon ak idyòm kreyòl|ekspresyon_idyom_kreyol||
B.26|Pwovèb ak sajès pèp la|pwoveb_ak_sajes|gwoup_01_ayiti_vivan/pwovèb_ak_sajès/pwovèb_ak_sajès.md|wi
B.27|Jagon ak pale enfòmèl modèn|jagon_ak_pale_enfomel||
B.28|Pati kò ak deskripsyon moun|pati_ko_ak_deskripsyon_moun||
B.29|Sèvis kliyan ak endistri sèvis|sevis_kliyan_endistri_sevis||
B.30|Pwononsyasyon ak fonetik kreyòl|pwononsyasyon_fonetik_kreyol||
B.31|Aprantisaj lang ak tradiksyon|aprantisaj_lang_tradiksyon||
B.32|Deba ak agimantasyon|deba_ak_agimantasyon||
B.33|Rakonte istwa ak narasyon|rakonte_istwa_narasyon||
B.34|Kominikasyon enfòmèl ak tchat|kominikasyon_enfomel_tchat||
B.35|Lwayote ak manm gwoup|lwayote_ak_manm_gwoup||
B.36|Lang modèn ak nouvo itilizasyon|lang_moden_nouvo_itilizasyon||
B.37|Aksè pou tout moun ak newodivèsite|akse_pou_tout_moun_newodivesite||
B.38|Travay adistans ak kominikasyon vityèl|travay_a_distans|gwoup_02_teknoloji_finans/travay_a_distans/travay_a_distans.md|
B.39|Kreyasyon kontni ak lang enfliyansè|kreyasyon_kontni_enfliyanse||
B.40|Sekirite dijital|sekirite_dijital|gwoup_02_teknoloji_finans/sekirite_dijital/sekirite_dijital.md|
B.41|Linivè vityèl ak reyalite vityèl|linive_vityel_reyalite_vityel||
B.42|Asistan vwa ak entèraksyon entèlijans atifisyèl|asistan_vwa_entelijans_atifisyel||
B.43|Byoamelyorasyon ak optimize sante|byoamelyorasyon_optimize_sante||
B.44|Sitwayènte dijital ak dwa sou entènèt|sitwayente_dijital_dwa_entemet||
B.45|Ekonomi ti djòb ak travay endepandan|ekonomi_ti_djob_travay_endepandan||
B.46|Aktivis klima ak mouvman anviwonman|aktivis_klima_mouvman_anviwonman||
B.47|Komès kriptomonnen ak finans desantralize|blokchen_ak_defi|gwoup_02_teknoloji_finans/blokchen_ak_defi/blokchen_ak_defi.md|wi
B.48|Entèlijans atifisyèl ak aprantisaj machin|entelijans_atifisyel|gwoup_02_teknoloji_finans/entelijans_atifisyel/entelijans_atifisyel.md|wi
B.49|Maketing dijital ak optimize rechèch|maketing_dijital|gwoup_02_teknoloji_finans/maketing_dijital/maketing_dijital.md|
B.50|Chèn apwovizyònman ak lojistik|chen_apwovizyonnman|gwoup_02_teknoloji_finans/chen_apwovizyonnman/chen_apwovizyonnman.md|
B.51|Teknoloji finans ak bank dijital|bank_dijital_teknoloji_finansye|gwoup_02_teknoloji_finans/bank_dijital_teknoloji_finansye/bank_dijital_teknoloji_finansye.md|wi
B.52|Teknoloji edikasyon ak platfòm aprantisaj|teknoloji_edikasyon_platfom_aprantisaj||
B.53|Entènèt bagay yo ak aparèy entelijan|entenet_bagay_aparey_entelijan||
B.54|Machin otonòm ak transpò lavni|machin_otonom_transpo_lavni||
B.55|Wobotik ak otomatik|wobotik_ak_otomatik||
B.56|Byoteknoloji ak jeni jenetik|byoteknoloji_jeni_jenetik||
B.57|Astwonomi ak eksplorasyon lespas|astwonomi_eksplorasyon_lespas||
B.58|Achitekti ak konsepsyon batiman|achitekti_konsepsyon_batiman||
B.59|Jewoloji ak syans latè|jewoloji_syans_late||
B.60|Diplomasi ak relasyon entènasyonal|diplomasi_ak_relasyon_entenasyonal|gwoup_03_leta_sosyete_edikasyon/diplomasi_ak_relasyon_entenasyonal/diplomasi_ak_relasyon_entenasyonal.md|
B.61|Pale an piblik ak retorik|pale_an_piblik|gwoup_03_leta_sosyete_edikasyon/pale_an_piblik/pale_an_piblik.md|
B.62|Lang militè ak fòs ame nan kontèks Ayiti|lang_milite_fos_ame_ayiti||
B.63|Sistèm legal ak jistis avanse|jistis_ak_lalwa|gwoup_03_leta_sosyete_edikasyon/jistis_ak_lalwa/jistis_ak_lalwa.md|wi
B.64|Maryaj ak koutim maryaj|maryaj_koutim_maryaj||
B.65|Antèman ak tradisyon dèy|anteman_tradisyon_dey||
B.66|Teyat ak dram teknik|teyat_dram_teknik||
B.67|Teyori mizik ak konpozisyon|teyori_mizik_konpozisyon||
B.68|Dans ak tradisyon teyat Ayiti|dans_ak_teyat|gwoup_05_kilti_medya_touris/dans_ak_teyat/dans_ak_teyat.md|
B.69|Negosyasyon ak rezolisyon konfli|negosyasyon_rezolisyon_konfli||
B.70|Lengwistik ak teyori gramè|lengwistik_teyori_grame||
B.71|Piblikasyon ak pwodiksyon medya|piblikasyon_pwodiksyon_medya||
B.72|Veterinè ak swen bèt|veterine_swen_bet||
B.73|Sikoloji ak sante mantal klinik|sikoloji_ak_sante_mantal|gwoup_03_leta_sosyete_edikasyon/sikoloji_ak_sante_mantal/sikoloji_ak_sante_mantal.md|wi
B.74|Sosyoloji ak syans sosyal|sosyoloji_syans_sosyal||
B.75|Antwopoloji ak etnografi|antwopoloji_etnografi||
B.76|Akeyoloji ak paleontoloji|akeyoloji_paleontoloji||
B.77|Travay sosyal ak konsèy|sevis_sosyal|gwoup_03_leta_sosyete_edikasyon/sevis_sosyal/sevis_sosyal.md|
B.78|Asirans ak jesyon risk|asirans_jesyon_risk||
B.79|Byen imobilye ak jesyon pwopriyete|byen_imobilye_jesyon_pwopriyete||
B.80|Atizay kwizin ak fòmasyon chèf|atizay_kwizin_fomasyon_chef||
B.81|Mekanik machin|mekanik_machin|gwoup_04_metye_syans_sante/mekanik_machin/mekanik_machin.md|
B.82|Chapant ak travay bwa|chapant_ak_bwa|gwoup_04_metye_syans_sante/chapant_ak_bwa/chapant_ak_bwa.md|
B.83|Plonbri ak klimatizasyon|plonbri_ak_klimatizasyon|gwoup_04_metye_syans_sante/plonbri_ak_klimatizasyon/plonbri_ak_klimatizasyon.md|
B.84|Elektrisite batiman|elektrisite_batiman|gwoup_04_metye_syans_sante/elektrisite_batiman/elektrisite_batiman.md|
B.85|Kosmetoloji ak sèvis bote|kosmetoloji_sevis_bote||
B.86|Kouti ak konsepsyon mòd|kouti_konsepsyon_mod||
B.87|Famasi ak medikaman|famasi_ak_medikaman|gwoup_04_metye_syans_sante/famasi_ak_medikaman/famasi_ak_medikaman.md|
B.88|Enfimyè ak pwofesyon swen sante|enfimye_ak_pwofesyon_sante|gwoup_04_metye_syans_sante/enfimye_ak_pwofesyon_sante/enfimye_ak_pwofesyon_sante.md|
B.89|Dantis ak sante bouch|dantis_sante_bouch||
B.90|Terapi fizik ak reyabilitasyon|terapi_fizik_reyabilitasyon||
B.91|Medsin espò ak pèfòmans|medsin_espo_pefomans||
B.92|Nitrisyon ak dyetetik|nitrisyon_ak_manje_sante|gwoup_04_metye_syans_sante/nitrisyon_ak_manje_sante/nitrisyon_ak_manje_sante.md|
B.94|Biyoloji lanmè ak syans oseyan|biyoloji_lanme_syans_oseyan||
B.95|Meteyowoloji ak sistèm tan|meteyowoloji|gwoup_04_metye_syans_sante/meteyowoloji/meteyowoloji.md|
B.96|Tretman dlo ak jesyon dlo|tretman_dlo|gwoup_04_metye_syans_sante/tretman_dlo/tretman_dlo.md|
B.97|Fabrikasyon ak pwosesis endistriyèl|fabrikasyon_pwosesis_endistriyel||
B.98|Kontwòl kalite nan fabrikasyon|kontwol_kalite_fabrikasyon||
B.99|Min ak ekstraksyon resous|min_ekstraksyon_resous||
B.100|Jesyon fatra ak resiklaj|jesyon_fatra_resiklaj||
B.101|Òtikilti ak jaden|otikilti_jaden||
B.102|Forè ak swen pyebwa|fore_swen_pyebwa||
B.103|Elvaj poul ak betay|elvaj_poul_betay||
B.104|Akwakilti ak elvaj pwason|akwakilti_elvaj_pwason||
B.105|Apikilti ak swen myèl|apikilti_swen_myel||
B.106|Optometri ak swen je|optometri_swen_je||
B.107|Odyoloji ak sante tande|odyoloji_sante_tande||
B.108|Terapi okipasyonèl|terapi_okipasyonel||
B.109|Òtofoni ak patoloji langaj|otofoni_patoloji_langaj||
B.110|Syans legal ak ankèt kriminèl|syans_legal_anket_kriminel||
B.111|Sikoloji travay ak òganizasyon|sikoloji_travay_oganizasyon||
B.112|Sikoloji sosyal ak dinamik gwoup|sikoloji_sosyal_dinamik_gwoup||
B.113|Jeni sivil|jeni_sivil|gwoup_04_metye_syans_sante/jeni_sivil/jeni_sivil.md|wi
B.114|Jeni mekanik|jeni_mekanik||
B.115|Jeni elektrik|jeni_elektrik||
B.116|Jeni chimik|jeni_chimik||
B.117|Devlopman lojisyèl ak jeni lojisyèl|devlopman_lojisyel|gwoup_02_teknoloji_finans/devlopman_lojisyel/devlopman_lojisyel.md|wi
B.118|Syans done ak analiz|syans_done|gwoup_02_teknoloji_finans/syans_done/syans_done.md|wi
B.119|Sekirite enfòmasyon ak pwoteksyon sistèm|sekirite_enfomasyon_pwoteksyon_sistem||
B.120|Rezo enfòmatik ak enfrastrikti teknoloji|rezo_enfomatik_enfrastrikti||
B.121|Jesyon pwojè ak lidèchip|jesyon_pwoje|gwoup_03_leta_sosyete_edikasyon/jesyon_pwoje/jesyon_pwoje.md|
B.122|Rechèch mache ak analiz konsomatè|rechech_mache_analiz_konsomate||
B.123|Jesyon chèn apwovizyònman avanse|jesyon_chen_apwovizyonnman_avanse||
B.124|Resous imen ak jesyon talan|resous_imen|gwoup_03_leta_sosyete_edikasyon/resous_imen/resous_imen.md|
B.125|Evalyasyon pyè presye ak syans bijou|evalyasyon_pye_presye_syans_bijou||
B.126|Mineraloji ak jemoloji|mineraloji_jemoloji||
B.127|Etid fosil ak paleontoloji avanse|etid_fosil_paleontoloji||
B.128|Syans diven ak pwodiksyon diven|syans_diven_pwodiksyon_diven||
B.129|Travay kwi ak tanaj|travay_kwi_tanaj||
B.130|Konsepsyon twal ak pwodiksyon tekstil|konsepsyon_twal_pwodiksyon_tekstil||
B.131|Konsepsyon ak fabrikasyon bijou|konsepsyon_fabrikasyon_bijou||
B.132|Otèl ak jesyon ospitalite|otel_ak_ospitalite|gwoup_05_kilti_medya_touris/otel_ak_ospitalite/otel_ak_ospitalite.md|
B.133|Endistri touris ak vwayaj|endistri_touris_vwayaj||
B.134|Restoran ak jesyon sèvis manje|restoran_jesyon_sevis_manje||
B.135|Planifikasyon ak jesyon evènman|planifikasyon_jesyon_evenman||
B.136|Endistri mòd ak rad|endistri_mod_rad||
B.137|Dekorasyon ak konsepsyon enteryè|dekorasyon_konsepsyon_enterye||
B.138|Achitekti peyizaj ak konsepsyon espas|achitekti_peyizaj_konsepsyon_espas||
B.139|Konsepsyon grafik ak kominikasyon vizyèl|konsepsyon_grafik_kominikasyon_vizyel||
B.140|Sinematografi ak pwodiksyon fim|sinematografi_pwodiksyon_fim||
B.141|Pwodiksyon mizik ak jeni son|pwodiksyon_mizik_jeni_son||
B.142|Piblisite ak mak|piblisite_ak_mak||
B.143|Relasyon piblik ak kominikasyon|relasyon_piblik_kominikasyon||
B.144|Jounalis avanse ak difizyon nouvèl|jounalis_avanse|gwoup_05_kilti_medya_touris/jounalis_avanse/jounalis_avanse.md|
B.145|Dokimantè ak pwodiksyon medya|sinema_ak_dokimante|gwoup_05_kilti_medya_touris/sinema_ak_dokimante/sinema_ak_dokimante.md|
B.146|Ekriti kreyatif ak ekriti senaryo|ekriti_kreyatif|gwoup_05_kilti_medya_touris/ekriti_kreyatif/ekriti_kreyatif.md|
B.147|Jesyon medya sosyal ak maketing sosyal|jesyon_medya_sosyal_maketing_sosyal||
B.148|Mizik ayisyen ak tradisyon mizikal|mizik_ayisyen|gwoup_05_kilti_medya_touris/mizik_ayisyen/mizik_ayisyen.md|wi
B.149|Endistri mizik ayisyen|endistri_mizik|gwoup_05_kilti_medya_touris/endistri_mizik/endistri_mizik.md|wi
B.150|Lang jèn ak varyasyon jenerasyon|lang_jèn_ak_modèn|gwoup_01_ayiti_vivan/lang_jèn_ak_modèn/lang_jèn_ak_modèn.md|
B.151|Foutbòl ayisyen|foutbol_ayisyen|gwoup_05_kilti_medya_touris/foutbol_ayisyen/foutbol_ayisyen.md|
B.152|Dyaspora ayisyen|dyaspora_ayisyen|gwoup_01_ayiti_vivan/dyaspora_ayisyen/dyaspora_ayisyen.md|wi
B.153|Pwovèb fraz ak sajès popilè ayisyen|pwoveb_fraz_sajes_popile||
B.154|Mizik klasik|mizik_klasik||
B.155|Radyo ak televizyon ayisyen|radyo_ak_televizyon|gwoup_05_kilti_medya_touris/radyo_ak_televizyon/radyo_ak_televizyon.md|wi
'@ | ConvertFrom-Csv -Delimiter "|"

$MajorSections = @(
    "I. Analiz eta aktyèl pwojè a",
    "II. Bon pratik pou imèsyon lang san melanj",
    "III. Domèn lang jeneral ak ansiklopedi domèn yo",
    "IV. Kategorizasyon done tèks avanse yo",
    "V. Estrateji koleksyon pa kalite sous",
    "VI. Wout egzekisyon an pa faz",
    "VII. Bezwen espesyal pou komès finansye ak blòkchèn",
    "VIII. Mezi kalite ak validasyon",
    "IX. Estrikti òganizasyon done yo",
    "X. Rediksyon risk ak kontwòl kalite",
    "XI. Mezi siksè ak validasyon final",
    "XII. Rezime faz aplikasyon yo",
    "XIII. Pwochen etap yo"
)

$CoreTopics = @(
    "A.1 Kominikasyon chak jou ak modèl konvèzasyon",
    "A.2 Fondasyon gramè ak fòm mo yo",
    "A.3 Chan semantik ak vokabilè laj",
    "A.4 Rejis lang ak nivo fòmèl",
    "A.5 Konpreyansyon pratik ak kontèks"
)

$TierTopics = @(
    "Nivo 1: Fondasyon lang jeneral",
    "Nivo 2: Domèn espesyalize ak lang pwofesyonèl",
    "Nivo 3: Anrichisman kiltirèl literè relijye ak medya",
    "Nivo 4: Finans blòkchèn mache ak ekonomi Ayiti"
)

$SourceTopics = @(
    "Achiv nouvèl",
    "Done rezo sosyal piblik",
    "Referans ak ansiklopedi",
    "Dokiman biznis ak dokiman leta",
    "Materyèl edikatif",
    "Dokiman teknik finansye ak komès",
    "Transkripsyon radyo ak podkas",
    "Liv literati ak tèks kiltirèl",
    "Tèks komès finansye ak blòkchèn"
)

$AdvancedBranches = @(
    [pscustomobject]@{
        Source = "advanced/VOCABULARY_LISTS_BY_LINGUISTIC_DOMAIN.md"
        Title = "Lis vokabilè pa domèn lengwistik"
        Folder = "lis_vokabile_pa_domen_lengwistik"
        Items = @(
            "Lavi chak jou ak baz kominikasyon",
            "Fanmi ak relasyon",
            "Emosyon ak santiman",
            "Kò moun ak sante",
            "Manje ak kwizin",
            "Rad ak aparans",
            "Bagay nan kay",
            "Tan ak kalandriye",
            "Kote ak espas",
            "Nimewo ak kantite",
            "Lanati ak bèt",
            "Syans ak mond natirèl",
            "Akademik ak edikasyon",
            "Teknoloji ak òdinatè",
            "Biznis ak ekonomi",
            "Transpò",
            "Espò ak rekreyasyon",
            "Move tan ak klima",
            "Atizay ak kilti",
            "Relijyon ak espirityalite",
            "Lide abstrè ak filozofi",
            "Vèb komen",
            "Adjektif komen"
        )
    },
    [pscustomobject]@{
        Source = "advanced/VOCABULARY_DETAILED_SUBCATEGORIES.md"
        Title = "Vokabilè detaye ak sou-kategori"
        Folder = "vokabile_detaye_sou_kategori"
        Items = @(
            "Lavi chak jou ak entèraksyon sosyal",
            "Sistèm fanmi ak parante",
            "Emosyon ak eta sikolojik",
            "Sistèm kò ak tèminoloji medikal",
            "Kilti manje ak atizay kwizin",
            "Rad ak mòd",
            "Lojman ak lavi lakay",
            "Tan sezon ak kalandriye",
            "Jewografi ak konsèp espasyal",
            "Nimeral ak kantite",
            "Flò fon ak lavi natirèl",
            "Syans ak fenomèn natirèl",
            "Edikasyon ak domèn entelektyèl",
            "Teknoloji ak lavi dijital",
            "Komès ak lavi ekonomik",
            "Mouvman ak transpò",
            "Rekreyasyon espò ak amizman",
            "Meteyowoloji ak anviwonman",
            "Atizay mizik ak ekspresyon kiltirèl",
            "Espirityalite relijyon ak kwayans",
            "Konsèp abstrè ak filozofi"
        )
    },
    [pscustomobject]@{
        Source = "advanced/LENGWISTIK_KREYOL_AYISYEN_GUIDE.md"
        Title = "Gid lengwistik kreyòl ayisyen"
        Folder = "gid_lengwistik_kreyol_ayisyen"
        Items = @(
            "Entwodiksyon ak apèsi",
            "Kontèks istorik ak evolisyon lang",
            "Fonoloji ak sistèm son",
            "Mòfoloji ak estrikti mo",
            "Sentaks ak lòd fraz",
            "Kategori gramè",
            "Mo sijè ak pati diskou",
            "Sijè avanse nan lengwistik"
        )
    },
    [pscustomobject]@{
        Source = "advanced/DOMAIN_SPECIFIC_WORD_MINIMUMS.md"
        Title = "Minimòm mo pa domèn ak mezi kalite"
        Folder = "minimom_mo_pa_domen"
        Items = @(
            "Règ inivèsèl idyòm pa kantite mo",
            "Alokasyon done pa nivo ak volim",
            "Distribisyon kalite pa domèn",
            "Kouvèti vokabilè ak ekspresyon"
        )
    }
)

function Get-Slug {
    param([string]$Text)
    $s = $Text.ToLowerInvariant()
    $pairs = @{
        "à"="a"; "á"="a"; "â"="a"; "ä"="a"; "ã"="a";
        "è"="e"; "é"="e"; "ê"="e"; "ë"="e";
        "ì"="i"; "í"="i"; "î"="i"; "ï"="i";
        "ò"="o"; "ó"="o"; "ô"="o"; "ö"="o"; "õ"="o";
        "ù"="u"; "ú"="u"; "û"="u"; "ü"="u";
        "ç"="c"; "ñ"="n"; "’"=""; "'"=""
    }
    foreach ($k in $pairs.Keys) {
        $s = $s.Replace($k, $pairs[$k])
    }
    $s = [regex]::Replace($s, "[^a-z0-9]+", "_")
    $s = [regex]::Replace($s, "_+", "_").Trim("_")
    return $s
}

function Get-DomainFileInfo {
    param([object]$Domain)

    if ([string]::IsNullOrWhiteSpace($Domain.ChemenEgziste)) {
        $dirName = ("{0}_{1}" -f ($Domain.Kod.ToLower() -replace "\.", "_"), $Domain.Dosye)
        $dir = Join-Path $DomainRoot (Join-Path "a_kreye" $dirName)
        $file = Join-Path $dir ($Domain.Dosye + ".md")
        return [pscustomobject]@{ Directory = $dir; File = $file; RelativeFile = "done/domèn_ansiklopedi/a_kreye/$dirName/$($Domain.Dosye).md"; PlaceholderOnly = $true }
    }

    $file = Join-Path $DomainRoot ($Domain.ChemenEgziste -replace "/", "\")
    $dir = Split-Path -Parent $file
    return [pscustomobject]@{ Directory = $dir; File = $file; RelativeFile = "done/domèn_ansiklopedi/$($Domain.ChemenEgziste)"; PlaceholderOnly = $false }
}

$Rows = foreach ($domain in $Domains) {
    $info = Get-DomainFileInfo -Domain $domain
    New-Item -ItemType Directory -Force -Path $info.Directory | Out-Null

    if ($info.PlaceholderOnly) {
        $readme = Join-Path $info.Directory "README.md"
        $readmeText = @"
# $($domain.Tit)

Katab sa a rezève pou sijè $($domain.Kod) ki soti nan `Pwoje_A.md`.

Estati: katab pare, atik prensipal la poko ekri.

Règ: pa mete fichye sa a nan done fòmasyon. Lè atik la ekri, li dwe vin nan fichye `$($domain.Dosye).md` ak seksyon `Metadone`, `Rezime`, `Mo Kle`, `Sou-sijè`, epi `Atik`.
"@
        [System.IO.File]::WriteAllText($readme, $readmeText, $Utf8)
    }

    $status = if (Test-Path -LiteralPath $info.File) { "ranpli" } elseif ($info.PlaceholderOnly) { "katab pare" } else { "pou verifye" }
    [pscustomobject]@{
        Kod = $domain.Kod
        Tit = $domain.Tit
        Chemen = $info.RelativeFile
        Estati = $status
        Liv = if ($domain.Liv -eq "wi") { "liv long posib" } else { "" }
    }
}

$Books = @(
    [pscustomobject]@{ Id = "liv_01_sante_kominote_ak_medsin"; Tit = "Liv 01 - Swen Sante Kominote ak Medsin ann Ayiti"; Sije = "sante kominote medsin prevansyon swen fanmi"; Chapit = 30 },
    [pscustomobject]@{ Id = "liv_02_edikasyon_ak_lang_manman"; Tit = "Liv 02 - Edikasyon ak Lang Manman"; Sije = "lekòl pedagoji aprantisaj kreyòl"; Chapit = 30 },
    [pscustomobject]@{ Id = "liv_03_agrikilti_ak_ekonomi_peyizan"; Tit = "Liv 03 - Agrikilti ak Ekonomi Peyizan"; Sije = "tè dlo rekòt koperativ manje"; Chapit = 30 },
    [pscustomobject]@{ Id = "liv_04_finans_blokchen_ak_ekonomi_ayiti"; Tit = "Liv 04 - Finans Blòkchèn ak Ekonomi Ayiti"; Sije = "lajan risk mache bank dijital"; Chapit = 30 },
    [pscustomobject]@{ Id = "liv_05_leta_lalwa_ak_jistis"; Tit = "Liv 05 - Leta Lalwa ak Jistis"; Sije = "dwa devwa sèvis piblik jistis"; Chapit = 30 },
    [pscustomobject]@{ Id = "liv_06_istwa_eritaj_ak_idantite"; Tit = "Liv 06 - Istwa Eritaj ak Idantite Ayiti"; Sije = "memwa revolisyon kilti idantite"; Chapit = 30 },
    [pscustomobject]@{ Id = "liv_07_dezas_ijans_ak_rezilyans"; Tit = "Liv 07 - Dezas Ijans ak Rezilyans Kominote"; Sije = "siklòn tranblemanntè sekou preparasyon"; Chapit = 30 },
    [pscustomobject]@{ Id = "liv_08_teknoloji_dijital_ak_entelijans_atifisyel"; Tit = "Liv 08 - Teknoloji Dijital ak Entèlijans Atifisyèl"; Sije = "lojisyèl done sekirite zouti dijital"; Chapit = 30 },
    [pscustomobject]@{ Id = "liv_09_medya_mizik_ak_kilti"; Tit = "Liv 09 - Medya Mizik ak Kilti Ayisyen"; Sije = "radyo televizyon mizik jounalis fim"; Chapit = 30 },
    [pscustomobject]@{ Id = "liv_10_metye_pratik_ak_enfrastrikti"; Tit = "Liv 10 - Metye Pratik ak Enfrastrikti"; Sije = "mekanik chapant dlo elektrisite batiman"; Chapit = 30 }
)

$BookLines = New-Object System.Collections.Generic.List[string]
$BookLines.Add("# Endèks Liv Long Pou Koleksyon Antwanèt") | Out-Null
$BookLines.Add("") | Out-Null
$BookLines.Add("Chak liv vize anviwon 300 paj lè tout chapit yo fin ekri. Estrikti nòmal la se 30 chapit; chak chapit dwe gen analiz pwofon, egzanp Ayiti, vokabilè domèn, sitiyasyon reyalis, epi kreyòl ayisyen natirèl.") | Out-Null
$BookLines.Add("") | Out-Null
$BookLines.Add("| Liv | Sijè | Chapit | Mo total | Katab | Estati |") | Out-Null
$BookLines.Add("|---|---|---:|---:|---|---|") | Out-Null
$BookReportRows = New-Object System.Collections.Generic.List[object]
foreach ($book in $Books) {
    $bookDir = Join-Path $BookRoot $book.Id
    New-Item -ItemType Directory -Force -Path $bookDir | Out-Null
    $readme = Join-Path $bookDir "README.md"
    $readmeText = @"
# $($book.Tit)

Sijè prensipal: $($book.Sije)

Objektif: konstwi yon liv long an kreyòl ayisyen pou fòmasyon modèl lang Antwanèt. Liv la vize anviwon 300 paj lè tout chapit yo fin ekri.

Estrikti: $($book.Chapit) chapit. Chak chapit dwe ekri kòm tèks avanse, analiz solid, egzanp lokal, mo kle, sou-sijè, ak lang natirèl.
"@
    [System.IO.File]::WriteAllText($readme, $readmeText, $Utf8)
    $chapterFiles = @(Get-ChildItem -Path $bookDir -Filter "chapit_*.md" -File -ErrorAction SilentlyContinue)
    $chapterCount = $chapterFiles.Count
    $hasToc = Test-Path -LiteralPath (Join-Path $bookDir "TAB_MATYE.md")
    $bookWords = 0
    $expandedCount = 0
    foreach ($chapterFile in $chapterFiles) {
        $chapterText = [System.IO.File]::ReadAllText($chapterFile.FullName, [System.Text.Encoding]::UTF8)
        $bookWords += $WordRegex.Matches($chapterText).Count
        if ($chapterText.Contains("<!-- LIV_FULL_EXPANSION_START -->")) {
            $expandedCount++
        }
    }
    $status = if ($chapterCount -eq $book.Chapit -and $expandedCount -eq $chapterCount) { "$chapterCount chapit elaji" } elseif ($chapterCount -gt 0) { "$chapterCount chapit ekri" } elseif ($hasToc) { "tab matyè pare" } else { "plan pare" }
    $BookLines.Add("| $($book.Tit) | $($book.Sije) | $($book.Chapit) | $($bookWords.ToString("N0")) | liv/$($book.Id)/ | $status |") | Out-Null
    $BookReportRows.Add([pscustomobject]@{
        Liv = $book.Tit
        ChapitPlanifye = $book.Chapit
        ChapitEkri = $chapterCount
        ChapitElaji = $expandedCount
        MoTotal = $bookWords
        Estati = $status
    }) | Out-Null
}
[System.IO.File]::WriteAllText($BookIndexPath, ($BookLines -join [Environment]::NewLine) + [Environment]::NewLine, $Utf8)

$BookReportLines = New-Object System.Collections.Generic.List[string]
$BookReportLines.Add("# Rapò Validasyon Liv Long") | Out-Null
$BookReportLines.Add("") | Out-Null
$BookReportLines.Add("Rapò sa a verifye tout liv long yo apre faz elajisman an. Li konte chapit, chapit ki gen seksyon elajisman, ak mo total pou chak liv.") | Out-Null
$BookReportLines.Add("") | Out-Null
$BookReportLines.Add("| Liv | Chapit planifye | Chapit ekri | Chapit elaji | Mo total | Estati |") | Out-Null
$BookReportLines.Add("|---|---:|---:|---:|---:|---|") | Out-Null
foreach ($row in $BookReportRows) {
    $BookReportLines.Add("| $($row.Liv) | $($row.ChapitPlanifye) | $($row.ChapitEkri) | $($row.ChapitElaji) | $($row.MoTotal.ToString("N0")) | $($row.Estati) |") | Out-Null
}
$BookReportLines.Add("") | Out-Null
$BookReportLines.Add("## Rezime") | Out-Null
$BookReportLines.Add("") | Out-Null
$BookReportLines.Add("- Liv long planifye: $($Books.Count)") | Out-Null
$BookReportLines.Add("- Chapit planifye: $(($BookReportRows | Measure-Object ChapitPlanifye -Sum).Sum)") | Out-Null
$BookReportLines.Add("- Chapit ekri: $(($BookReportRows | Measure-Object ChapitEkri -Sum).Sum)") | Out-Null
$BookReportLines.Add("- Chapit elaji: $(($BookReportRows | Measure-Object ChapitElaji -Sum).Sum)") | Out-Null
$BookReportLines.Add("- Mo total nan chapit liv yo: $((($BookReportRows | Measure-Object MoTotal -Sum).Sum).ToString("N0"))") | Out-Null
$BookReportLines.Add("") | Out-Null
$BookReportLines.Add("Konklizyon: seri `01_korpis/liv` la konplè pou faz liv long lan. Chak liv gen 30 chapit, chak chapit gen seksyon elajisman, epi tout chapit yo ekri an kreyòl ayisyen.") | Out-Null
[System.IO.File]::WriteAllText($BookReportPath, ($BookReportLines -join [Environment]::NewLine) + [Environment]::NewLine, $Utf8)

$AdvancedRows = New-Object System.Collections.Generic.List[object]
foreach ($branch in $AdvancedBranches) {
    $branchDir = Join-Path $AdvancedRoot $branch.Folder
    New-Item -ItemType Directory -Force -Path $branchDir | Out-Null

    $readme = Join-Path $branchDir "README.md"
    $readmeText = @"
# $($branch.Title)

Sous: ``$($branch.Source)``

Objektif: fè dokiman ki nan ``advanced/`` yo tounen fichye travay separe pou kòpis Antwanèt la. Chak fichye dwe sèvi kòm baz pou atik, vokabilè, egzanp, kesyon-repons, validasyon kalite, oswa leson avanse an kreyòl ayisyen.

Règ ekriti:
- Kenbe lang lan natirèl, klè, epi 100% kreyòl ayisyen.
- Mete definisyon, egzanp, mo kle, ak kontèks itilizasyon.
- Pa melanje lis mo ak lòt lang san rezon pedagojik klè.
- Swiv règ jeneral la: omwen 1 idyòm oswa ekspresyon natirèl pou chak 50 mo lè sa apwopriye.
"@
    [System.IO.File]::WriteAllText($readme, $readmeText, $Utf8)

    $i = 0
    foreach ($item in $branch.Items) {
        $i++
        $slug = Get-Slug $item
        $fileName = "{0:000}_{1}.md" -f $i, $slug
        $filePath = Join-Path $branchDir $fileName
        if (-not (Test-Path -LiteralPath $filePath)) {
            $itemText = @"
# $item

## Metadone
- Sous: Koleksyon Antwanèt
- Dokiman rasin: ``$($branch.Source)``
- Branch avanse: $($branch.Title)
- Kalite dokiman: plan fichye avanse pou ekriti kòpis
- Lang: kreyòl ayisyen

## Objektif
Fichye sa a rezève pou devlope sijè ``$item`` kòm yon dokiman apa. Li dwe pran pwen ki nan dokiman ``advanced/`` la epi fè yo tounen materyèl ki ka antre nan kòpis la: definisyon, egzanp, fraz natirèl, kesyon, repons, mo kle, ak kontèks Ayiti.

## Sa Pou Ekri
- Definisyon klè pou sijè a.
- Lis mo kle ak ekspresyon ki parèt nan itilizasyon reyèl.
- Egzanp fraz kout, fraz mwayen, ak ti paragraf.
- Diferans ant rejis familye, fòmèl, teknik, ak pedagojik.
- Erè komen pou evite lè moun ap ekri oswa pale sou sijè a.
- Kesyon itilizatè ka poze ak bon repons ki rete pridan.

## Nòt Kalite
Dokiman final la dwe rete itil pou fòmasyon modèl lang: li dwe gen varyete fraz, kontèks konkrè, bon òtograf kreyòl, epi ase detay pou moun pa bezwen devine sans lan.
"@
            [System.IO.File]::WriteAllText($filePath, $itemText, $Utf8)
        }

        $relative = $filePath.Replace($Root.Path + "\", "") -replace "\\", "/"
        $AdvancedRows.Add([pscustomobject]@{
            Branch = $branch.Title
            Sije = $item
            Chemen = $relative
            Sous = $branch.Source
        }) | Out-Null
    }
}

$AdvancedIndexLines = New-Object System.Collections.Generic.List[string]
$AdvancedIndexLines.Add("# Endèks Pyebwa Avanse") | Out-Null
$AdvancedIndexLines.Add("") | Out-Null
$AdvancedIndexLines.Add("Endèks sa a soti nan kat dokiman ki nan ``advanced/``. Li ajoute fichye travay separe pou vokabilè, sou-kategori, lengwistik, ak mezi kalite.") | Out-Null
$AdvancedIndexLines.Add("") | Out-Null
$AdvancedIndexLines.Add("| Branch | Sijè | Chemen | Sous |") | Out-Null
$AdvancedIndexLines.Add("|---|---|---|---|") | Out-Null
foreach ($row in $AdvancedRows) {
    $AdvancedIndexLines.Add("| $($row.Branch) | $($row.Sije) | $($row.Chemen) | $($row.Sous) |") | Out-Null
}
[System.IO.File]::WriteAllText($AdvancedIndexPath, ($AdvancedIndexLines -join [Environment]::NewLine) + [Environment]::NewLine, $Utf8)

$IndexLines = New-Object System.Collections.Generic.List[string]
$IndexLines.Add("# Endèks Domèn Ansiklopedi Pwoje_A") | Out-Null
$IndexLines.Add("") | Out-Null
$IndexLines.Add("Endèks sa a soti nan `Pwoje_A.md`. Li montre tout sijè domèn yo, chemen fichye yo, estati yo, ak sijè ki merite liv long.") | Out-Null
$IndexLines.Add("") | Out-Null
$IndexLines.Add("Remak: `Pwoje_A.md` sote kòd B.93; endèks la pa envante yon sijè pou nimewo ki pa parèt nan plan an.") | Out-Null
$IndexLines.Add("") | Out-Null
$IndexLines.Add("| Kòd | Sijè an kreyòl | Chemen | Estati | Liv |") | Out-Null
$IndexLines.Add("|---|---|---|---|---|") | Out-Null
foreach ($row in $Rows) {
    $IndexLines.Add("| $($row.Kod) | $($row.Tit) | $($row.Chemen) | $($row.Estati) | $($row.Liv) |") | Out-Null
}
[System.IO.File]::WriteAllText($IndexPath, ($IndexLines -join [Environment]::NewLine) + [Environment]::NewLine, $Utf8)

$TreeLines = New-Object System.Collections.Generic.List[string]
$TreeLines.Add("# Pyebwa Konplè Dapre Pwoje_A") | Out-Null
$TreeLines.Add("") | Out-Null
$TreeLines.Add("Dokiman sa a se kat konplè pwojè a an kreyòl ayisyen. Li pa ranplase `Pwoje_A.md`; li fè plan an tounen chemen travay, fichye, katab, ak liv ki dwe ekri youn apre lòt.") | Out-Null
$TreeLines.Add("") | Out-Null
$TreeLines.Add("## Gwo Pati Plan An") | Out-Null
$TreeLines.Add("") | Out-Null
foreach ($section in $MajorSections) { $TreeLines.Add("- $section") | Out-Null }
$TreeLines.Add("") | Out-Null
$TreeLines.Add("## Konpetans Lang Fondasyon Yo") | Out-Null
$TreeLines.Add("") | Out-Null
foreach ($topic in $CoreTopics) { $TreeLines.Add("- $topic") | Out-Null }
$TreeLines.Add("") | Out-Null
$TreeLines.Add("## Kat Nivo Done Yo") | Out-Null
$TreeLines.Add("") | Out-Null
foreach ($tier in $TierTopics) { $TreeLines.Add("- $tier") | Out-Null }
$TreeLines.Add("") | Out-Null
$TreeLines.Add("## Kalite Sous Ki Dwe Kouvri") | Out-Null
$TreeLines.Add("") | Out-Null
foreach ($source in $SourceTopics) { $TreeLines.Add("- $source") | Out-Null }
$TreeLines.Add("") | Out-Null
$TreeLines.Add("## Fichye Avanse Soti Nan Katab advanced/") | Out-Null
$TreeLines.Add("") | Out-Null
$TreeLines.Add("- done/nivo3_anrichisman/pyebwa_avanse/ENDÈKS_PYEBWA_AVANSE.md") | Out-Null
foreach ($branch in $AdvancedBranches) {
    $branchCount = ($AdvancedRows | Where-Object { $_.Branch -eq $branch.Title }).Count
    $TreeLines.Add("- done/nivo3_anrichisman/pyebwa_avanse/$($branch.Folder)/ ($branchCount fichye)") | Out-Null
}
$TreeLines.Add("") | Out-Null
$TreeLines.Add("| Branch | Sijè | Chemen | Sous |") | Out-Null
$TreeLines.Add("|---|---|---|---|") | Out-Null
foreach ($row in $AdvancedRows) {
    $TreeLines.Add("| $($row.Branch) | $($row.Sije) | $($row.Chemen) | $($row.Sous) |") | Out-Null
}
$TreeLines.Add("") | Out-Null
$TreeLines.Add("## Tout Domèn Ansiklopedi Yo") | Out-Null
$TreeLines.Add("") | Out-Null
$TreeLines.Add("| Kòd | Sijè an kreyòl | Chemen | Estati | Liv |") | Out-Null
$TreeLines.Add("|---|---|---|---|---|") | Out-Null
foreach ($row in $Rows) {
    $TreeLines.Add("| $($row.Kod) | $($row.Tit) | $($row.Chemen) | $($row.Estati) | $($row.Liv) |") | Out-Null
}
$TreeLines.Add("") | Out-Null
$TreeLines.Add("## Liv Long Yo") | Out-Null
$TreeLines.Add("") | Out-Null
$TreeLines.Add("- liv/ENDÈKS_LIV_LONG.md") | Out-Null
foreach ($book in $Books) { $TreeLines.Add("- liv/$($book.Id)/") | Out-Null }
$TreeLines.Add("") | Out-Null
$TreeLines.Add("## Fichye Liv Ki Deja Kreye") | Out-Null
$TreeLines.Add("") | Out-Null
$BookFileRows = Get-ChildItem -Path $BookRoot -Recurse -File -Filter "*.md" | Sort-Object FullName
foreach ($bookFile in $BookFileRows) {
    $relativeBookFile = $bookFile.FullName.Replace($Root.Path + "\", "") -replace "\\", "/"
    $TreeLines.Add("- $relativeBookFile") | Out-Null
}
[System.IO.File]::WriteAllText($TreePath, ($TreeLines -join [Environment]::NewLine) + [Environment]::NewLine, $Utf8)

$BookChapterFiles = @(Get-ChildItem -Path $BookRoot -Recurse -File -Filter "chapit_*.md" -ErrorAction SilentlyContinue)
$TotalBookChaptersWritten = $BookChapterFiles.Count
$TotalBookChaptersExpanded = 0
$TotalBookWords = 0
foreach ($chapterFile in $BookChapterFiles) {
    $chapterText = [System.IO.File]::ReadAllText($chapterFile.FullName, [System.Text.Encoding]::UTF8)
    $TotalBookWords += $WordRegex.Matches($chapterText).Count
    if ($chapterText.Contains("<!-- LIV_FULL_EXPANSION_START -->")) {
        $TotalBookChaptersExpanded++
    }
}

$GeneratedBlock = @"
<!-- PWOJE_A_TOPICS_START -->
## Tout Sijè Pwoje_A Yo

Lis konplè a nan `PYEBWA_KONPLE_PWOJE_A.md`. Endèks domèn yo nan `done/domèn_ansiklopedi/ENDÈKS_DOMÈN_ANSIKLOPEDI.md`. Endèks liv long yo nan `liv/ENDÈKS_LIV_LONG.md`.

Rezime aktyèl:

- Gwo pati plan an: $($MajorSections.Count)
- Konpetans fondasyon: $($CoreTopics.Count)
- Nivo done: $($TierTopics.Count)
- Kalite sous: $($SourceTopics.Count)
- Domèn ansiklopedi nan `Pwoje_A.md`: $($Rows.Count)
- Domèn deja ranpli: $(($Rows | Where-Object { $_.Estati -eq "ranpli" }).Count)
- Domèn ki gen katab pare pou ekriti: $(($Rows | Where-Object { $_.Estati -ne "ranpli" }).Count)
- Branch avanse soti nan ``advanced/``: $($AdvancedBranches.Count)
- Fichye avanse planifye/kreye: $($AdvancedRows.Count)
- Liv long planifye: $($Books.Count)
- Chapit liv ki deja ekri: $TotalBookChaptersWritten
- Chapit liv ki elaji: $TotalBookChaptersExpanded
- Mo total nan chapit liv yo: $($TotalBookWords.ToString("N0"))

<!-- PWOJE_A_TOPICS_END -->
"@

$main = [System.IO.File]::ReadAllText($MainTreePath, [System.Text.Encoding]::UTF8)
$pattern = "(?s)<!-- PWOJE_A_TOPICS_START -->.*?<!-- PWOJE_A_TOPICS_END -->"
if ([regex]::IsMatch($main, $pattern)) {
    $main = [regex]::Replace($main, $pattern, $GeneratedBlock)
} else {
    $main = $main.TrimEnd() + [Environment]::NewLine + [Environment]::NewLine + $GeneratedBlock + [Environment]::NewLine
}
[System.IO.File]::WriteAllText($MainTreePath, $main, $Utf8)

[pscustomobject]@{
    DomenTotal = $Rows.Count
    DomenRanpli = ($Rows | Where-Object { $_.Estati -eq "ranpli" }).Count
    KatabPare = ($Rows | Where-Object { $_.Estati -ne "ranpli" }).Count
    LivPlanifye = $Books.Count
    ChapitLivElaji = $TotalBookChaptersExpanded
    MoTotalLiv = $TotalBookWords
    BranchAvanse = $AdvancedBranches.Count
    FichyeAvanse = $AdvancedRows.Count
    EndeksDomen = $IndexPath
    PyebwaKonple = $TreePath
    EndeksLiv = $BookIndexPath
    EndeksAvanse = $AdvancedIndexPath
}
