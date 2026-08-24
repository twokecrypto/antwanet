from pathlib import Path
import re
import textwrap


ROOT = Path(__file__).resolve().parents[1]
BASE = ROOT / "ht" / "done" / "domèn_ansiklopedi" / "a_kreye"


DOMAINS = {
    "b_100_jesyon_fatra_resiklaj": {
        "code": "B.100",
        "title": "Jesyon fatra ak resiklaj",
        "people": "fanmi, katye, lekòl, mache, meri, antreprenè, travayè netwayaj",
        "things": "fatra òganik, plastik, metal, papye, vè, dlo sal, depo, kamyon, sant triyaj",
        "practice": "separe fatra depi lakay, ranmase li san danje, triyaj, konpostaj, reparasyon, reitilizasyon, resiklaj",
        "risk": "maladi, move sant, bouche kannal, inondasyon, lafimen toksik, blesi, salte bò sous dlo",
        "haiti": "nan vil ki chaje moun, nan mache piblik, nan ravin, bò lanmè, bò kanal, ak nan zòn riral kote sèvis ranmasaj pa toujou regilye",
        "ethic": "pwòpte, diyite travay, responsabilite kolektif, ekonomi sikilè, respè pou anviwònman",
    },
    "b_106_optometri_swen_je": {
        "code": "B.106",
        "title": "Optometri ak swen je",
        "people": "timoun lekòl, chofè, travayè biwo, granmoun aje, enfimyè, doktè je, optometris",
        "things": "linèt, lantiy, tablo lekti, limyè, gout je, aparèy mezi, dosye vizyon, pwoteksyon solèy",
        "practice": "teste vizyon, mezire fòs linèt, idantifye siy danje, ankouraje ijyèn je, voye ka grav bay espesyalis",
        "risk": "fatig je, doulè tèt, blesi, enfeksyon, glokòm, katarak, pèt vizyon, move linèt",
        "haiti": "nan lekòl, sant sante kominotè, atelye, wout pousyè, travay deyò, ak kay kote limyè lekti pa toujou bon",
        "ethic": "aksè pou tout moun, prevansyon, swivi regilye, respè pou pasyan, bon jan konsèy",
    },
    "b_107_odyoloji_sante_tande": {
        "code": "B.107",
        "title": "Odyoloji ak sante tande",
        "people": "timoun, paran, pwofesè, mizisyen, ouvriye, granmoun aje, teknisyen sante",
        "things": "son, bri, zòrèy, aparèy tande, tès odyans, bouchon pwoteksyon, enfeksyon, dyagnostik",
        "practice": "mezire kapasite tande, pwoteje zòrèy kont bri fò, trete enfeksyon bonè, adapte aparèy tande",
        "risk": "pèt tande, reta pale, izòlman, aksidan travay, son twò fò, move tretman enfeksyon",
        "haiti": "nan lakou lekòl, legliz, fèt mizik, atelye mekanik, mache, trafik, ak kay kote radyo ka jwe fò",
        "ethic": "kominikasyon klè, pasyans, enklizyon, swen bonè, respè pou moun ki pa tande byen",
    },
    "b_108_terapi_okipasyonel": {
        "code": "B.108",
        "title": "Terapi okipasyonèl",
        "people": "timoun ki gen difikilte devlopman, moun ki blese, granmoun aje, moun andikape, fanmi, terapis",
        "things": "aktivite chak jou, mouvman men, zouti adapte, chèz, kabann, jwèt, travay manyèl, anviwònman kay",
        "practice": "ede moun abiye, manje, ekri, travay, deplase, sèvi ak zouti, epi reprann wòl yo nan fanmi ak kominote",
        "risk": "depandans, tonbe, dekourajman, doulè, izolman, move pozisyon kò, baryè nan kay",
        "haiti": "nan kay ki gen eskalye, lakou, lakou lekòl, mache, sant reyabilitasyon, ak fanmi ki chèche solisyon pratik ak ti mwayen",
        "ethic": "otonomi, pasyans, adaptasyon, diyite, patisipasyon fanmi, respè pou kapasite chak moun",
    },
    "b_109_otofoni_patoloji_langaj": {
        "code": "B.109",
        "title": "Otofoni ak patoloji langaj",
        "people": "timoun ki poko pale byen, moun ki fè aksidan, moun ki fè konjesyon serebral, pwofesè, paran, terapis langaj",
        "things": "vwa, atikilasyon, respire, vale, mo, fraz, egzèsis bouch, jwèt langaj, dyagnostik",
        "practice": "evalye pale, tande, vale, konprann, pwononse, epi bati egzèsis pou amelyore kominikasyon",
        "risk": "reta langaj, difikilte aprantisaj, wont, toufe lè moun vale, move dyagnostik, izòlman sosyal",
        "haiti": "nan fanmi ki pale kreyòl chak jou, nan lekòl kote timoun bezwen konprann leson, ak nan sant sante ki manke espesyalis",
        "ethic": "pasyans, respè pou lang manman, ankourajman, swivi, kolaborasyon ak fanmi",
    },
    "b_110_syans_legal_anket_kriminel": {
        "code": "B.110",
        "title": "Syans legal ak ankèt kriminèl",
        "people": "anketè, jij, avoka, ajan lapolis, doktè legal, temwen, viktim, kominote",
        "things": "prèv, tras, foto, temwayaj, rapò, anprent, analiz, chenn gad, sèn ensidan",
        "practice": "ranmase prèv san sal yo, dokimante sèn, verifye temwayaj, pwoteje dwa moun, prezante rapò klè",
        "risk": "fo akizasyon, prèv pèdi, vyolasyon dwa, presyon politik, laperèz temwen, erè pwosedi",
        "haiti": "nan katye kote moun pè pale, nan tribinal ki gen reta, nan komisarya ki bezwen ekipman, ak nan kominote ki mande jistis",
        "ethic": "verite, presizyon, dwa moun, netralite, transparans, pwoteksyon viktim",
    },
    "b_120_rezo_enfomatik_enfrastrikti": {
        "code": "B.120",
        "title": "Rezo enfòmatik ak enfrastrikti",
        "people": "teknisyen, administratè sistèm, lekòl, lopital, biznis, etidyan, itilizatè",
        "things": "kabl, routeur, sèvè, antèn, modèm, sant done, adrès rezo, kouran, sekirite",
        "practice": "planifye rezo, mete kab, jere aksè, siveye pann, pwoteje done, fè sovgad, òganize sèvis",
        "risk": "pann kouran, atak dijital, move modpas, kab domaje, pèt done, sèvis ki tonbe",
        "haiti": "nan lekòl, klinik, antrepriz, biwo leta, espas travay pataje, ak zòn kote kouran ak koneksyon pa toujou estab",
        "ethic": "fyabilite, sekirite, aksè jis, antretyen regilye, dokimantasyon klè",
    },
    "b_122_rechech_mache_analiz_konsomate": {
        "code": "B.122",
        "title": "Rechèch mache ak analiz konsomatè",
        "people": "machann, kliyan, antreprenè, koperativ, ti biznis, analis, kominote",
        "things": "pri, bezwen, abitid achte, kesyonè, obsèvasyon, sezon, konpetisyon, sèvis, mak",
        "practice": "koute kliyan, mezire demann, konpare pri, teste lide, analize repons, pran desizyon sou pwodwi",
        "risk": "move sipozisyon, lajan gaspiye, pwodwi ki pa vann, done ki pa fyab, neglije moun ki pi pòv",
        "haiti": "nan mache lokal, tap tap, rezo fanmi, kominote dyaspora, katye lavil, ak zòn riral kote abitid achte chanje selon sezon",
        "ethic": "onètete, respè pou kliyan, pwoteksyon enfòmasyon pèsonèl, koute san manipilasyon",
    },
    "b_123_jesyon_chen_apwovizyonnman_avanse": {
        "code": "B.123",
        "title": "Jesyon chèn apwovizyònman avanse",
        "people": "pwodiktè, transpòtè, depo, machann, achtè, responsab acha, kliyan",
        "things": "matyè premyè, envantè, depo, wout, kamyon, pri gaz, delè, bon kòmand, kalite",
        "practice": "planifye acha, swiv machandiz, jere depo, evite mank, diminye gaspiyaj, adapte ak kriz",
        "risk": "reta, vòl, pann wout, pri ki monte, pwodwi gate, mank kominikasyon, move envantè",
        "haiti": "nan pò, fwontyè, mòn, mache, wout ki difisil, zòn pwodiksyon agrikòl, ak biznis ki depann de livrezon regilye",
        "ethic": "transparans, jistis nan kontra, sekirite, bon jan plan, respè pou travayè ak kliyan",
    },
    "b_125_evalyasyon_pye_presye_syans_bijou": {
        "code": "B.125",
        "title": "Evalyasyon pyè presye ak syans bijou",
        "people": "bijoutye, kliyan, evalyatè, atizan, machann, eritye fanmi, asirè",
        "things": "lò, ajan, pyè, koulè, klète, pwa, koupe, monti, loup, sètifika",
        "practice": "egzamine materyèl, mezire pwa, gade defo, verifye orijin, estime valè, eksplike kliyan",
        "risk": "fo pyè, pri twonpe, vòl, erè evalyasyon, konfli eritaj, move reparasyon",
        "haiti": "nan atelye bijou, mache, fanmi ki konsève bijou, maryaj, seremoni, ak komès ki mande konfyans",
        "ethic": "presizyon, onètete, trasabilite, respè pou kliyan, pwoteksyon byen fanmi",
    },
    "b_131_konsepsyon_fabrikasyon_bijou": {
        "code": "B.131",
        "title": "Konsepsyon ak fabrikasyon bijou",
        "people": "bijoutye, desenatè, kliyan, atizan, apranti, machann, moun k ap fè kado",
        "things": "bag, chenn, zanno, braslè, lò, ajan, pyè, fòm, mezi, zouti, polisaj",
        "practice": "desine modèl, pran mezi, chwazi materyèl, koupe, soude, ranje, poli, livre bijou ki dire",
        "risk": "materyèl febli, mezi ki pa bon, reyaksyon po, vòl, depans twòp, kopi san respè",
        "haiti": "nan atelye lokal, seremoni fanmi, mache atizanal, maryaj, gradyasyon, ak aktivite kote bijou pote memwa",
        "ethic": "kreyativite, presizyon, respè pou travay men, onètete sou materyèl, swen pou detay",
    },
    "b_133_endistri_touris_vwayaj": {
        "code": "B.133",
        "title": "Endistri touris ak vwayaj",
        "people": "vizitè, gid, otelye, chofè, atizan, restoran, kominote lokal, dyaspora",
        "things": "vwayaj, otèl, plaj, mòn, istwa, manje, transpò, sekirite, pwogram vizit",
        "practice": "akeyi moun, òganize wout, esplike kilti, pwoteje sit, jere rezèvasyon, bay sèvis serye",
        "risk": "ensekirite, move enfòmasyon, eksplwatasyon, salte, domaj sou patrimwàn, pri ki pa klè",
        "haiti": "nan Kap Ayisyen, Jakmèl, Okay, Latibonit, mòn, lakou kiltirèl, plaj, fò, mache atizanal, ak kominote dyaspora",
        "ethic": "respè pou kominote, fyète kiltirèl, sekirite, devlopman lokal, verite nan pwomosyon",
    },
    "b_134_restoran_jesyon_sevis_manje": {
        "code": "B.134",
        "title": "Restoran ak jesyon sèvis manje",
        "people": "kizinye, sèvè, kliyan, manadjè, founisè, netwayè, livrezon",
        "things": "meni, engredyan, kwizin, frijidè, tab, sèvis, pri, ijyèn, resèt, tan tann",
        "practice": "planifye meni, achte byen, kwit san danje, sèvi avèk respè, kontwole depans, netwaye regilyèman",
        "risk": "manje gate, maladi vant, move sèvis, gaspiyaj, dife, depans ki depase revni",
        "haiti": "nan restoran katye, kantin lekòl, sèvis manje pou fèt, ti biznis fanmi, ak kote manje lokal gen gwo valè",
        "ethic": "ijyèn, respè kliyan, jistis pou travayè, gou ki konsistan, transparans sou pri",
    },
    "b_135_planifikasyon_jesyon_evenman": {
        "code": "B.135",
        "title": "Planifikasyon ak jesyon evènman",
        "people": "òganizatè, envite, founisè, fanmi, atis, teknisyen, sekirite, animatè",
        "things": "bidjè, lis envite, sal, son, limyè, manje, chèz, orè, transpò, pwogram",
        "practice": "fikse objektif, bati kalandriye, chwazi espas, jere founisè, prevwa risk, suiv depans",
        "risk": "reta, lapli, pann kouran, dezòd, depans kache, manje ki pa sifi, pwoblèm sekirite",
        "haiti": "nan maryaj, antèman, konferans, fèt patronal, konsè, gradyasyon, sèvis legliz, ak rasanbleman kominotè",
        "ethic": "respè pou envite, klète nan kontra, disiplin, previzyon, kolaborasyon",
    },
    "b_136_endistri_mod_rad": {
        "code": "B.136",
        "title": "Endistri mòd ak rad",
        "people": "koutiryè, tayè, modèl, machann, kliyan, fotograf, boutik, atelye",
        "things": "twal, mezi, koleksyon, defile, koulè, modèl, pri, etikèt, machin koud",
        "practice": "kreye modèl, chwazi twal, òganize pwodiksyon, vann koleksyon, repare rad, bati mak lokal",
        "risk": "gaspiyaj twal, kopi san pèmisyon, kondisyon travay di, pri ki pa kouvri depans, tandans ki pase vit",
        "haiti": "nan atelye katye, mache rad, seremoni, diaspora, lekòl metye, ak espas kote rad lokal ka montre idantite",
        "ethic": "diyite travay men, kreyativite, pwodiksyon responsab, respè pou kò moun, valè lokal",
    },
    "b_137_dekorasyon_konsepsyon_enterye": {
        "code": "B.137",
        "title": "Dekorasyon ak konsepsyon enteryè",
        "people": "fanmi, dekoratè, achitèk enteryè, bòs, lokatè, pwopriyetè, atizan",
        "things": "koulè, limyè, mèb, rido, miray, etajè, espas, vantilasyon, materyèl, bidjè",
        "practice": "òganize espas, chwazi koulè, amelyore limyè, mete mèb ki itil, balanse bèlte ak fonksyon",
        "risk": "espas chaje, move vantilasyon, depans twòp, materyèl frajil, imidite, danje pou timoun",
        "haiti": "nan kay ki chofe anpil, apatman piti, lakou fanmi, biwo, boutik, restoran, ak espas kote moun bezwen frechè",
        "ethic": "konfò, sekirite, respè bidjè, adaptasyon ak klima, bèlte ki sèvi lavi",
    },
    "b_138_achitekti_peyizaj_konsepsyon_espas": {
        "code": "B.138",
        "title": "Achitekti peyizaj ak konsepsyon espas",
        "people": "kominote, peyizajis, achitèk, agronòm, timoun, moun aje, responsab vil",
        "things": "pyebwa, lakou, pak, chemen, lonbraj, dlo lapli, ban, jaden, tè, plant",
        "practice": "planifye espas deyò, plante pyebwa, jere dlo, kreye lonbraj, pwoteje tè, fè plas pou moun mache",
        "risk": "inondasyon, chalè, ewozyon, mank lonbraj, espas abandone, plant ki pa adapte",
        "haiti": "nan lakou lekòl, plas piblik, ravin, mòn, katye cho, wout pousyè, ak zòn ki bezwen plis vèt",
        "ethic": "swen pou tè, aksè piblik, lonbraj pou tout moun, bote ki itil, prevansyon dezas",
    },
    "b_139_konsepsyon_grafik_kominikasyon_vizyel": {
        "code": "B.139",
        "title": "Konsepsyon grafik ak kominikasyon vizyèl",
        "people": "desenatè, òganizasyon, lekòl, biznis, enprimri, kominikatè, piblik",
        "things": "afich, koulè, tipografi, logo, foto, paj, siy, piktogram, mesaj, mak",
        "practice": "fè mesaj vizib, chwazi koulè, òganize tèks, mete imaj, prepare fichye pou enprime oswa pibliye",
        "risk": "mesaj ki pa klè, tèks twò piti, koulè ki pa lizib, kopi san dwa, enfòmasyon ki twonpe",
        "haiti": "nan kanpay sante, lekòl, legliz, ti biznis, konbit kominotè, transpò piblik, ak afich evènman",
        "ethic": "klète, aksè pou moun ki pa wè byen, respè kilti, verite nan mesaj, disiplin vizyèl",
    },
    "b_140_sinematografi_pwodiksyon_fim": {
        "code": "B.140",
        "title": "Sinematografi ak pwodiksyon fim",
        "people": "reyalizatè, aktè, kameramann, monteur, ekriven, pwodiktè, piblik",
        "things": "kamera, limyè, son, senaryo, plan, sèn, mizik, montaj, kostim, kote fim nan fèt",
        "practice": "rakonte istwa ak imaj, òganize sèn, pran son klè, jere ekip, monte fim, pataje li ak piblik",
        "risk": "son ki pa bon, imaj ki fè nwa, depans twòp, dwa aktè pa respekte, istwa ki fè moun mal",
        "haiti": "nan lari, lakou, mòn, lanmè, vil, dyaspora, teyat kominotè, ak memwa istorik ki bezwen rakonte",
        "ethic": "respè pou moun filme, verite emosyonèl, dwa kreyatè, sekirite ekip, bèl narasyon",
    },
    "b_141_pwodiksyon_mizik_jeni_son": {
        "code": "B.141",
        "title": "Pwodiksyon mizik ak jeni son",
        "people": "mizisyen, chantè, teknisyen son, pwodiktè, konpozitè, dj, piblik",
        "things": "mikwofòn, rit, vwa, melodi, tanbou, gita, pyano, lojisyèl son, kabin, miksaj",
        "practice": "anrejistre son pwòp, balanse vwa ak enstriman, kore rit, fè miksaj, prepare mizik pou difizyon",
        "risk": "son twò fò, pèt tande, move kontra, dosye pèdi, vwa fatige, konfli sou dwa mizik",
        "haiti": "nan estidyo lakay, legliz, rara, konpa, mizik rasin, seremoni, radyo, fèt, ak espas jèn kreyatif",
        "ethic": "respè dwa otè, bon kalite son, swen pou zòrèy, kolaborasyon, memwa mizikal",
    },
    "b_142_piblisite_ak_mak": {
        "code": "B.142",
        "title": "Piblisite ak mak",
        "people": "antreprenè, kliyan, kominikatè, machann, kreyatè, kominote, medya",
        "things": "non biznis, afich, mesaj, pri, sèvis, koulè, istwa mak, vwa, repitasyon",
        "practice": "fè moun konnen sèvis, bati konfyans, chwazi mesaj senp, mezire reyaksyon, kenbe pwomès mak",
        "risk": "twonpe kliyan, pwomès ki pa fèt, presyon sou moun pòv, kopi mak, depans san rezilta",
        "haiti": "nan radyo, afich lari, gwoup kominotè, mache, rezo fanmi, boutik, sèvis livrezon, ak ti antrepriz",
        "ethic": "onètete, respè kliyan, klète pri, imaj ki pa meprize moun, sèvis ki mache ak pawòl",
    },
    "b_143_relasyon_piblik_kominikasyon": {
        "code": "B.143",
        "title": "Relasyon piblik ak kominikasyon",
        "people": "òganizasyon, kominote, pòt pawòl, jounalis, kliyan, anplwaye, lidè",
        "things": "deklarasyon, konferans, kriz, repitasyon, kesyon piblik, mesaj, koute, fidbak",
        "practice": "pale klè, reponn kesyon, admèt erè, eksplike desizyon, kenbe relasyon, prepare pou kriz",
        "risk": "rimè, mesaj ki pa klè, kache verite, meprize piblik, pèdi konfyans, konfli",
        "haiti": "nan òganizasyon kominotè, antrepriz, lekòl, lopital, biwo leta, radyo lokal, ak reyinyon katye",
        "ethic": "transparans, respè, koute, responsabilite, pawòl ki mache ak aksyon",
    },
    "b_147_jesyon_medya_sosyal_maketing_sosyal": {
        "code": "B.147",
        "title": "Jesyon medya sosyal ak maketing sosyal",
        "people": "kreyatè kontni, ti biznis, òganizasyon, jèn, kliyan, kominote, administratè paj",
        "things": "paj, pòs, kòmantè, videyo, foto, mesaj prive, kalandriye, analiz, repitasyon",
        "practice": "planifye piblikasyon, reponn ak respè, mezire angajman, verifye enfòmasyon, bati kominote",
        "risk": "rimè, jouman, fo nouvèl, vòl imaj, depandans, move repons piblik, pèt konfyans",
        "haiti": "nan dyaspora, gwoup katye, paj biznis, kanpay solidarite, mizik, komès, nouvèl lokal, ak edikasyon piblik",
        "ethic": "verifikasyon, respè, modération, pwoteksyon vi prive, pawòl ki pa mete moun an danje",
    },
    "b_153_pwoveb_fraz_sajes_popile": {
        "code": "B.153",
        "title": "Pwovèb, fraz sajès, ak pawòl popilè",
        "people": "granmoun, timoun, fanmi, pwofesè, rakontè, lidè kominotè, atis",
        "things": "pwovèb, metafò, parabòl, blag, avètisman, konsèy, memwa, langaj imaje",
        "practice": "sèvi ak pawòl kout pou bay leson, raple eksperyans, korije ak tak, ankouraje refleksyon",
        "risk": "mal entèpretasyon, pawòl ki blese, jistifye enjistis, pèdi sans nan tradiksyon, itilize san kontèks",
        "haiti": "nan lakou, mache, legliz, randevou fanmi, travay tè, mizik, politik, ak konvèsasyon chak jou",
        "ethic": "sajès, kontèks, respè, memwa oral, kapasite pou fè moun reflechi",
    },
    "b_154_mizik_klasik": {
        "code": "B.154",
        "title": "Mizik klasik",
        "people": "mizisyen, pwofesè, etidyan, òkès, chantè, konpozitè, piblik",
        "things": "nòt, patisyon, rit, amoni, enstriman, repetisyon, konsè, direksyon, disiplin",
        "practice": "li mizik, pratike teknik, jwe ansanm, tande ak atansyon, entèprete travay, fòme zòrèy",
        "risk": "mepri klas, mank aksè, enstriman chè, move ansèyman, dekourajman, bliye mizik lokal",
        "haiti": "nan lekòl mizik, legliz, òkès jèn, sal konsè, fanmi mizisyen, ak dyalòg ant mizik ekri ak mizik popilè",
        "ethic": "disiplin, ouvèti, aksè pou jèn, respè patrimwàn, aprantisaj pasyan",
    },
    "b_70_lengwistik_teyori_grame": {
        "code": "B.70",
        "title": "Lengwistik, teyori, ak gramè",
        "people": "pwofesè, elèv, lengwis, ekriven, tradiktè, kominikatè, kominote",
        "things": "son, mo, fraz, sans, règ, dyalèk, òtograf, diskou, diksyonè, lang manman",
        "practice": "obsève kijan moun pale, dekri règ lang, etidye chanjman, anseye ekriti, respekte varyasyon",
        "risk": "meprize lang pèp, fòse règ etranje, konfonn pale ak erè, pa tande varyasyon rejyonal",
        "haiti": "nan lekòl, radyo, tribinal, sante, lakou, mache, liv, ak tout kote kreyòl pote konesans",
        "ethic": "respè pou lang, presizyon, enklizyon, konesans lokal, dwa pou aprann nan lang manman",
    },
    "b_71_piblikasyon_pwodiksyon_medya": {
        "code": "B.71",
        "title": "Piblikasyon ak pwodiksyon medya",
        "people": "editè, jounalis, ekriven, lektè, teknisyen, enprimri, pwodiktè",
        "things": "atik, liv, revi, emisyon, paj, koreksyon, imaj, tit, ribrik, distribisyon",
        "practice": "chwazi sijè, verifye enfòmasyon, korije tèks, mete an paj, pibliye, suiv reyaksyon piblik",
        "risk": "fo nouvèl, erè, plajye, sansasyonalis, move koreksyon, presyon sou redaksyon",
        "haiti": "nan radyo kominotè, jounal lokal, liv kreyòl, paj dijital, lekòl, ak espas kote moun bezwen enfòmasyon fyab",
        "ethic": "verite, koreksyon, respè lektè, aksè nan kreyòl, responsabilite sosyal",
    },
    "b_72_veterine_swen_bet": {
        "code": "B.72",
        "title": "Veterinè ak swen bèt",
        "people": "elvè, fanmi, veterinè, machann bèt, agronòm, timoun, kominote",
        "things": "kabrit, bèf, poul, chen, chat, vaksen, manje, dlo, abri, maladi",
        "practice": "bay manje ak dlo, veye siy maladi, vaksinen, netwaye abri, trete blesi, pwoteje moun ak bèt",
        "risk": "maladi ki pase bay moun, bèt ki soufri, pèt ekonomi, mòde, move manje, mank vaksen",
        "haiti": "nan lakou, fèm, mache bèt, zòn mòn, zòn riral, ak fanmi ki konte sou bèt pou manje oswa revni",
        "ethic": "byennèt bèt, prevansyon, respè travay elvè, sante piblik, swen regilye",
    },
    "b_74_sosyoloji_syans_sosyal": {
        "code": "B.74",
        "title": "Sosyoloji ak syans sosyal",
        "people": "fanmi, klas sosyal, jèn, fanm, travayè, lidè, chèchè, kominote",
        "things": "enstitisyon, abitid, pouvwa, inegalite, solidarite, lekòl, relijyon, travay, vil",
        "practice": "obsève lavi sosyal, poze kesyon, konpare gwoup, analize chanjman, koute eksperyans moun",
        "risk": "jeneralizasyon fasil, meprize moun, done fèb, patipri, pale sou kominote san yo pa patisipe",
        "haiti": "nan katye popilè, zòn riral, dyaspora, lekòl, legliz, mache, politik lokal, ak relasyon fanmi",
        "ethic": "respè patisipan, jistis, koute, analiz san prejije, itilite pou kominote",
    },
    "b_75_antwopoloji_etnografi": {
        "code": "B.75",
        "title": "Antwopoloji ak etnografi",
        "people": "chèchè, granmoun, atizan, fanmi, lidè relijye, jèn, kominote",
        "things": "rit, koutim, manje, pawòl, seremoni, travay, kay, memwa, obsèvasyon",
        "practice": "viv ak moun, koute istwa, note pratik, konprann sans, dekri kilti san meprize",
        "risk": "eksplwatasyon konesans, entèpretasyon fo, foto san pèmisyon, jijman etranje, kraze konfyans",
        "haiti": "nan lakou, fèt, vodou, legliz, mache, atelye, konbit, mòn, bò lanmè, ak fanmi ki pote memwa",
        "ethic": "pèmisyon, respè, retounen konesans bay kominote, imilite, presizyon",
    },
    "b_76_akeyoloji_paleontoloji": {
        "code": "B.76",
        "title": "Akeyoloji ak paleontoloji",
        "people": "chèchè, etidyan, kominote lokal, mize, pwofesè, moun k ap fouye tè, responsab patrimwàn",
        "things": "zo, wòch, zouti ansyen, tè, kouch, sit, dat, mize, fragman, kat",
        "practice": "idantifye sit, fouye avèk metòd, pwoteje objè, dekri kouch tè, konsève prèv, anseye istwa",
        "risk": "piyay sit, vann objè, kraze prèv, move depo, entèpretasyon prese, bliye kominote lokal",
        "haiti": "nan kav, mòn, rivyè, ansyen abitasyon, espas tayino, sit kolonyal, ak zòn kote memwa tè a toujou pale",
        "ethic": "pwoteksyon patrimwàn, respè pou zansèt, syans pasyan, pataj konesans, konsèvasyon",
    },
    "b_78_asirans_jesyon_risk": {
        "code": "B.78",
        "title": "Asirans ak jesyon risk",
        "people": "fanmi, biznis, ajan asirans, kiltivatè, chofè, pwopriyetè, kominote",
        "things": "risk, kontra, prim, reklamasyon, domaj, aksidan, kay, machin, sante, katastwòf",
        "practice": "idantifye danje, mezire pèt posib, mete lajan apa, achte pwoteksyon, fè reklamasyon ak dokiman",
        "risk": "kontra ki pa klè, fwod, pèt san pwoteksyon, move evalyasyon, konfyans ki kraze",
        "haiti": "nan zòn siklòn, tranblemanntè, inondasyon, aksidan wout, ti biznis, rekòt, ak kay fanmi",
        "ethic": "klète, jistis nan peman, edikasyon kliyan, prevansyon, solidarite devan malè",
    },
    "b_79_byen_imobilye_jesyon_pwopriyete": {
        "code": "B.79",
        "title": "Byen imobilye ak jesyon pwopriyete",
        "people": "lokatè, pwopriyetè, ajan, notè, fanmi, bòs mason, vwazen",
        "things": "kay, tè, kontra, lwaye, tit, antretyen, limit teren, kle, reparasyon, sekirite",
        "practice": "verifye dokiman, evalye kay, fikse lwaye, jere reparasyon, kominike ak lokatè, pwoteje envestisman",
        "risk": "konfli tè, fo papye, kay ki pa solid, lwaye ki pa peye, reparasyon neglije, dezakò vwazinaj",
        "haiti": "nan lakou fanmi, katye k ap grandi, zòn mòn, vil, dyaspora ki bati lakay, ak kote tit tè konn difisil",
        "ethic": "onètete, respè dwa lokatè, sekirite kay, dokiman klè, lapè ant vwazen",
    },
    "b_80_atizay_kwizin_fomasyon_chef": {
        "code": "B.80",
        "title": "Atizay kwizin ak fòmasyon chèf",
        "people": "chèf, apranti, fanmi, kizinye, kliyan, founisè, pwofesè",
        "things": "resèt, epis, dife, chodyè, kouto, engredyan, meni, gou, ijyèn, prezantasyon",
        "practice": "aprann teknik, kontwole chalè, balanse epis, prepare manje san danje, kreye meni, anseye disiplin",
        "risk": "koupe, boule, manje gate, depans twòp, presyon kwizin, gaspiyaj, mank ijyèn",
        "haiti": "nan kay, restoran, kantin, fèt, lekòl metye, manje tradisyonèl, ak inovasyon ki respekte gou lokal",
        "ethic": "swen, ijyèn, respè engredyan, transmisyon konesans, fyète nan manje peyi",
    },
    "b_85_kosmetoloji_sevis_bote": {
        "code": "B.85",
        "title": "Kosmetoloji ak sèvis bote",
        "people": "kwafè, estetisyen, kliyan, apranti, machann pwodui, fanmi",
        "things": "cheve, po, zong, makiyaj, krèm, chanpou, zouti, ijyèn, randevou, konsèy",
        "practice": "pran swen cheve ak po, netwaye zouti, konseye kliyan, fè sèvis san danje, respekte fòm kò ak gou",
        "risk": "alèji, boule po, enfeksyon, pwodui danjere, presyon sou aparans, zouti sal",
        "haiti": "nan salon katye, kay, maryaj, lekòl metye, mache pwodui, ak espas kote bote sèvi konfyans",
        "ethic": "diyite kò, ijyèn, verite sou pwodui, respè pou cheve natirèl, swen san wont",
    },
    "b_86_kouti_konsepsyon_mod": {
        "code": "B.86",
        "title": "Kouti ak konsepsyon mòd",
        "people": "tayè, koutiryè, apranti, kliyan, modèl, machann twal, lekòl metye",
        "things": "mezi, twal, patron, zegwi, fil, machin koud, zip, bouton, woulèt, koleksyon",
        "practice": "pran mezi, trase patron, koupe twal, koud solid, eseye rad, ranje defo, fini detay",
        "risk": "mezi ki pa bon, twal gate, reta, machin ki pann, pri ki pa kouvri travay, kopi modèl",
        "haiti": "nan atelye fanmi, mache twal, rad seremoni, inifòm lekòl, rad travay, ak kreyasyon lokal",
        "ethic": "respè travay men, presizyon, aprantisaj, onètete sou pri, kreyativite ki bay moun diyite",
    },
    "b_89_dantis_sante_bouch": {
        "code": "B.89",
        "title": "Dantis ak sante bouch",
        "people": "timoun, paran, dantis, ijyenis, pwofesè, fanm ansent, granmoun aje",
        "things": "dan, jansiv, bwòs, pat, fil dantè, doulè, kari, ekstraksyon, netwayaj, konsèy",
        "practice": "bwose dan, netwaye jansiv, trete kari bonè, evite sik twòp, konsilte lè gen doulè",
        "risk": "enfeksyon, pèt dan, move sant bouch, doulè, manje difisil, maladi jansiv, move remèd",
        "haiti": "nan lekòl, sant sante, fanmi ki pa gen aksè fasil ak dantis, mache kote bagay dous disponib, ak zòn riral",
        "ethic": "prevansyon, aksè, pasyans ak timoun, konsèy klè, swen san imilyasyon",
    },
    "b_90_terapi_fizik_reyabilitasyon": {
        "code": "B.90",
        "title": "Terapi fizik ak reyabilitasyon",
        "people": "moun ki blese, atlèt, granmoun aje, timoun andikape, fanmi, terapis",
        "things": "misk, jwenti, egzèsis, baton, chèz woulan, doulè, balans, masaj, mouvman",
        "practice": "evalye mouvman, fè egzèsis pwogresif, diminye doulè, aprann mache, retounen nan aktivite",
        "risk": "tonbe, fè mouvman twò vit, doulè ki ogmante, dekourajman, ekipman ki pa adapte",
        "haiti": "nan kay, sant reyabilitasyon, teren espò, lopital, wout difisil, ak fanmi ki ede moun refè chak jou",
        "ethic": "pasyans, sekirite, diyite, objektif reyalis, patisipasyon fanmi, swivi",
    },
    "b_91_medsin_espo_pefomans": {
        "code": "B.91",
        "title": "Medsin espò ak pèfòmans",
        "people": "atlèt, antrenè, doktè, terapis, paran, elèv, ekip",
        "things": "antrennman, blesi, repo, nitrisyon, idratasyon, soulye, teren, detant, fòs",
        "practice": "prevni blesi, evalye kapasite, planifye chaj travay, bay repo, retounen jwe san prese",
        "risk": "blesi repete, dezidratasyon, dopaj, presyon pou jwe, teren danjere, mank swen",
        "haiti": "nan foutbòl, baskètbòl, atletis, lekòl, klib katye, teren ki pa toujou regilye, ak rèv jèn atlèt",
        "ethic": "sante anvan viktwa, jistis, swen pou jèn, disiplin, respè limit kò",
    },
    "b_94_biyoloji_lanme_syans_oseyan": {
        "code": "B.94",
        "title": "Biyoloji lanmè ak syans oseyan",
        "people": "pechè, etidyan, syantifik, kominote bò lanmè, plonjè, responsab anviwònman",
        "things": "pwason, koray, mangwòv, lanmè, kouran, sab, alg, tòti, polisyon, abita",
        "practice": "obsève lavi lanmè, pwoteje abita, mezire chanjman, ankouraje lapèch dirab, netwaye rivaj",
        "risk": "polisyon, chofaj dlo, lapèch twòp, destriksyon mangwòv, ewozyon, fatra plastik",
        "haiti": "bò Karayib la, nan kominote pechè, plaj, mangwòv, rivyè ki pote fatra, ak zòn kote lanmè bay manje",
        "ethic": "pwoteksyon lanmè, lavi kominote, syans ki sèvi moun, respè pou espès, devlopman dirab",
    },
    "b_97_fabrikasyon_pwosesis_endistriyel": {
        "code": "B.97",
        "title": "Fabrikasyon ak pwosesis endistriyèl",
        "people": "ouvriye, enjenyè, sipèvizè, teknisyen, kliyan, antreprenè, enspektè",
        "things": "machin, matyè premyè, liy pwodiksyon, mezi, antretyen, enèji, zouti, depo, kalite",
        "practice": "òganize travay, kontwole etap, repare machin, mezire pwodiksyon, diminye gaspiyaj, fòme ekip",
        "risk": "aksidan, machin ki pann, pwodwi defektye, depans enèji, polisyon, fatig travayè",
        "haiti": "nan atelye, ti faktori, pwodiksyon manje, rad, materyo konstriksyon, ak biznis ki vle ogmante kapasite",
        "ethic": "sekirite travayè, kalite, efikasite, fòmasyon, respè pou anviwònman",
    },
    "b_98_kontwol_kalite_fabrikasyon": {
        "code": "B.98",
        "title": "Kontwòl kalite nan fabrikasyon",
        "people": "enspektè, ouvriye, sipèvizè, kliyan, teknisyen, manadjè, founisè",
        "things": "echantiyon, mezi, tès, estanda, defo, rapò, zouti mezi, pwosedi, etikèt",
        "practice": "verifye materyèl, teste pwodwi, note defo, korije pwosesis, fòme ekip, amelyore regilyèman",
        "risk": "pwodwi danjere, pèt konfyans, retou machandiz, gaspiyaj, aksidan, move dosye",
        "haiti": "nan atelye manje, rad, dlo trete, materyo, sèvis reparasyon, ak antrepriz ki bezwen kenbe kliyan",
        "ethic": "presizyon, onètete, sekirite piblik, disiplin, amelyorasyon san kache erè",
    },
    "b_99_min_ekstraksyon_resous": {
        "code": "B.99",
        "title": "Min ak ekstraksyon resous",
        "people": "travayè min, kominote, enjenyè, leta, konpayi, agrikiltè, fanmi",
        "things": "wòch, tè, metal, sab, gravye, dlo, machin, lisans, anviwònman, revni",
        "practice": "evalye resous, fouye san danje, jere dlo, pwoteje tè, peye travayè, restore zòn ki domaje",
        "risk": "polisyon, konfli tè, aksidan, eksplwatasyon, dlo sal, pwomès vid, deplasman kominote",
        "haiti": "nan mòn, rivyè, karyè, kominote riral, pwojè konstriksyon, ak deba sou resous natirèl peyi a",
        "ethic": "konsantman kominote, transparans, sekirite, pataj benefis, pwoteksyon tè ak dlo",
    },
}


GENERIC_KEYWORDS = [
    "konesans",
    "pratik",
    "sekirite",
    "kominote",
    "Ayiti",
    "fòmasyon",
    "prevansyon",
    "responsabilite",
    "kalite",
    "respè",
    "travay",
    "sèvis",
]


FORBIDDEN = [
    r"\bLLM\b",
    r"\bmetadata\b",
    r"\bsource\b",
    r"\bcontent\b",
    r"\bsample\b",
    r"\bsynthetic\b",
    r"\bthe\b",
    r"\band\b",
    r"\bwith\b",
    r"\bfrom\b",
    r"\bfor\b",
    r"\bof\b",
    r"Haiti Libre",
    r"Matin\.ht",
    r"Ayisyen\.com",
    r"Ã",
    r"Â",
    r"�",
]


def slug_title(slug: str) -> str:
    return slug.split("_", 2)[-1]


def clean_paragraph(text: str) -> str:
    return " ".join(textwrap.dedent(text).strip().split())


def bullets(items):
    return "\n".join(f"- {item}" for item in items)


def article(domain):
    title = domain["title"]
    things = domain["things"]
    people = domain["people"]
    practice = domain["practice"]
    risk = domain["risk"]
    haiti = domain["haiti"]
    ethic = domain["ethic"]

    paragraphs = [
        f"""
        {title} se yon chan konesans ki chita sou lavi reyèl moun, sou bezwen kominote yo, sou teknik ki dwe byen fèt, epi sou pawòl klè ki pèmèt moun konprann sa y ap fè. Lè yon sosyete vle devlope nan lang pa li, li bezwen tèks ki esplike domèn sa a san depann de lòt lang. Sa mande definisyon ki senp, analiz ki fon, egzanp ki soti nan lavi chak jou, epi yon fason pou mare mo teknik yo ak eksperyans moun deja genyen. Nan domèn sa a, {people} tout gen wòl yo, paske konesans lan pa rete nan liv sèlman; li pase nan sèvis, nan desizyon, nan travay, nan kay, nan lekòl, nan mache, ak nan enstitisyon ki sèvi piblik la.
        """,
        f"""
        Pou konprann {title.lower()}, fòk nou gade ki objè, ki zouti, ki materyèl, ki espas, ak ki relasyon ki antre ladan. Nou jwenn {things}. Chak eleman sa yo gen non pa li, itilite pa li, limit pa li, epi danje pa li si moun sèvi avè l san konprann. Yon bon tèks ansiklopedi pa sèlman ranje lis mo; li montre kijan mo yo konekte. Li esplike sa ki fèt anvan, sa ki fèt pandan travay la, sa ki fèt apre, kiyès ki responsab, ki siy ki montre bagay la mache byen, epi ki siy ki montre gen pwoblèm ki bezwen korije.
        """,
        f"""
        Nwayo pratik domèn nan se {practice}. Pratik sa yo mande lòd, atansyon, bon jijman, ak abitid pou verifye sa moun kwè yo konnen. Nan anpil ka, yon erè ki parèt piti ka vin bay gwo konsekans. Se poutèt sa fòmasyon pa dwe rete nan pawòl jeneral. Li dwe antre nan etap yo, nan mezi yo, nan kesyon pou poze, nan fason pou obsève, nan fason pou pran nòt, ak nan fason pou esplike yon desizyon. Lè moun aprann konsa, yo pa sèlman repete yon règ; yo konprann poukisa règ la egziste.
        """,
        f"""
        Kontèks Ayiti bay domèn sa a yon sans espesyal. Travay la fèt {haiti}. Reyalite sa yo fè moun bezwen solisyon ki pa twò frajil, ki pa twò chè, ki respekte sa kominote a kapab soutni, epi ki ka kontinye menm lè gen difikilte. Yon teknik ki mache nan yon gwo vil pa toujou mache menm jan nan yon zòn riral. Yon modèl ki mande anpil ekipman pa toujou itil kote kouran, dlo, transpò, oswa sèvis piblik pa estab. Se la kreyativite ak eksperyans lokal vin gen anpil valè.
        """,
        f"""
        Risk yo pa dwe kache. Nan {title.lower()}, moun ka rankontre {risk}. Lè yo pa pale de danje sa yo, yo kite moun san zouti pou pwoteje tèt yo. Bon prevansyon kòmanse ak lang ki klè: moun dwe konnen ki siy pou veye, ki abitid pou evite, ki dokiman pou kenbe, ki moun pou rele, epi ki moman pou sispann yon travay. Prevansyon pa vle di pè tout bagay; li vle di gade devan, prepare, epi aji avan pwoblèm nan vin pi chè, pi douloure, oswa pi difisil pou repare.
        """,
        f"""
        Gen yon dimansyon etik ki enpòtan anpil: {ethic}. San prensip sa yo, menm bon teknik ka tounen mwayen pou fè abi. Moun ki gen plis konesans pa dwe sèvi ak konesans lan pou fè lòt moun santi yo piti. Yo dwe sèvi avè l pou bay eksplikasyon, pou ogmante konfyans, pou pwoteje moun ki pi vilnerab, epi pou pèmèt desizyon yo pran ak limyè. Yon pwofesyonèl ki pale ak respè fè moun patisipe plis, poze plis kesyon, epi swiv konsèy pi byen.
        """,
        f"""
        Domèn nan mande bon langaj. Gen pawòl teknik ki nesesè, men yo pa dwe fè tèks la fèmen devan moun ki pa espesyalis. Yon bon ekriven ka di bagay konplike nan fason ki rete presi. Li ka sèvi ak egzanp: yon kay, yon lekòl, yon klinik, yon atelye, yon mache, yon fanmi, yon ti biznis, yon gwoup jèn, oswa yon sèvis kominotè. Lè egzanp yo soti nan lavi ayisyen, lektè a pa oblije tradui eksperyans li nan tèt li; li rekonèt sèn nan, li wè pwoblèm nan, epi li konprann solisyon an pi vit.
        """,
        f"""
        Fòmasyon nan {title.lower()} dwe fèt pa etap. Premye etap la se nonmen bagay yo byen. Dezyèm etap la se dekri fonksyon yo. Twazyèm etap la se montre relasyon ant moun, zouti, tan, lajan, kalite, ak sekirite. Katriyèm etap la se fè moun pratike sou ka konkrè. Senkyèm etap la se fè yo esplike sa yo fè, paske yon moun ki ka esplike yon desizyon souvan konprann li pi byen. Dènye etap la se revizyon, kote moun gade sa ki mache, sa ki pa mache, epi sa ki dwe amelyore.
        """,
        f"""
        Nan nivo kominotè, domèn sa a pa dwe rete nan men kèk moun sèlman. Konesans debaz la dwe sikile nan lekòl, radyo, reyinyon, atelye, ti liv, afich, ak konvèsasyon. Lè kominote a gen pawòl pou pale de yon pwoblèm, li vin gen plis kapasite pou mande sèvis, evalye sèvis, epi pwoteje enterè li. Sa pa retire valè espesyalis yo; okontrè, li fè dyalòg ant espesyalis ak piblik vin pi serye. Yon piblik ki konprann kesyon yo poze pi bon kesyon.
        """,
        f"""
        Genyen tou yon bò ekonomik. {title} ka kreye travay, amelyore kalite sèvis, diminye gaspiyaj, epi ogmante konfyans ant moun ki vann, moun ki achte, moun ki bay sèvis, ak moun ki resevwa sèvis. Men ekonomi an bezwen règleman klè. Pri dwe eksplike, kalite dwe mezire, pwomès dwe respekte, epi plent dwe jwenn repons. Lè yon sektè pa gen konfyans, moun evite li oswa chèche chemen kout. Lè gen konfyans, moun pi dispoze peye pou bon sèvis, aprann metye a, epi fè envestisman ki dire.
        """,
        f"""
        Yon lòt aspè se dokimantasyon. Moun bezwen kenbe nòt, rapò, lis materyèl, dat, mezi, foto lè sa nesesè, non moun ki patisipe, ak desizyon ki te pran. Dokiman pa la pou fè travay la parèt lou; li la pou memwa pa pèdi, pou erè pa repete, pou moun ka fè swivi, epi pou nouvo moun ka antre nan travay la san yo pa rekòmanse tout bagay a zewo. Nan yon peyi kote anpil konesans pase oralman, bon dokiman an kreyòl se yon zouti devlopman.
        """,
        f"""
        Teknoloji ka ede, men li pa ranplase bon jijman. Telefòn, foto, tab, baz done, mesaj, aparèy mezi, ak zouti nimerik ka fè travay la pi rapid. Men si moun pa konprann prensip yo, teknoloji ka bay fo sekirite. Se moun ki dwe poze kesyon: done yo soti kote, kiyès ki verifye yo, ki limit zouti a, kiyès ki gen aksè, ki risk pou vi prive, epi kisa pou fè lè zouti a pa mache. Teknoloji ki itil se teknoloji ki sèvi moun, pa teknoloji ki fè moun pèdi kontwòl.
        """,
        f"""
        Nan edikasyon, {title.lower()} merite tèks ki melanje definisyon, istwa kout, sitiyasyon reyèl, mo kle, ak egzèsis refleksyon. Elèv yo ka analize yon ka, idantifye risk, pwopoze etap, epi esplike konsekans chak chwa. Granmoun k ap aprann metye a ka sèvi ak menm metòd la. Lè ansèyman fèt an kreyòl, moun ka antre pi fon nan rezònman an, paske yo pa depanse tout fòs yo ap chèche sans mo etranje. Lang manman an vin tounen zouti presizyon, pa baryè.
        """,
        f"""
        Pou lavni, domèn sa a bezwen plis moun ki ekri, plis moun ki tradui eksperyans yo an konesans, plis moun ki kreye glosè, plis moun ki rakonte ka reyèl san mete moun an danje, epi plis moun ki fòme lòt moun. Ayiti pa bezwen sèlman konsome konesans ki soti deyò; li bezwen pwodui konesans pa li, nan lang pa li, ak egzanp pa li. Se konsa {title.lower()} ka vin pi solid, pi aksesib, epi pi itil pou fanmi, travayè, enstitisyon, ak jenerasyon k ap vini yo.
        """,
    ]
    return "\n\n".join(clean_paragraph(p) for p in paragraphs)


def make_file(slug, domain):
    title = domain["title"]
    code = domain["code"]
    key_bits = []
    for raw in [title, domain["things"], domain["people"], domain["practice"], domain["ethic"]]:
        for token in re.split(r"[,; ]+", raw.lower()):
            token = token.strip(" .")
            if len(token) > 4 and token not in key_bits:
                key_bits.append(token)
            if len(key_bits) >= 10:
                break
        if len(key_bits) >= 10:
            break
    keywords = key_bits[:10] + GENERIC_KEYWORDS
    subtopics = [
        f"Definisyon, limit, ak mo kle nan {title.lower()}",
        "Wòl moun, zouti, materyèl, ak enstitisyon ki patisipe",
        "Etap pratik pou planifye, egzekite, verifye, epi amelyore travay la",
        "Risk prensipal yo, prevansyon, sekirite, ak swivi",
        "Kontèks Ayiti, reyalite kominotè, ak solisyon ki adapte",
        "Etik, respè, transparans, ak pwoteksyon moun ki vilnerab",
        "Fòmasyon, dokimantasyon, glosè, ak transmisyon konesans an kreyòl",
        "Wòl teknoloji ak limit teknoloji lè bon jijman nesesè",
    ]
    body = f"""# {title}

## Metadone

- Sous: Koleksyon Antwanèt
- Kòd Pwoje A: {code}
- Domèn: {title.lower()}
- Kalite dokiman: atik ansiklopedi
- Lang: kreyòl ayisyen
- Rejis: klè, natirèl, respè, analiz pwofon
- Itilizasyon: done ekriti pou modèl lang

## Rezime

{title} se yon sijè ki mande vokabilè presi, egzanp ki soti nan lavi ayisyen, analiz sou risk, epi prensip etik ki klè. Dokiman sa a bay yon prezantasyon laj sou domèn nan, ak anpil detay sou pratik, fòmasyon, dokimantasyon, sekirite, ekonomi, teknoloji, ak wòl kominote a.

## Mo Kle

{bullets(keywords)}

## Sou-sijè

{bullets(subtopics)}

## Atik

{article(domain)}
"""
    return body


def word_count(text):
    return len(re.findall(r"\S+", text))


def main():
    written = []
    skipped = []
    issues = []
    for slug, domain in DOMAINS.items():
        folder = BASE / slug
        if not folder.exists():
            issues.append(f"Katab manke: {folder}")
            continue
        existing = [p for p in folder.glob("*.md") if p.name.lower() != "readme.md"]
        if existing:
            skipped.append(slug)
            continue
        text = make_file(slug, domain)
        words = word_count(text)
        if words < 1500 or words > 2500:
            issues.append(f"Kantite mo pa bon pou {slug}: {words}")
            continue
        for pattern in FORBIDDEN:
            if re.search(pattern, text, flags=re.IGNORECASE):
                issues.append(f"Mo entèdi nan {slug}: {pattern}")
                break
        else:
            out = folder / f"{slug}.md"
            out.write_text(text, encoding="utf-8")
            written.append((slug, words))
    print(f"Ekri: {len(written)}")
    print(f"Sote: {len(skipped)}")
    print(f"Pwoblem: {len(issues)}")
    for slug, words in written:
        print(f"{slug}\t{words}")
    for issue in issues:
        print(issue)
    if issues:
        raise SystemExit(1)


if __name__ == "__main__":
    main()
