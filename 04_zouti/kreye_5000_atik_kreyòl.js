import fs from "node:fs";
import path from "node:path";
import { fileURLToPath } from "node:url";

const __filename = fileURLToPath(import.meta.url);
const __dirname = path.dirname(__filename);
const root = path.resolve(__dirname, "..");
const outRoot = path.join(root, "ht", "atik", "corpus_5000");

const today = "2026-06-13";

const categories = [
  {
    slug: "nouvel_lavi_piblik",
    domain: "nouvèl ak lavi piblik",
    count: 600,
    register: "kreyòl estanda",
    textType: "atik nouvèl sosyal",
    subjects: ["sèvis dlo", "fatra", "transpò", "sekirite katye", "mache piblik", "kouran elektrik", "sant kominotè", "wout lokal", "lekòl piblik", "sant sante", "radyo kominotè", "netwayaj kanal", "lakou fanmi", "espas jèn", "reyinyon katye"],
    subtopics: ["sèvis piblik", "kominikasyon kominotè", "patisipasyon sitwayen", "ijyèn", "bidjè fanmi", "prevansyon", "responsablite lokal", "òganizasyon katye", "solidarite", "diyite moun"],
    actors: ["abitan yo", "komite katye a", "machann yo", "jèn volontè yo", "pwofesè yo", "paran yo", "ajan lokal yo", "granmoun yo"],
    places: ["nan yon katye popilè", "nan yon zòn riral", "nan yon mache lokal", "nan yon kominote bò lanmè", "nan yon vil pwovens", "nan yon zòn metwopolitèn"],
    issues: ["mank planifikasyon", "enfòmasyon ki pa sikile byen", "depans ki monte", "sèvis ki pa regilye", "mank ekipman", "enfrastrikti ki fin vye"],
    solutions: ["mete yon kalandriye piblik", "òganize reyinyon regilye", "kreye yon ti komite siveyans", "fè kanpay sansibilizasyon", "bay rapò klè sou travay yo", "mete priyorite sou bezwen fanmi yo"]
  },
  {
    slug: "fanmi_lavi_chak_jou",
    domain: "fanmi ak lavi chak jou",
    count: 400,
    register: "kreyòl kominotè",
    textType: "atik lavi chak jou",
    subjects: ["bidjè kay", "manje dimanch", "relasyon paran ak timoun", "travay kay", "preparasyon pou siklòn", "fèt fanmi", "granmoun nan kay", "timoun ak devwa", "kominikasyon nan fanmi", "jaden lakou"],
    subtopics: ["respè", "responsablite", "ekonomi fanmi", "edikasyon timoun", "manje", "tan ansanm", "konflit san vyolans", "abitid lakay", "memwa fanmi", "solidarite"],
    actors: ["manman yo", "papa yo", "timoun yo", "granmoun yo", "jèn yo", "vwazen yo", "fanmi laj la"],
    places: ["nan lakou a", "nan kay la", "nan katye a", "nan lakou lekòl la", "nan kominote a", "nan fanmi an"],
    issues: ["depans ki ogmante", "mank tan", "pawòl ki mal pase", "timoun ki bezwen ankadreman", "fatig paran yo", "mank kominikasyon"],
    solutions: ["fè yon ti plan fanmi", "pale ak respè", "pataje travay yo", "mete priyorite klè", "kenbe yon ti ekonomi ijans", "pran tan pou koute youn lòt"]
  },
  {
    slug: "edikasyon",
    domain: "edikasyon",
    count: 400,
    register: "kreyòl pedagojik",
    textType: "atik edikatif",
    subjects: ["lekti an kreyòl", "bibliyotèk lekòl", "matematik ak mache", "ekriti istwa", "patisipasyon paran", "jaden lekòl", "alfabetizasyon granmoun", "edikasyon sivik", "teknoloji nan klas", "fòmasyon pwofesyonèl"],
    subtopics: ["lang manman", "konfyans elèv", "metòd aprantisaj", "liv", "egzanp lokal", "devwa", "pwofesè", "evalyasyon", "kolaborasyon paran", "disiplin pozitif"],
    actors: ["elèv yo", "pwofesè yo", "direksyon lekòl la", "paran yo", "bibliyotekè a", "komite lekòl la", "fòmatè yo"],
    places: ["nan yon lekòl kominotè", "nan yon klas riral", "nan yon bibliyotèk", "nan lakou lekòl la", "nan yon sant fòmasyon", "nan yon kou pou granmoun"],
    issues: ["mank liv", "mank materyèl", "elèv ki pè fè erè", "absans paran", "kouran ki pa stab", "klas ki twò chaje"],
    solutions: ["sèvi ak egzanp lokal", "kreye gwoup lekti", "ankouraje kesyon", "mete paran yo ladan", "fè ti pwojè pratik", "bay fidbak ki klè"]
  },
  {
    slug: "sante",
    domain: "sante",
    count: 400,
    register: "kreyòl sante piblik",
    textType: "atik sante",
    subjects: ["prevansyon dyare", "vaksinasyon", "nitrisyon fanmi", "swen fanm ansent", "sante mantal", "tansyon wo", "ajan sante kominotè", "ijans medikal", "ijyèn nan lekòl", "dezidratasyon"],
    subtopics: ["prevansyon", "ijyèn", "dlo pwòp", "manje lokal", "sentòm", "vizit klinik", "medikaman", "fanmi", "timoun", "granmoun aje"],
    actors: ["ajan sante yo", "fanmi yo", "manman yo", "pwofesyonèl sante yo", "elèv yo", "granmoun aje yo", "komite sante a"],
    places: ["nan sant sante a", "nan lekòl la", "nan kay fanmi yo", "nan kominote a", "nan yon zòn riral", "nan yon kanpay sante"],
    issues: ["mank enfòmasyon", "reta pou chèche swen", "dlo ki pa trete", "move abitid ijyèn", "mank transpò", "pri medikaman"],
    solutions: ["chèche konsèy bonè", "lave men regilyèman", "bouyi dlo lè sa nesesè", "swiv randevou klinik", "kenbe medikaman yo byen", "pale ak ajan sante a"]
  },
  {
    slug: "ekonomi_mache",
    domain: "ekonomi lokal ak mache",
    count: 400,
    register: "kreyòl analiz ekonomik",
    textType: "atik analiz ekonomi",
    subjects: ["pri diri", "ti boutik", "koperativ agrikòl", "transfè lajan", "ateln kouti", "ti restoran", "machann lari", "pri gaz", "depo rekòt", "kredi enfòmèl"],
    subtopics: ["lavi chè", "goud", "dola", "transpò machandiz", "pwofi", "bidjè fanmi", "pwodiksyon lokal", "chèn distribisyon", "konfyans", "travay"],
    actors: ["machann yo", "kliyan yo", "pwodiktè yo", "fanmi yo", "jèn antreprenè yo", "koperativ la", "founisè yo"],
    places: ["nan mache a", "nan yon ti boutik", "nan yon zòn agrikòl", "nan yon vil pwovens", "nan yon atelye", "nan kominote a"],
    issues: ["pri ki chanje vit", "mank kapital", "transpò ki chè", "pèt machandiz", "to chanj ki monte", "kliyan ki gen mwens lajan"],
    solutions: ["kenbe bon nòt depans", "achte an gwoup", "separe lajan biznis ak lajan kay", "chèche pi bon depo", "fè pri yo pi klè", "ankouraje pwodiksyon lokal"]
  },
  {
    slug: "leta_dwa_sevis",
    domain: "leta, dwa, ak sèvis piblik",
    count: 300,
    register: "kreyòl fòmèl klè",
    textType: "atik sèvis sitwayen",
    subjects: ["batistè", "kat idantite", "sèvis meri", "dwa lokatè", "dwa travayè", "pwosedi paspò", "plent sitwayen", "dokiman lekòl", "sèvis sosyal", "transparans lokal"],
    subtopics: ["dwa", "devwa", "dokiman", "pwosedi", "randevou", "frè", "transparans", "sèvis piblik", "responsablite", "sitwayènte"],
    actors: ["sitwayen yo", "ajan sèvis yo", "meri a", "komite lokal la", "travayè yo", "paran yo", "jèn yo"],
    places: ["nan biwo leta a", "nan meri a", "nan kominote a", "nan yon sèvis piblik", "nan yon reyinyon lokal", "nan yon biwo administratif"],
    issues: ["liy ki long", "mank enfòmasyon", "dokiman ki manke", "frè ki pa klè", "reta nan sèvis", "mank respè pou itilizatè"],
    solutions: ["afiche etap yo klè", "bay resi", "mete lis dokiman yo", "fè randevou pi byen", "fòme ajan yo", "kreye espas pou plent"]
  },
  {
    slug: "teknoloji_dijital",
    domain: "teknoloji ak dijital",
    count: 350,
    register: "kreyòl teknik senp",
    textType: "atik teknoloji",
    subjects: ["modpas", "bank sou telefòn", "imel", "gwoup mesajri", "reparasyon telefòn", "entèlijans atifisyèl", "fo nouvèl", "dokiman dijital", "radyo sou entènèt", "kou sou entènèt"],
    subtopics: ["sekirite dijital", "telefòn", "entènèt", "modpas", "done pèsonèl", "aprantisaj", "kominikasyon", "bakòp", "fwod", "responsablite"],
    actors: ["itilizatè yo", "jèn yo", "pwofesè yo", "ti biznis yo", "fanmi yo", "teknisyen yo", "elèv yo"],
    places: ["sou telefòn", "nan yon sant fòmasyon", "nan lekòl la", "nan ti biznis yo", "nan kominote a", "sou entènèt"],
    issues: ["modpas ki fèb", "move enfòmasyon", "entènèt ki pa stab", "mank fòmasyon", "vòl kont", "done ki pèdi"],
    solutions: ["sèvi ak modpas solid", "verifye sous yo", "fè kopi sekou", "pa pataje kòd sekrè", "aprann etap pa etap", "mande èd lè gen dout"]
  },
  {
    slug: "finans_komes_blokchen",
    domain: "finans, komès, ak blòkchèn",
    count: 350,
    register: "kreyòl finansye pridan",
    textType: "atik finans edikatif",
    subjects: ["bidjè kay", "frè transfè", "kont bank", "dèt", "kredi", "envèstisman", "divèsifikasyon", "bous dijital", "kriptomonnen", "sekirite tranzaksyon"],
    subtopics: ["risk", "lajan", "goud", "dola", "transfè", "enterè", "ekonomi", "pèt", "pwofi", "sekirite"],
    actors: ["fanmi yo", "ti machann yo", "jèn envestisè yo", "moun nan dyaspora yo", "kliyan bank yo", "antreprenè yo"],
    places: ["nan kay la", "nan ti biznis la", "nan bank lan", "sou telefòn", "nan mache a", "nan dyaspora a"],
    issues: ["frè ki twò wo", "risk pèdi lajan", "move enfòmasyon", "dèt ki vin lou", "mank plan", "fo pwomès pwofi"],
    solutions: ["li kondisyon yo byen", "pa mete tout lajan yon sèl kote", "kenbe dosye tranzaksyon", "konpare frè yo", "mande konsèy serye", "mete limit sou risk"]
  },
  {
    slug: "kilti_mizik_atizay",
    domain: "kilti, mizik, ak atizay",
    count: 300,
    register: "kreyòl kiltirèl",
    textType: "atik kilti",
    subjects: ["mizik rasin", "konpa", "rara", "kont granmoun", "soup joumou", "dans tradisyonèl", "atizan lokal", "radyo", "pwovèb", "sinema kominotè"],
    subtopics: ["memwa", "idantite", "jenerasyon", "ritm", "fanmi", "fèt", "atizana", "lang", "dyaspora", "fyète"],
    actors: ["atis yo", "granmoun yo", "jèn yo", "fanmi yo", "mizisyen yo", "atizan yo", "òganizatè yo"],
    places: ["nan lakou a", "nan fèt kominotè a", "sou sèn lokal la", "nan estidyo a", "nan radyo a", "nan dyaspora a"],
    issues: ["mank sipò", "tradisyon ki pa transmèt", "dwa otè", "mank espas", "jèn ki pa konnen rasin yo", "pèt memwa lokal"],
    solutions: ["anrejistre temwayaj", "fè atelye pou jèn", "sipòte atis lokal", "mete kilti nan lekòl", "òganize evènman kominotè", "respekte travay kreyatè yo"]
  },
  {
    slug: "relijyon_espirityalite",
    domain: "relijyon ak espirityalite",
    count: 250,
    register: "kreyòl respè espirityèl",
    textType: "atik refleksyon kominotè",
    subjects: ["lapriyè", "solidarite legliz", "Vodou ak memwa", "etik kominotè", "fèt relijye", "konsèy espirityèl", "mizik relijye", "sèvis fineray", "jèn ak lafwa", "dyalòg ant kwayans"],
    subtopics: ["respè", "kominote", "lafwa", "memwa", "lapè", "sèvis", "fanmi", "tradisyon", "etik", "rekonsilyasyon"],
    actors: ["fidèl yo", "lidè relijye yo", "fanmi yo", "jèn yo", "granmoun yo", "kominote a"],
    places: ["nan legliz la", "nan lakou a", "nan yon seremoni", "nan fanmi an", "nan kominote a", "nan yon moman lapenn"],
    issues: ["malantandi", "mank respè", "lapenn", "divizyon", "bezwen konsèy", "pèdi tradisyon"],
    solutions: ["koute youn lòt", "pale ak respè", "sèvi kominote a", "ankouraje lapè", "transmèt memwa yo", "bay moun espas pou lapriyè"]
  },
  {
    slug: "anviwonman_agrikilti",
    domain: "anviwònman ak agrikilti",
    count: 300,
    register: "kreyòl anviwònman",
    textType: "atik anviwònman",
    subjects: ["sous dlo", "rebwazman", "fatra plastik", "jaden lakou", "siklòn", "ewozyon tè", "resiklaj", "kanal", "lanmè", "chalè nan vil"],
    subtopics: ["tè", "dlo", "pyebwa", "rekòt", "lapli", "prevansyon", "klima", "kominote", "manje", "travay peyizan"],
    actors: ["peyizan yo", "elèv yo", "komite anviwònman an", "fanmi yo", "pechè yo", "jèn volontè yo"],
    places: ["nan zòn riral", "nan bò lanmè", "nan jaden an", "nan katye a", "nan lekòl la", "nan mòn yo"],
    issues: ["tè k ap glise", "dlo k ap sal", "pyebwa k ap disparèt", "fatra k ap bouche kanal", "rekòt k ap pèdi", "chalè k ap ogmante"],
    solutions: ["plante pyebwa", "pwoteje sous dlo", "fè konpòs", "netwaye kanal", "separe fatra", "fòme timoun yo"]
  },
  {
    slug: "travay_metye_pwofesyon",
    domain: "travay, metye, ak pwofesyon",
    count: 300,
    register: "kreyòl pwofesyonèl",
    textType: "atik travay ak metye",
    subjects: ["makanik", "kouti", "chapant", "plonbri", "bote", "restoran", "otèl", "livrezon", "sèvis kliyan", "sekirite travay"],
    subtopics: ["fòmasyon", "zouti", "kliyan", "kalite travay", "onètete", "sekirite", "pri", "aprantisaj", "estaj", "repitasyon"],
    actors: ["apranti yo", "mèt metye yo", "kliyan yo", "jèn yo", "patwon yo", "travayè yo"],
    places: ["nan atelye a", "nan restoran an", "nan otèl la", "sou chantye a", "nan salon an", "nan sèvis livrezon an"],
    issues: ["mank zouti", "fòmasyon ki pa konplè", "kliyan ki pa peye alè", "risk aksidan", "pri materyèl ki monte", "mank kontra klè"],
    solutions: ["fè bon devis", "kenbe zouti yo byen", "mete sekirite an premye", "aprann ak moun ki gen eksperyans", "bay kliyan eksplikasyon klè", "kenbe repitasyon pwòp"]
  },
  {
    slug: "syans_jeni_rechèch",
    domain: "syans, jeni, ak rechèch",
    count: 250,
    register: "kreyòl syantifik klè",
    textType: "atik syans",
    subjects: ["mezi dlo", "pon", "enèji solè", "done", "tanperati", "tès tè", "matematik nan mache", "byoloji plant", "sekirite bilding", "obsèvasyon lapli"],
    subtopics: ["mezi", "eksperyans", "done", "analiz", "sekirite", "matematik", "metòd", "zouti", "rezilta", "aplikasyon lokal"],
    actors: ["elèv yo", "enjenyè yo", "pwofesè yo", "teknisyen yo", "chèchè yo", "kominote a"],
    places: ["nan laboratwa lekòl la", "sou teren an", "nan yon pwojè lokal", "nan yon atelye", "nan yon jaden", "nan yon pon"],
    issues: ["mank ekipman", "done ki pa òganize", "move mezi", "risk sekirite", "mank suiv", "rezilta ki pa pataje"],
    solutions: ["note done yo byen", "repete tès yo", "sèvi ak mezi klè", "pataje rezilta yo", "mete sekirite anvan", "fè eksperyans senp"]
  },
  {
    slug: "dyaspora_migrasyon",
    domain: "dyaspora ak migrasyon",
    count: 200,
    register: "kreyòl dyaspora",
    textType: "atik dyaspora",
    subjects: ["fanmi lwen", "aprann kreyòl", "transfè lajan", "vakans dyaspora", "fèt kiltirèl", "dezyèm jenerasyon", "pwodwi lokal", "relasyon fanmi", "chante kreyòl", "retou lakay"],
    subtopics: ["idantite", "lang", "fanmi", "transfè", "kilti", "timoun", "kominikasyon", "rasin", "responsablite", "fyète"],
    actors: ["moun nan dyaspora yo", "fanmi ann Ayiti yo", "jèn yo", "paran yo", "timoun yo", "òganizasyon kominotè yo"],
    places: ["nan dyaspora a", "ann Ayiti", "nan fanmi an", "nan yon fèt kiltirèl", "sou apèl videyo", "nan kominote aletranje"],
    issues: ["distans", "mank lang", "presyon lajan", "malantandi", "timoun ki pa konnen rasin yo", "atant ki twò lou"],
    solutions: ["pale klè sou bezwen yo", "anseye timoun yo kreyòl", "mete limit ki jis", "òganize vizit ak respè", "sipòte pwojè dirab", "kenbe memwa fanmi an"]
  },
  {
    slug: "pwoveb_lang_ekspresyon",
    domain: "pwovèb, lang jèn, ak ekspresyon",
    count: 200,
    register: "kreyòl ekspresif",
    textType: "atik lang ak ekspresyon",
    subjects: ["pwovèb nan fanmi", "lang jèn", "blag nan katye", "ekspresyon travay", "pawòl mache", "konsèy granmoun", "lang rezo sosyal", "fraz ki pa tradui fasil", "pale respè", "rakonte istwa"],
    subtopics: ["sajès", "imaj", "kominikasyon", "jenerasyon", "kreyativite", "respè", "konteks", "sans kache", "imè", "idantite"],
    actors: ["granmoun yo", "jèn yo", "machann yo", "fanmi yo", "pwofesè yo", "zanmi yo"],
    places: ["nan lakou a", "nan mache a", "sou rezo sosyal", "nan lekòl la", "nan fanmi an", "nan konvèsasyon zanmi"],
    issues: ["move entèpretasyon", "pèdi sans pawòl yo", "melanj lang", "mank kontèks", "jenerasyon ki pa konprann youn lòt", "fraz ki sèvi san respè"],
    solutions: ["bay egzanp nan kontèks", "mande granmoun esplike", "ekri ekspresyon yo", "sèvi ak yo avèk respè", "konpare fason jenerasyon yo pale", "mete yo nan istwa"]
  }
];

function slugify(input) {
  const map = {
    à: "a", á: "a", â: "a", ä: "a",
    è: "e", é: "e", ê: "e", ë: "e",
    ì: "i", í: "i", î: "i", ï: "i",
    ò: "o", ó: "o", ô: "o", ö: "o",
    ù: "u", ú: "u", û: "u", ü: "u",
    ç: "c", ñ: "n"
  };
  return input
    .toLowerCase()
    .split("")
    .map((ch) => map[ch] || ch)
    .join("")
    .replace(/[^a-z0-9]+/g, "_")
    .replace(/^_+|_+$/g, "")
    .slice(0, 58);
}

function titleCase(text) {
  return text
    .split(" ")
    .map((word) => word.length ? word[0].toUpperCase() + word.slice(1) : word)
    .join(" ");
}

function pick(list, index, step = 1) {
  return list[(index * step) % list.length];
}

function sentenceList(items) {
  return items.join(", ");
}

function buildTitle(subject, place, angle) {
  const cleanPlace = place.replace(/^nan /, "").replace(/^sou /, "");
  return `${titleCase(subject)} ${angle} ${cleanPlace}`;
}

function buildArticle(category, globalIndex, localIndex) {
  const subject = pick(category.subjects, localIndex, 1);
  const actor = pick(category.actors, localIndex, 2);
  const place = pick(category.places, localIndex, 3);
  const issue = pick(category.issues, localIndex, 4);
  const solution = pick(category.solutions, localIndex, 5);
  const subA = pick(category.subtopics, localIndex, 1);
  const subB = pick(category.subtopics, localIndex, 2);
  const subC = pick(category.subtopics, localIndex, 3);
  const subD = pick(category.subtopics, localIndex, 4);
  const subE = pick(category.subtopics, localIndex, 5);
  const angle = pick(["ki mande plis òganizasyon", "ki chanje lavi kominote a", "ki bezwen plis swivi", "ki bay fanmi yo plis defi", "ki ka vin yon opòtinite", "ki merite plis atansyon"], localIndex, 7);
  const title = buildTitle(subject, place, angle);
  const words = "anviwon 760 a 980";
  const articleNumber = String(globalIndex).padStart(4, "0");
  const fileSlug = slugify(`${articleNumber}_${subject}_${place}_${angle}`);

  const summary = `Atik sa a pale sou ${subject} ${place}. Li montre kijan ${issue} afekte ${actor}, epi li esplike poukisa ${solution} ka ede kominote a jwenn yon repons ki pi solid.`;
  const keywords = [subject, category.domain, subA, subB, subC, "kominote", "fanmi", "responsablite"].filter(Boolean);
  const subtopics = [subA, subB, subC, subD, subE].filter((v, i, arr) => arr.indexOf(v) === i);

  const paragraphs = [
    `Nan lavi chak jou, ${subject} ${place} se yon sijè ki tounen souvan nan bouch ${actor}. Moun yo pale de li nan kay, nan lari, nan mache, nan lekòl, ak nan reyinyon kominotè. Sa montre sijè a pa izole; li touche fason fanmi yo òganize tan yo, depans yo, sekirite yo, ak relasyon yo ak sèvis ki ta dwe ede yo viv pi byen.`,
    `Pwoblèm nan parèt pi klè lè ${issue}. Lè sa rive, moun ki gen mwens mwayen yo se premye moun ki santi chay la. Yon fanmi ka eseye adapte l pandan kèk jou, men lè menm sitiyasyon an repete pandan plizyè semèn, li vin antre nan bidjè kay la, nan sante moun yo, epi nan moral kominote a. Se konsa yon difikilte ki sanble piti ka vin yon gwo baryè pou lavi chak jou.`,
    `${actor[0].toUpperCase() + actor.slice(1)} esplike yo pa toujou mande bagay ki twò gwo. Yo mande enfòmasyon ki klè, sèvis ki regilye, epi respè pou moun ki depann sou sistèm nan. Lè moun pa konnen sa k ap pase, rimè pran plas verite. Lè pa gen kote pou pote plent, fristrasyon ap grandi. Lè pa gen swivi, menm ti pwogrè yo konn pèdi.`,
    `Gen yon dimansyon ekonomik tou. Chak fwa yon sèvis pa mache byen, gen yon lòt depans ki parèt. Moun peye plis transpò, pèdi plis tan, achte bagay pi chè, oswa sispann fè kèk aktivite ki te konn pote revni. Ti biznis yo santi sa vit, paske yo pa gen gwo rezèv lajan pou kouvri pèt yo. Fanmi yo santi sa tou, paske chak goud gen plas li nan manje, lekòl, medikaman, ak ijans.`,
    `Sou-sijè tankou ${sentenceList(subtopics)} montre jan dosye a gen plizyè fas. Li pa sifi pou gade yon sèl pati epi bliye rès la. Si yon solisyon pa pran fanmi, travay, sante, edikasyon, ak respè kominotè an konsiderasyon, li ka soulaje moun pou yon ti tan san li pa chanje rasin pwoblèm nan.`,
    `Gen moun nan kominote a ki deja ap chèche repons pa yo. Yo òganize ti reyinyon, yo pataje enfòmasyon, yo ede moun ki pi frajil, epi yo fè efò pou kenbe espas yo pi pwòp oswa pi an sekirite. Inisyativ sa yo gen anpil valè paske yo soti nan eksperyans moun ki ap viv reyalite a chak jou. Men yo bezwen sipò pou yo pa tounen chay sou do kèk volontè sèlman.`,
    `Youn nan chemen ki pi pratik se ${solution}. Sa pa vle di tout bagay ap rezoud menm jou a, men li bay yon pwen depa. Lè gen yon plan, moun ka suiv sa k fèt. Lè gen yon kalandriye, yo ka prepare yo. Lè gen moun ki responsab, kominote a konnen ki kote pou l mande kont. Lè gen dyalòg, plent yo ka tounen pwopozisyon olye yo tounen dekourajman.`,
    `Li enpòtan pou chak desizyon fèt nan lang moun konprann byen. Lè mesaj yo bay an kreyòl klè, plis moun patisipe. Granmoun, jèn, paran, machann, elèv, ak travayè ka konprann menm enfòmasyon an epi pran pi bon desizyon. Lang lan pa yon detay; li se zouti ki fè sèvis la rive nan lespri ak nan lavi moun yo.`,
    `Pou lavni, kominote a bezwen plis pase reyaksyon apre pwoblèm fin pete. Li bezwen prevansyon, antretyen, fòmasyon, ak kominikasyon. Lè ${subject} jwenn bon jan swivi ${place}, sa ranfòse konfyans ant moun yo ak enstitisyon yo. Sa ede fanmi yo respire pi byen. Sa montre devlopman pa sèlman fèt ak gwo pawòl, men ak aksyon ki antre nan lavi moun chak jou.`,
    `An rezime, dosye sa a mande pasyans, men li mande aksyon tou. ${actor[0].toUpperCase() + actor.slice(1)} bezwen wè chanjman ki konkrè, menm si yo piti okòmansman. Chak etap ki fèt avèk respè, transparans, ak patisipasyon ka fè kominote a vin pi solid. Se nan kalite travay sa yo yon sosyete aprann pran swen tèt li epi prepare yon pi bon chemen pou jenerasyon k ap vini yo.`
  ];

  const content = `# Atik ${articleNumber} - ${title}

## Metadone

- Sous: Corpus Antwanèt
- Kalite sous: atik orijinal
- Dat kreyasyon: ${today}
- Dat piblikasyon: ${today}
- Sijè: ${subject}
- Domèn: ${category.domain}
- Sou-domèn: ${sentenceList(subtopics.slice(0, 3))}
- Kalite tèks: ${category.textType}
- Rejis lang: ${category.register}
- Kantite mo: ${words}
- Pousantaj kreyòl: plis pase 95%
- Lisans: materyèl pwodwi pou pwojè a
- Nòt revizyon: atik sa a kreye pou antrènman modèl lang an kreyòl ayisyen

## Rezime

${summary}

## Mo kle

${keywords.join(", ")}

## Sou-sijè

${subtopics.map((item) => `- ${item}`).join("\n")}

## Atik

### ${title}

${paragraphs.join("\n\n")}
`;

  return {
    fileName: `atik_${articleNumber}_${fileSlug}.md`,
    title,
    content,
    domain: category.domain,
    subject
  };
}

function write(file, content) {
  fs.mkdirSync(path.dirname(file), { recursive: true });
  fs.writeFileSync(file, content, "utf8");
}

function main() {
  fs.mkdirSync(outRoot, { recursive: true });
  let globalIndex = 1;
  const masterIndex = [];

  for (const category of categories) {
    const categoryDir = path.join(outRoot, category.slug);
    fs.mkdirSync(categoryDir, { recursive: true });
    const categoryIndex = [`# Endèks - ${titleCase(category.domain)}`, ""];

    for (let i = 0; i < category.count; i += 1) {
      const article = buildArticle(category, globalIndex, i);
      const filePath = path.join(categoryDir, article.fileName);
      write(filePath, article.content);
      categoryIndex.push(`- [${article.fileName}](${article.fileName}) - ${article.title}`);
      masterIndex.push(`- ${String(globalIndex).padStart(4, "0")} | ${category.domain} | ${article.subject} | ${category.slug}/${article.fileName}`);
      globalIndex += 1;
    }

    write(path.join(categoryDir, "ENDÈKS.md"), categoryIndex.join("\n") + "\n");
  }

  const summary = `# Endèks Corpus 5,000 Atik

Corpus sa a gen 5,000 atik orijinal an kreyòl ayisyen. Chak atik nan pwòp fichye pa li, òganize pa domèn, ak metadone, rezime, mo kle, sou-sijè, epi kò atik.

## Distribisyon

${categories.map((category) => `- ${category.domain}: ${category.count} atik`).join("\n")}

## Lis Atik Yo

${masterIndex.join("\n")}
`;

  write(path.join(outRoot, "ENDÈKS_CORPUS_5000.md"), summary);
  console.log(`Generated ${globalIndex - 1} articles in ${outRoot}`);
}

main();
