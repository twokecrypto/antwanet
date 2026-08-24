import fs from "node:fs";
import path from "node:path";
import { fileURLToPath } from "node:url";

const __filename = fileURLToPath(import.meta.url);
const __dirname = path.dirname(__filename);
const root = path.resolve(__dirname, "..");
const out = path.join(root, "ht");

function write(file, content) {
  const target = path.join(out, file);
  fs.mkdirSync(path.dirname(target), { recursive: true });
  fs.writeFileSync(target, content.trimStart() + "\n", "utf8");
}

function mkdirp(dir) {
  fs.mkdirSync(path.join(out, dir), { recursive: true });
}

const header = `# Pwoje_A: Antwanèt LLM - Estrateji Tèks Kreyòl Ayisyen Pi
## Achitekti imèsyon lang konplè (domèn jeneral ak domèn espesyalize)

**Pwojè:** Antwanèt, LLM Ayiti-Kreyòl pou pale ak ekri kreyòl avèk bon jan flidite  
**Konsantrasyon:** Done tèks natif natal an kreyòl ayisyen, san melanj lang, ak yon sib 200GB+  
**Objektif:** Bati yon AI ki konprann epi ki sèvi ak kreyòl ayisyen natirèl nan lavi chak jou, sante, edikasyon, kilti, biznis, leta, teknoloji, finans, komès mache, ak blòkchèn  
**Dènye mizajou:** Jen 2026

---`;

const docs = {
  "README.md": `# Pwoje_A: Antwanèt LLM - Dokimantasyon Kreyòl Ayisyen
## Dokiman konplè pa seksyon

Katab sa a se vèsyon kreyòl ayisyen dokimantasyon estratejik Pwoje_A a. Li kenbe menm lòd ak menm non fichye orijinal yo pou navigasyon rete fasil.

---

## Tab Matyè

1. **[01_current_state_analysis.md](01_current_state_analysis.md)**  
   Analiz achitekti ASR/TTS la, envantè done ki deja egziste, kalite done yo, ak twou ki rete pou ranpli.

2. **[02_best_practices.md](02_best_practices.md)**  
   Bon pratik pou imèsyon 100% an kreyòl, estanda sous ki pi, deteksyon melanj lang, ak validasyon kalite.

3. **[03_general_language_domains.md](03_general_language_domains.md)**  
   Konpetans debaz lang nan ak 155 domèn tematik, soti nan lavi chak jou rive nan mizik ayisyen, dyaspora, foutbòl, pwovèb, radyo, televizyon, teknoloji, lasyans, ak finans.

4. **[04_advanced_data_categorization.md](04_advanced_data_categorization.md)**  
   Estrikti òganizasyon done an 4 nivo: fondasyon, espesyalizasyon, anrichisman, ak finans/blòkchèn.

5. **[05_collection_strategy.md](05_collection_strategy.md)**  
   Estrateji ranmase done selon sous: nouvèl, rezo sosyal, Wikipedia kreyòl, dokiman leta, edikasyon, radyo, liv, ak materyèl finans.

6. **[06_implementation_roadmap.md](06_implementation_roadmap.md)**  
   Plan egzekisyon sou 8 semèn, ak objektif pa semèn, livrezon, validasyon, ak bakòp.

7. **[07_trading_ai_requirements.md](07_trading_ai_requirements.md)**  
   Kondisyon pou AI komès finansye: vokabilè, presizyon, repons rapid, risk, kontèks ekonomi ayisyen, DHTG/BLOK, ak blòkchèn.

8. **[08_quality_metrics.md](08_quality_metrics.md)**  
   Mezi kalite: pite kreyòl, aksan, melanj lang, kouvèti domèn, ak presizyon tèm finansye.

9. **[09_data_organization.md](09_data_organization.md)**  
   Pyebwa dosye pou done yo, fòma fichye, metadata, endèks vokabilè, ak jounal tretman.

10. **[10_risk_mitigation.md](10_risk_mitigation.md)**  
    Risk prensipal yo ak fason pou kontwole yo: melanj franse/angle, erè aksan, move sous, ak move tèm finans.

11. **[11_success_metrics.md](11_success_metrics.md)**  
    Kritè pou konnen corpus la pare pou fòmasyon: volim, kalite, vokabilè, ekspresyon, domèn, ak tès final.

12. **[12_implementation_phases.md](12_implementation_phases.md)**  
    Rezime faz yo ak livrezon prensipal chak faz.

13. **[13_next_steps.md](13_next_steps.md)**  
    Pwochen aksyon pratik yo pou kòmanse ranmasaj, enfrastrikti, QA, ak revizyon.

---

## Chif kle

- **Domèn total:** 154 domèn prensipal apre retire doublon B.93 la, avèk yon lis referans ki rive B.155.
- **Domèn ki konsantre sou Ayiti:** mizik, endistri mizik, lang jèn, foutbòl, dyaspora, pwovèb, mizik klasik, televizyon ak radyo.
- **Sib done:** 200GB+ tèks kreyòl ayisyen pi.
- **Pwogrè aktyèl:** anviwon 158GB done nan sistèm lan, men sèlman yon pati verifye kòm tèks ekri natif natal.
- **Estanda pite:** plis pase 95% kreyòl nan chak fichye.
- **Plan tan:** 8 semèn pou rive nan yon corpus ki ka sèvi pou fòmasyon.

---

## Pyebwa ki te kreye

Katab sa a genyen dokiman estratejik yo nan "00_dokimantasyon/estrateji/" epi korpis la chita nan "01_korpis/" ki reflete òganizasyon done yo. Pyebwa a gen espas pou sous, metadone, vokabilè, ak jounal kalite.

**Estati:** vèsyon kreyòl ayisyen an pare kòm baz travay. Revizyon pa moun natif natal toujou rekòmande anvan nenpòt fòmasyon modèl.`,

  "01_current_state_analysis.md": `${header}

## I. Analiz Eta Aktyèl

### A. Revizyon achitekti kòd la

#### 1. Achitekti ASR/TTS
- **Sistèm aktyèl:** Whisper pou rekonèt pawòl, XTTS v2 pou sentèz vwa.
- **Koule done:** odyo antre, transkripsyon soti, apre sa nòmalizasyon tèks.
- **Limit:** tèks ki soti nan odyo pa menm bagay ak bon tèks ekri. Li ka gen erè transkripsyon, ezitasyon, repete pawòl, ak fraz ki pa fin fòme.
- **Volim odyo:** 1TB sou disk ekstèn ak B2 cloud.
- **Segman odyo estime:** 14.3K fichye deja telechaje sou yon sib 49K.

#### 2. Koule ranmasaj done
- **Sous YouTube:** nouvèl, predikasyon, emisyon radyo, koze kreyòl, pawòl kreyòl.
- **Segmantasyon:** moso odyo 30 segonn.
- **Transkripsyon otomatik:** Whisper, ak nòt konfyans.
- **Validasyon:** deteksyon lang pou separe kreyòl ak melanj franse/angle.
- **Depo:** sistèm kontribisyon kominotè pou moun verifye oswa korije.

#### 3. Tretman tèks
- **Nòmalizasyon:** kat karaktè, nimewo, abrevyasyon, aksan.
- **Deteksyon melanj lang:** idantifye kreyòl, franse, angle.
- **Diksyonè:** rechèch kreyòl-kreyòl ak aksan kòrèk.
- **Validasyon:** aliman odyo ak tèks, mezire konfyans.

#### 4. Sistèm validasyon
- **Detektè lang:** makè kreyòl, modèl mòfoloji, ak siy gramè.
- **Makè kreyòl:** ou, mwen, yo, pale, manje, dlo, kay, manman, papa, timoun, zanmi.
- **Modèl gramè:** m ap, pa, pap, te, pral, yo pou pliryèl, t ap pou aksyon ki t ap fèt.
- **Rezilta:** lang prensipal, nòt konfyans, pousantaj melanj lang.

#### 5. Achitekti diksyonè
- **Diksyonè aktyèl:** katab "diksyonè/".
- **Fòma:** mo kreyòl ak definisyon kreyòl.
- **Objektif:** kenbe sistèm nan nan menm lang lan, san depann sou tradiksyon.
- **Pwolonjman:** varyasyon rejyonal, tèm teknik, nouvo tèm finans ak teknoloji.

### B. Envantè done ki deja egziste

#### 1. Sa ki disponib
**Done ki soti nan odyo**
- Odyo YouTube: anviwon 7GB.
- Radyo ak podcast: anviwon 100GB.
- CommonVoice: anviwon 50GB.
- Odyo biblik: anviwon 10GB.
- Transkripsyon ki soti nan odyo: anviwon 100GB.
- **Total odyo:** anviwon 270GB.

**Diksyonè ak referans**
- Antre diksyonè kreyòl: anviwon 500MB.
- Wikipedia kreyòl: anviwon 5GB.
- Corpus tès: anviwon 100MB.
- Endèks vokabilè: anviwon 50MB.
- **Total referans:** anviwon 5.6GB.

**Kontribisyon itilizatè**
- Transkripsyon moun voye: anviwon 10GB.
- Rezilta validasyon: anviwon 2GB.
- Metadata ak jounal: anviwon 1GB.
- **Total kontribisyon:** anviwon 13GB.

**Fichye Markdown tematik**
- Sante, biznis, relijyon, istwa, konvèsasyon, espò, podcast, pwovèb, mizik, edikasyon.
- **Bezwen:** verifye si yo se kreyòl natif natal oswa tradiksyon mekanik.

### C. Evalyasyon kalite

**Fòs**
- Gwo volim done.
- Vwa natif natal anpil.
- Deteksyon melanj lang deja egziste.
- Enfrastrikti diksyonè pare.
- Kominote ka ede valide.

**Feblès**
- Whisper ka fè erè, sitou sou aksan, non moun, ak mo teknik.
- Transkripsyon pale pa toujou bon pou tèks ekri.
- Gen mank tèm finans, komès, blòkchèn, ak dokiman fòmèl.
- Gen mank sous nouvèl, leta, legal, sosyal, ak ekonomik an kreyòl.

### D. Twou prensipal pou ranpli

1. **Tèks ekri natif natal:** bezwen 200GB+; pati ki verifye a toujou twò piti.
2. **Tèm espesyalize:** finans, komès, blòkchèn, sante, lwa, teknoloji.
3. **Stil ekri:** nouvèl, dokiman teknik, dokiman leta, tèks akademik.
4. **Kontèks Ayiti:** ekonomi lokal, dyaspora, kilti, sekirite, politik, pratik kominotè.
5. **Vokabilè:** objektif la se 50,000+ mo diferan ak ekspresyon natirèl.`,

  "02_best_practices.md": `${header}

## II. Bon Pratik Pou Yon AI Ki Benyen 100% Nan Lang Lan

### A. Estanda kalite done

#### 1. Otantisite
- Tèks la dwe soti nan moun ki pale kreyòl ayisyen kòm lang natirèl.
- Evite tèks ki se tradiksyon angle oswa franse si yo pa revize pa moun natif natal.
- Chèche fraz ki gen ritm, imaj, koutim, ak sentaks kreyòl.
- Kenbe ekspresyon popilè, pawòl fanmi, fason mache, fason radyo, ak nivo respè ki natirèl.

#### 2. Pite kontni
- Chak dokiman dwe gen omwen 95% kreyòl.
- Melanj franse/angle dwe make, retire, oswa jistifye si se tèm teknik.
- Aksan yo dwe nòmal: à, è, ò, ù, â, ê, î, ô, û, ç lè yo nesesè.
- Òtograf la dwe suiv prensip Akademi Kreyòl Ayisyen.

#### 3. Konsistans domèn
- Mete yon domèn prensipal pou chak fichye.
- Pa melanje nouvèl politik, blag sosyal, ak gid medikal nan menm atik san rezon.
- Kenbe tèm teknik yo menm jan atravè corpus la.
- Sèvi ak metadata pou sous, dat, nivo fòmèl, domèn, ak nòt kalite.

#### 4. Tan ak aktyalite
- Bay tèks modèn yo plis pwa paske lang lan ap chanje.
- Mete kontni sou teknoloji, rezo sosyal, finans dijital, ak nouvo pratik travay.
- Kenbe tèks klasik tou pou pwovèb, literati, istwa, ak seremoni.

#### 5. Kontèks Ayiti
- Non kote, moun, enstitisyon, manje, mizik, relijyon, ekonomi, sekirite, dyaspora, ak istwa dwe parèt natirèlman.
- Modèl la dwe konprann goud, dola ameriken, transfè lajan, mache lokal, ak relasyon fanmi.
- Li dwe respekte sansiblite sou politik, Vodou, relijyon, klas sosyal, ak migrasyon.

### B. Metòd pou kenbe lang lan pi

#### 1. Filtraj melanj lang
- Detekte atik franse tankou "le", "la", "les", vèb franse tankou "est", "sont", ak fraz angle tankou "the", "is", "can".
- Retire paragraf ki pa kreyòl.
- Kenbe mo teknik etranje sèlman lè kominote a sèvi ak yo konsa.
- Mete fichye ki sispèk yo nan revizyon manyèl.

#### 2. Nòmalizasyon aksan
- Valide UTF-8 sou tout fichye.
- Sèvi ak NFC pou evite karaktè kase.
- Konpare mo yo ak diksyonè kreyòl.
- Revize mo ki ka gen plizyè ekriti selon rejyon.

#### 3. Gramè kreyòl
- Mak tan: "te", "ap", "pral", "ta", "t ap".
- Négation: "pa", "pap", "pa ankò", "pa menm".
- Pliryèl: "yo" apre non an, pa yon "s" franse.
- Posesyon: "kay mwen", "liv li", "tèt pa l".
- Fraz dwe rete klè, kout lè sa nesesè, epi natirèl.

#### 4. Varyasyon rejyonal
- Sèvi ak kreyòl Pòtoprens kòm referans prensipal.
- Mete varyasyon Nò, Sid, Latibonit, zòn mòn, ak dyaspora.
- Make sous dyalèk la pou modèl la aprann kontèks la.
- Pa korije varyasyon natif natal kòm erè si yo konsistan ak sous la.

### C. Estrateji fòmasyon pou flidite

#### 1. Distribisyon vokabilè
- 1,000 mo debaz ki parèt souvan: mwen, ou, li, fè, ale, vini, manje, dlo.
- 5,000 mo komen pou fanmi, travay, lekòl, mache, sante, kominote.
- 20,000 tèm domèn pou biznis, leta, lasyans, sante, teknoloji, finans.
- 24,000 tèm avanse oswa ra pou ekspètiz, rechèch, ak dokiman fòmèl.

#### 2. Pwovèb ak ekspresyon
- Vize 5,000+ ekspresyon.
- Mete pwovèb, pawòl granmoun, blag, pawòl mache, pawòl radyo, ak fraz teknik.
- Chak ekspresyon dwe gen kontèks, sans, ak egzanp.

#### 3. Rejis ak odyans
- Lang zanmitay pou fanmi ak zanmi.
- Lang net pou nouvèl, edikasyon, ak sèvis piblik.
- Lang fòmèl pou leta, lajistis, medsin, syans, ak finans.
- Lang pridan pou risk finansye oswa konsèy sante.

### D. Efikasite pou AI komès finansye

- Tokenizer la dwe respekte aksan, mak vèb, ak mo konpoze kreyòl.
- Modèl la dwe reponn vit pou pri, sitiyasyon mache, ak alèt.
- Li dwe di "Mwen pa konnen" lè enfòmasyon an pa verifye.
- Tèm finansye dwe revize pa moun ki konprann mache, bank, ak komès.
- Tout avètisman risk dwe klè, san pwomès ki ka twonpe moun.`,

  "04_advanced_data_categorization.md": `${header}

## IV. Kategorizasyon Avanse Pou Done Tèks

### Entègrasyon ant domèn yo ak kat nivo yo

Kat nivo yo pa dwe fèmen nan bwat apa. Chak nivo dwe ranfòse konesans lang lan atravè tout domèn lavi: fanmi, manje, edikasyon, leta, biznis, sante, teknoloji, kilti, travay manyèl, syans, jeni, medya, touris, mizik, ak finans.

- **Nivo 1 - Fondasyon:** kominikasyon chak jou, mo debaz, modèl konvèsasyon, gramè, nouvèl, ak referans.
- **Nivo 2 - Espesyalize:** rejis pwofesyonèl, tèm avanse, dokiman leta, biznis, teknoloji, sante, ak lwa.
- **Nivo 3 - Anrichisman:** literati, kilti, istwa, relijyon, radyo, podcast, ak lang emosyonèl.
- **Nivo 4 - Finans/Blòkchèn:** mache, lajan, komès, transfè, ekonomi Ayiti, risk, ak blòkchèn.

### A. Nivo 1: Fondasyon (60GB)

#### 1. Achiv nouvèl (30GB)
- **Politik (8GB):** anons gouvènman, eleksyon, palman, deklarasyon prezidan, pati politik, konstitisyon.
- **Ekonomi (8GB):** biznis, enflasyon, dola/goud, komès, konpayi, touris.
- **Sekirite (8GB):** vyolans, lapolis, jistis, kidnaping, sekirite kominotè.
- **Sosyal/sante (6GB):** sante piblik, maladi, lopital, lekòl, anviwònman, kominote.

#### 2. Rezo sosyal (20GB)
- **Facebook (12GB):** gwoup ayisyen, dyaspora, biznis, kilti, lavi chak jou.
- **Twitter/X (5GB):** kòmantè nouvèl, diskisyon sou Ayiti, hashtag kreyòl.
- **TikTok (2GB):** tit, deskripsyon, kontni edikatif, amizman.
- **Fowòm (1GB):** kesyon-repons, istwa pèsonèl, konsèy kominotè.

#### 3. Materyèl referans (10GB)
- **Wikipedia kreyòl (6GB):** atik estriktire sou anpil sijè.
- **Diksyonè (2GB):** definisyon kreyòl-kreyòl, egzanp, varyasyon rejyonal.
- **Edikasyon (1GB):** leson, manyèl, blog edikatif.
- **Ansiklopedik (1GB):** istwa, jewografi, biyografi, kilti.

### B. Nivo 2: Espesyalize (70GB)

#### 1. Biznis ak antreprenarya (20GB)
- Gid enpò/ekspò, enskripsyon biznis, lisans, taks, plan biznis.
- Blog antreprenè ayisyen, etid ka, konsèy jesyon, analiz endistri.
- Dokiman koperativ, jesyon lajan, koperativ agrikòl.
- Rapò mache, estatistik komès, previzyon ekonomik.

#### 2. Leta ak legal (15GB)
- Konstitisyon, kòd sivil, lwa komès, lwa travay, kòd penal.
- Dekrè, anons ministè, règleman, avi piblik.
- Pwosedi administratif, fòm, gid sitwayen, dokiman obligatwa.
- Desizyon tribinal, analiz legal, modèl kontra.

#### 3. Teknoloji ak dijital (15GB)
- Blog teknoloji, leson lojisyèl, pwogramasyon, alfabetizasyon dijital.
- Gid itilizatè, enstalasyon, depanaj, konfigirasyon.
- Leson kòd, devlopman entènèt, devlopman mobil, bazdone.
- Sèvis dijital: imel, nwaj, sibèsekirite, bank sou entènèt.

#### 4. Finans ak komès (12GB)
- Bank, kont, frè, transfè, prè, enterè.
- Nouvèl finansye, to chanj, endikatè ekonomik.
- Gid komès, jesyon risk, pòtfolyo, forex.
- Kriptomonnen, bous, kontra entelijan, DeFi.

#### 5. Sante (8GB)
- Maladi, medikaman, prevansyon, nitrisyon, byennèt.
- Kanpay vaksinasyon, avètisman sante, epidemi.
- Aksè lopital, klinik, pri swen, ijans.
- Medsin tradisyonèl, remèd fèy, pratik kiltirèl.

### C. Nivo 3: Anrichisman (40GB)

- **Literati ak kilti (15GB):** liv, pwezi, woman, istwa kout, esè, istwa Ayiti, kont, lejann, mizik.
- **Edikasyon (10GB):** manyèl lekòl, atik akademik, nòt kou, STEM.
- **Radyo ak podcast (10GB):** transkripsyon moun fè, pa Whisper; nouvèl, entèvyou, deba, emisyon edikatif, amizman.
- **Relijyon ak espirityalite (5GB):** Bib kreyòl, tèks teyolojik, Vodou, lapriyè, ansèyman espirityèl.

### D. Nivo 4: Finans, blòkchèn, ak kontèks ekonomi Ayiti (30GB)

- **Blòkchèn ak kripto (15GB):** Bitcoin, Ethereum, kontra entelijan, DeFi, sekirite bous, pwoteksyon kle prive.
- **Mache finansye (10GB):** aksyon, forex, envèstisman, rapò mache, analiz ekonomik.
- **Kontèks Ayiti (5GB):** pratik biznis lokal, enpò/ekspò, agrikilti, transfè lajan dyaspora.`,

  "05_collection_strategy.md": `${header}

## V. Estrateji Ranmasaj Selon Sous

### A. Sous ki ka bay gwo volim

#### A.1 Achiv nouvèl
- **Sous prensipal:** Haiti Libre, Matin.ht, Ayisyen.com, lòt kopi achiv ki respekte dwa ak règleman.
- **Metòd:** scraping ki respekte "robots.txt", RSS si disponib, telechajman achiv.
- **Volim posib:** 75-100GB sou 7 ane, selon kantite atik ak gwosè chak paj.
- **Tan:** semèn 1 pou Haiti Libre, semèn 2 pou Matin.ht, semèn 3-4 pou Ayisyen.com ak sous siplemantè.

#### A.2 Rezo sosyal
- **Sous:** Facebook piblik, Twitter/X, TikTok, fowòm.
- **Metòd:** API oswa koleksyon piblik ki respekte kondisyon sèvis yo; retire done prive.
- **Volim:** 50-100GB posib si koleksyon an laj.
- **Filtè:** kenbe kontni ki gen plis pase 90% kreyòl, retire spam, bot, ak tèks piblisite vid.

#### A.3 Wikipedia kreyòl
- **Sous:** ht.wikipedia.org.
- **Metòd:** dump ofisyèl, netwayaj markup, metadata.
- **Volim:** anviwon 50GB apre anrichisman ak kopi pwòp.
- **Tan:** kòmanse nan semèn 1 epi kontinye an paralèl.

### B. Sous mwayen

- **Biznis ak leta:** sit gouvènman, Ministè Komès, asosyasyon biznis, achiv legal. Sib: 40GB.
- **Edikasyon:** inivèsite, Ministè Edikasyon, platfòm leson, piblikatè. Sib: 15GB.
- **Teknoloji ak finans:** blog ayisyen, gid finans, platfòm komès, materyèl blòkchèn. Sib: 20GB.

### C. Sous espesyalize

- **Radyo ak podcast:** Signal FM, Métropole, radyo kominotè, emisyon edikatif. Transkripsyon dwe fèt pa moun.
- **Liv ak literati:** piblikatè ayisyen, otè, achiv piblik, pèmisyon dwa otè.
- **DHTG/BLOK ak komès:** dokiman ekosistèm, gid itilizatè, materyèl fòmasyon, kontni edikatif.

### D. Prensip operasyon

1. Ranmase sèlman kontni ki legal pou itilize.
2. Mete sous, dat, otè, lisans, ak domèn nan metadata.
3. Netwaye HTML, piblisite, meni, kòmantè ki pa itil, ak doublon.
4. Fè deteksyon lang anvan ou mete fichye nan corpus final la.
5. Kenbe yon dosye pou fichye ki rejte yo pou revizyon pita.`,

  "06_implementation_roadmap.md": `${header}

## VI. Plan Egzekisyon

### A. Faz 1: Rezilta rapid (Semèn 1-2, sib 30GB)

#### Semèn 1: Fondasyon
- Lendi-Madi: achiv nouvèl Haiti Libre, Matin.ht, Ayisyen.com.
- Mèkredi-Vandredi: Wikipedia kreyòl, diksyonè, materyèl referans.
- Livrezon: premye corpus fondasyon an, anviwon 30GB.

#### Semèn 2: Tretman inisyal
- Retire kontni ki pa kreyòl.
- Netwaye HTML ak metadata ki pa itil.
- Pase detektè lang ak detektè melanj lang.
- Verifye aksan ak òtograf.
- Òganize tout bagay nan "tier1_foundation".

### B. Faz 2: Done estriktire (Semèn 3-4, sib 40GB)

#### Semèn 3
- Dokiman legal ak administratif.
- Gid biznis, blog antreprenè, dokiman koperativ.
- Blog teknoloji ak dokiman lojisyèl.
- Livrezon: anviwon 29GB done estriktire.

#### Semèn 4
- Manyèl edikasyon, kou, atik akademik.
- Gid bank, gid komès, gid kripto.
- Validasyon kalite, metadata, bakòp.
- Livrezon: anviwon 22GB anplis.

### C. Faz 3: Anrichisman (Semèn 5-6, sib 40GB)

#### Semèn 5
- Liv, literati, istwa, kont, mizik, relijyon.
- Kòmanse koleksyon rezo sosyal.

#### Semèn 6
- Kontinye Facebook, Twitter/X, TikTok, fowòm.
- Ajoute ekonomi lokal, enpò/ekspò, agrikilti, transfè lajan.

### D. Faz 4: QA ak espesyalizasyon (Semèn 7-8+, sib 20GB)

#### Semèn 7
- Revizyon pite kreyòl sou tout corpus la.
- Nòmalizasyon aksan.
- Retire doublon.
- Kreye endèks vokabilè ak metadata final.

#### Semèn 8
- Ajoute DHTG, BLOK, mache finansye, ak kontèks Ayiti.
- Fè tès final ak bakòp.
- Prepare done pou fòmasyon.

### E. Rezime 8 semèn

| Semèn | Travay prensipal | Volim estime |
|---|---|---:|
| 1 | Nouvèl + referans | 30GB |
| 2 | Tretman ak QA | - |
| 3 | Leta + biznis + teknoloji | 29GB |
| 4 | Edikasyon + finans | 22GB |
| 5 | Literati + kilti + sosyal | 26GB |
| 6 | Sosyal + kontèks Ayiti | 23GB |
| 7 | Validasyon | - |
| 8 | Blòkchèn + komès | 17GB |

Plan an bay anviwon 147-150GB byen òganize, epi sous siplemantè yo ka monte l rive 200GB+.`,

  "07_trading_ai_requirements.md": `${header}

## VII. Kondisyon Pou AI Komès Finansye

### A. Tèm finansye an kreyòl

| Angle | Kreyòl rekòmande | Egzanp |
|---|---|---|
| Stock | aksyon | Mwen achte aksyon konpayi an. |
| Price | pri | Pri aksyon an monte jodi a. |
| Buy | achte | Mwen vle achte lè pri a bese. |
| Sell | vann | Li vann yon pati nan pòtfolyo li. |
| Trade | fè komès / tranzaksyon | M ap fè tranzaksyon sou mache a. |
| Profit | pwofi / benefis | Pozisyon an bay pwofi. |
| Loss | pèt | Mete limit pou pa pran gwo pèt. |
| Money | lajan | Pa mete tout lajan ou nan yon sèl byen. |
| Bank | bank | Bank la chaje frè sou transfè a. |
| Account | kont | Louvri kont lan ak dokiman ki nesesè yo. |
| Deposit | depo | Depo a antre nan kont lan. |
| Withdraw | retire | Li retire lajan an nan kont li. |
| Interest | enterè | Prè a gen gwo enterè. |
| Loan | prè | Biznis la mande yon prè. |
| Debt | dèt | Dèt la dwe antre nan kalkil risk la. |
| Currency | lajan / monnen | Goud ak dola se de lajan ki sèvi anpil ann Ayiti. |
| Exchange rate | to chanj | To chanj dola/goud la chanje souvan. |
| Market | mache | Mache a pa toujou previzib. |
| Investment | envèstisman | Chak envèstisman gen risk. |

### B. Tèm mache ak risk

- **Mache k ap monte:** lè pri yo ap grandi sou yon peryòd.
- **Mache k ap bese:** lè pri yo ap tonbe sou yon peryòd.
- **Pòtfolyo:** ansanm byen oswa aksyon yon moun kenbe.
- **Varyasyon pri:** mouvman pri ki ka rapid oswa fò.
- **Risk:** chans pou pèdi lajan oswa pa jwenn rezilta espere.
- **Efè levye:** itilize lajan prete oswa ekspozisyon pi gwo; li ka ogmante pwofi, men li ogmante pèt tou.
- **Marge:** lajan garanti platfòm nan mande pou kenbe pozisyon.
- **Stop-loss / limit pèt:** lòd ki fèmen pozisyon pou limite pèt.
- **Take-profit / pran pwofi:** lòd ki fèmen pozisyon lè objektif pwofi rive.
- **Divèsifikasyon:** pa mete tout lajan nan menm byen oswa menm sektè.
- **Likidite:** fasilite pou achte oswa vann san pri a deplase twòp.

### C. Pèfòmans an tan reyèl

- **Repons pou kesyon senp:** mwens pase 100ms.
- **Plasman lòd:** mwens pase 500ms.
- **Mizajou mache:** mwens pase 1 segonn.
- **Analiz konplèks:** mwens pase 5 segonn.
- **Itilizatè ansanm:** 10,000+.
- **Disponiblite:** 99.9% oswa plis.
- **Presizyon pri:** ±0.01% lè sous la disponib.
- **Kalkil lajan:** egzak, san awondi ki ka chanje rezilta.

### D. Kontèks ekonomi Ayiti

- Goud ayisyen se lajan lokal la; dola ameriken sèvi anpil tou.
- To chanj lan ka varye vit, sitou nan mache enfòmèl.
- Transfè lajan dyaspora se yon pati enpòtan nan lavi anpil fanmi.
- Aksè bank pa egal nan tout zòn; anpil tranzaksyon fèt an kach.
- Frè sèvis, sekirite, ak tan tretman gen gwo enpòtans pou itilizatè yo.
- Relasyon, repitasyon, ak konfyans gen anpil pwa nan fason biznis fèt.

### E. Kapasite AI a dwe genyen

1. Eksplike tèm finansye yo nan kreyòl senp.
2. Mete avètisman risk klè.
3. Pa bay garanti pwofi.
4. Fè diferans ant enfòmasyon, analiz, ak konsèy pèsonèl.
5. Konprann mache mondyal ansanm ak reyalite Ayiti.
6. Sèvi ak egzanp lokal: goud, dola, transfè, machann, koperativ, bank, dyaspora.
7. Reponn avèk respè, san fè presyon pou moun achte oswa vann.`,

  "08_quality_metrics.md": `${header}

## VIII. Mezi Kalite Ak Validasyon

### A. Nòt pite kreyòl

- Mezire pousantaj mo kreyòl kont mo etranje.
- Kenbe melanj lang anba 5%.
- Vize plis pase 99% presizyon pou aksan.
- Verifye konsistans vokabilè ak diksyonè.

### B. Pwosesis validasyon

1. Tès otomatik ak lis mo, regex, ak detektè lang.
2. Echantiyon 10% pou moun natif natal revize.
3. Konpare tèm yo ak diksyonè kreyòl-kreyòl.
4. Verifye règ gramè: mak tan, pliryèl, posesyon, negasyon.

### C. Sib kalite

- **Pite kreyòl:** plis pase 95%.
- **Aksan:** plis pase 99% kòrèk.
- **Melanj lang:** mwens pase 5%.
- **Konfyans validasyon:** plis pase 90%.

### D. Kouvèti domèn

- Nouvèl: 25%.
- Biznis/finans: 20%.
- Teknoloji: 15%.
- Edikasyon: 15%.
- Literati/kilti: 15%.
- Lòt domèn: 10%.

### E. Vokabilè ak ekspresyon

- 1,000 mo debaz: 100% kouvèti.
- 5,000 mo komen: 95%+ kouvèti.
- 20,000 tèm domèn: 70%+ kouvèti.
- 24,000 tèm avanse: 30%+ kouvèti.
- 5,000+ pwovèb, ekspresyon, ak fraz fiks.

### F. Finans ak komès

- Definisyon tèm yo dwe 100% kòrèk.
- Kalkil finansye dwe egzak.
- Lang risk dwe konsistan epi pa dwe twonpe moun.
- Tèks ki gen konsekans finansye dwe pase revizyon ekspè.`,

  "09_data_organization.md": `${header}

## IX. Estrikti Òganizasyon Done

### A. Achitekti katab

\`\`\`
/data/
├── tier1_foundation/ (60GB)
│   ├── news_archives/ (30GB)
│   │   ├── haiti_libres/
│   │   ├── matin_ht/
│   │   └── ayisyen_com/
│   ├── social_media/ (20GB)
│   │   ├── facebook_posts/
│   │   ├── twitter_conversations/
│   │   ├── tiktok_captions/
│   │   └── forum_discussions/
│   └── reference_material/ (10GB)
│       ├── wikipedia_creole/
│       ├── dictionary_entries/
│       └── educational_content/
├── tier2_specialized/ (70GB)
│   ├── business_entrepreneurship/ (20GB)
│   ├── government_legal/ (15GB)
│   ├── technology_digital/ (15GB)
│   ├── finance_trading/ (12GB)
│   └── healthcare/ (8GB)
├── tier3_enrichment/ (40GB)
│   ├── literature_culture/ (15GB)
│   ├── education/ (10GB)
│   ├── radio_podcasts/ (10GB)
│   └── religion_spirituality/ (5GB)
└── tier4_blockchain/ (30GB)
    ├── blockchain_cryptocurrency/ (15GB)
    ├── financial_markets/ (10GB)
    └── haiti_economic_context/ (5GB)
\`\`\`

### B. Fòma fichye

#### B.1 Tèks
- **Fòma:** UTF-8.
- **Non:** "YYYYMMDD_sous_sijè_nimewo.txt".
- **Gwosè:** 5-50KB pou chak atik, selon sous la.
- **Egzanp:** "20260612_haiti_libres_politik_001.txt".

#### B.2 Metadata
- **Fòma:** JSON oswa CSV.
- **Kontni:** sous, dat, domèn, kantite mo, nòt kalite, lisans, otè.
- **Non:** "metadata_tier_category.json".

#### B.3 Endèks vokabilè
- **Fòma:** JSON oswa tèks.
- **Kontni:** mo, frekans, domèn, pati diskou, egzanp.
- **Non:** "vocabulary_index_v1.json".

#### B.4 Jounal tretman
- **Fòma:** JSONL oswa CSV.
- **Kontni:** fichye trete, tès ki pase, pwoblèm, nòt revizyon.
- **Non:** "processing_log_YYYYMMDD.jsonl".

### C. Règ pratik

- Pa mete done brit ak done verifye nan menm katab.
- Chak fichye dwe gen metadata.
- Tout transfòmasyon dwe gen jounal.
- Kenbe vèsyon orijinal la, vèsyon netwaye a, ak vèsyon valide a apa.
- Fè bakòp regilye apre chak gwo etap.`,

  "10_risk_mitigation.md": `${header}

## X. Rediksyon Risk Ak Kontwòl Kalite

### A. Melanj lang

**Risk:** franse oswa angle antre twòp epi degrade kreyòl modèl la.  
**Kontwòl:** deteksyon otomatik, echantiyon pou moun natif natal, retire pasaj ki twò melanje, epi rapòte nòt pite final la.

### B. Aksan ak kodaj

**Risk:** karaktè kase, move aksan, oswa fichye ki pa UTF-8.  
**Kontwòl:** valide UTF-8, nòmalize NFC, teste echantiyon, epi fè revizyon vizyèl pou mo kritik.

### C. Kalite sous

**Risk:** kontni bot, spam, tèks tradui mal, oswa sous ki pa fyab.  
**Kontwòl:** evalye sous anvan koleksyon, bay nòt kalite, revize 5% manyèlman, retire sous ki bay twòp erè.

### D. Tèm blòkchèn ak finans

**Risk:** move konsèy oswa definisyon ki twonpe moun.  
**Kontwòl:** revizyon ekspè, konpare ak dokiman ofisyèl, avètisman risk, ak mizajou regilye pou enfòmasyon mache.

### E. Dwa ak vi prive

**Risk:** ranmase kontni ki pa gen dwa oswa done prive.  
**Kontwòl:** respekte lisans, kondisyon sèvis, "robots.txt", epi retire done pèsonèl ki pa nesesè.`,

  "11_success_metrics.md": `${header}

## XI. Mezi Siksè Ak Validasyon Final

### A. Ranmasaj fini

- [ ] 200GB+ tèks kreyòl pi.
- [ ] Kat nivo yo reprezante.
- [ ] Plis pase 95% kreyòl nan corpus valide a.
- [ ] 20+ domèn prensipal kouvri, ak lis referans 154 domèn yo.

### B. Preparasyon pou fòmasyon

- [ ] Tretman done fini 100%.
- [ ] 50,000+ mo diferan.
- [ ] 5,000+ ekspresyon ak pwovèb.
- [ ] Metadata konplè pou sous, dat, lisans, domèn, ak kalite.
- [ ] Doublon retire.

### C. Kapasite pou AI komès

- [ ] Tèm pri, mache, risk, ak tranzaksyon yo egzak.
- [ ] Repons rapid anba 100ms pou kesyon komen.
- [ ] Kontèks Ayiti byen entegre.
- [ ] Konesans blòkchèn ak kripto valide.

### D. Asirans kalite

- [ ] Pite kreyòl valide.
- [ ] Echantiyon 10% pase revizyon natif natal.
- [ ] Aksan plis pase 99% kòrèk.
- [ ] Tout fichye gen jounal tretman.
- [ ] Corpus final la pare pou fòmasyon oswa pou yon etap evalyasyon pi fon.`,

  "12_implementation_phases.md": `${header}

## XII. Rezime Faz Egzekisyon

| Faz | Dire | Sib GB | Konsantrasyon | Livrezon prensipal |
|---|---|---:|---|---|
| 1 | Semèn 1-2 | 30GB | Nouvèl + referans | Corpus fondasyon |
| 2 | Semèn 3-4 | 40GB | Leta + biznis + teknoloji | Done estriktire |
| 3 | Semèn 5-6 | 40GB | Kilti + sosyal + kontèks | Corpus anrichisman |
| 4 | Semèn 7-8+ | 20GB | Espesyalizasyon + QA | Done pare pou AI komès |
| **Total** | **8 semèn** | **130-150GB** | **Tout domèn** | **Dataset pare pou fòmasyon** |

Remak: pou rive nan 200GB+, ajoute sous siplemantè nan nouvèl, rezo sosyal, edikasyon, dokiman leta, liv, ak transkripsyon moun fè.`,

  "13_next_steps.md": `${header}

## XIII. Pwochen Etap

1. **Apwouve priyorite ranmasaj yo.** Deside si pwojè a kòmanse ak nouvèl, Wikipedia, leta, finans, oswa rezo sosyal.
2. **Asire aksè sous yo.** Tcheke pèmisyon scraping, API, lisans, ak kondisyon sèvis.
3. **Prepare enfrastrikti.** Mete depo, pipeline netwayaj, detektè lang, metadata, QA, ak bakòp.
4. **Kòmanse Faz 1.** Ranmase achiv nouvèl ak materyèl referans, epi trete yo imedyatman.
5. **Swiv mezi kalite yo.** Pite kreyòl, aksan, doublon, kouvèti domèn, ak kantite mo.
6. **Mete revizyon natif natal.** Chwazi moun ki pale kreyòl byen pou revize echantiyon yo.
7. **Kreye glosè finans ak teknoloji.** Mete tèm tankou pri, aksyon, lajan, risk, bous, blòkchèn, kontra entelijan, ak transfè.
8. **Dokimante chak desizyon.** Kenbe jounal sou sous ki aksepte, sous ki rejte, ak rezon yo.

---

**Vèsyon dokiman:** 12.7 an kreyòl ayisyen  
**Kreye:** 12 jen 2026  
**Dènye mizajou:** 12 jen 2026  
**Estati:** estrateji milti-domèn konplè, pare pou revizyon ak aplikasyon  
**Pwochen revizyon:** apre Faz 1 fini

---

## Kouvèti domèn prensipal

- Lavi debaz: sante, edikasyon, agrikilti, teknoloji, biznis, leta, kilti, espò, relijyon, anviwònman, manje, istwa, ijans, fanmi.
- Lavi modèn: nouvèl, medya, vwayaj, amizman, relasyon, kay, mòd, pèsonalite, ekspresyon, lang popilè, sèvis kliyan, tradiksyon, deba, rakonte istwa, kominikasyon enfòmèl.
- Teknoloji avanse: aksesibilite, travay a distans, kreyatè kontni, sibèsekirite, reyalite vityèl, entèraksyon AI, sitwayènte dijital, ekonomi gig, aktivis klima.
- Syans ak metye: astwonomi, achitekti, jewoloji, diplomasi, oratè, militè, sistèm legal, maryaj, fineray, teyat, mizik, dans, negosyasyon, lengwistik, piblikasyon.
- Sante ak anviwònman: famasi, enfimyè, dantis, terapi fizik, medsin espò, nitrisyon, byoloji maren, meteyowoloji, dlo, fabrikasyon, min, fatra, òtikilti.
- Jeni ak biznis: lojisyèl, done, sekirite enfòmasyon, rezo, jesyon pwojè, rechèch mache, chèn apwovizyònman, resous imen, bijou, mineral, diven, kwi, twal.
- Endistri kreyatif ak Ayiti: otèl, touris, restoran, evènman, konsepsyon enteryè, peyizaj, grafik, sinema, pwodiksyon mizik, piblisite, relasyon piblik, jounalis, dokimantè, ekriti, medya sosyal, mizik ayisyen, foutbòl, dyaspora, pwovèb, radyo ak televizyon.

**Objektif final:** yon corpus kreyòl ayisyen ki rich, pwòp, verifye, epi ase laj pou fòme Antwanèt sou lang, kilti, ekonomi, teknoloji, ak lavi ayisyen an antye.`
};

const domainNames = [
  "Sante ak medsin", "Edikasyon", "Agrikilti", "Teknoloji", "Biznis ak antreprenarya",
  "Leta ak legal", "Kilti ak atizay", "Espò", "Relijyon ak espirityalite", "Anviwònman ak ekoloji",
  "Kizin ak kilti manje", "Istwa ak eritaj", "Katastwòf ak ijans", "Fanmi ak relasyon parantay",
  "Nouvèl, medya ak jounalis", "Vwayaj ak touris", "Amizman ak lwazi", "Relasyon ak lanmou",
  "Kay ak byen imobilye", "Mòd ak rad", "Pèsonalite ak karaktè", "Idyòm ak ekspresyon",
  "Pwovèb ak sajès popilè", "Lang popilè ak pale lari", "Pati kò ak deskripsyon fizik",
  "Sèvis kliyan", "Pwononsyasyon ak fonetik", "Aprantisaj lang ak tradiksyon",
  "Deba ak agimantasyon", "Rakonte istwa", "Kominikasyon enfòmèl ak chat",
  "Lwayote ak manm gwoup", "Karakteristik lang modèn 2026", "Aksesibilite ak newodivèsite",
  "Travay a distans", "Kreyatè kontni ak enfliyansè", "Sibèsekirite ak sekirite dijital",
  "Metavès ak reyalite vityèl", "Asistan vwa ak entèraksyon AI", "Biohacking ak optimize sante",
  "Sitwayènte dijital ak dwa sou entènèt", "Ekonomi gig ak freelancing",
  "Aktivis klima ak mouvman anviwònman", "Komès kriptomonnen ak DeFi",
  "Entèlijans atifisyèl ak machine learning", "Maketing dijital ak SEO",
  "Chèn apwovizyònman ak lojistik", "Fintech ak bank dijital",
  "EdTech ak aprantisaj sou entènèt", "IoT ak aparèy entelijan",
  "Machin otonòm ak transpò lavni", "Robotik ak otomatizasyon",
  "Biyoteknoloji ak jeni jenetik", "Astwonomi ak eksplorasyon espas",
  "Achitekti ak konsepsyon bilding", "Jewoloji ak syans latè",
  "Diplomasi ak relasyon entènasyonal", "Oratè ak retorik",
  "Militè ak fòs lame", "Sistèm legal ak jistis",
  "Maryaj ak koutim maryaj", "Fineray ak tradisyon dèy",
  "Teyat ak dram", "Teyori mizik ak konpozisyon", "Dans ak tradisyon ayisyen",
  "Negosyasyon ak rezolisyon konfli", "Lengwistik ak teyori gramè",
  "Piblikasyon ak pwodiksyon medya", "Veterinè ak swen bèt",
  "Sikoloji ak sante mantal", "Sosyoloji", "Antwopoloji ak etnografi",
  "Akeyoloji ak paleontoloji", "Travay sosyal ak konsèy",
  "Asirans ak jesyon risk", "Byen imobilye ak jesyon pwopriyete",
  "Atizay kizin ak fòmasyon chèf", "Reparasyon machin ak mekanik",
  "Chapant ak travay bwa", "Plonbri ak HVAC", "Elektrisite",
  "Kosmetoloji ak bote", "Kouti ak konsepsyon mòd",
  "Famasi ak syans famasetik", "Enfimyè ak pwofesyon swen",
  "Dantis ak sante bouch", "Terapi fizik ak reyabilitasyon",
  "Medsin espò ak pèfòmans", "Nitrisyon ak dyetetik",
  "Byoloji maren ak syans lanmè", "Meteyowoloji ak sistèm tan",
  "Tretman dlo ak jesyon dlo", "Fabrikasyon ak pwosesis endistriyèl",
  "Kontwòl kalite nan fabrikasyon", "Min ak ekstraksyon",
  "Jesyon fatra ak resiklaj", "Òtikilti ak jaden",
  "Forè ak arborikilti", "Poul ak elvaj", "Akwikilti ak elvaj pwason",
  "Apikilti ak myèl", "Optometri ak swen je", "Odyoloji ak sante tande",
  "Terapi okipasyonèl", "Patoloji lapawòl ak lang",
  "Syans legal ak ankèt kriminèl", "Sikoloji endistriyèl/òganizasyonèl",
  "Sikoloji sosyal ak dinamik gwoup", "Jeni sivil", "Jeni mekanik",
  "Jeni elektrik", "Jeni chimik", "Jeni lojisyèl ak devlopman",
  "Syans done ak analiz", "Sibèsekirite ak sekirite enfòmasyon",
  "Administrasyon rezo ak enfrastrikti IT", "Jesyon pwojè ak lidèchip",
  "Rechèch mache ak analiz konsomatè", "Jesyon chèn apwovizyònman avanse",
  "Resous imen ak jesyon talan", "Evalyasyon pyè presye ak syans bijou",
  "Mineraloji ak gemoloji", "Paleontoloji ak etid fosil",
  "Enoloji ak syans diven", "Travay kwi ak tannri",
  "Konsepsyon ak pwodiksyon twal", "Konsepsyon ak fabrikasyon bijou",
  "Jesyon otèl ak ospitalite", "Endistri touris ak vwayaj",
  "Jesyon restoran ak sèvis manje", "Planifikasyon evènman",
  "Endistri mòd ak rad", "Dekorasyon ak konsepsyon enteryè",
  "Achitekti peyizaj ak konsepsyon", "Konsepsyon grafik ak kominikasyon vizyèl",
  "Sinematografi ak pwodiksyon fim", "Pwodiksyon mizik ak enjeniri odyo",
  "Piblisite ak mak", "Relasyon piblik ak kominikasyon",
  "Radyo-teledifizyon ak jounalis avanse", "Dokimantè ak pwodiksyon medya",
  "Ekriti kreyatif ak senaryo", "Maketing ak jesyon medya sosyal",
  "Matematik ak lang kantite", "Filozofi ak panse kritik",
  "Finans pèsonèl ak bidjè", "Ekonomi kominotè ak devlopman lokal",
  "Estil mizik ak tradisyon ayisyen", "Endistri mizik ayisyen",
  "Lang jèn Ayiti ak varyasyon jenerasyon", "Foutbòl ayisyen",
  "Dyaspora ayisyen", "Pwovèb, fraz ak sajès popilè ayisyen",
  "Mizik klasik", "Televizyon ak radyo ayisyen"
];

function domainDoc() {
  const intro = `${header}

## III. Domèn Lang Jeneral

Dokiman sa a bay yon kat konplè sou tout zòn kote Antwanèt dwe konprann, ekri, epi pale kreyòl ayisyen. Li melanje konpetans debaz lang lan ak domèn pwofesyonèl, kiltirèl, syantifik, teknik, ekonomik, ak sosyal.

### A. Konpetans debaz lang lan

#### A.1 Kominikasyon chak jou
- Salitasyon, etikèt sosyal, kesyon sou jan moun ye, remèsiman, eskiz, envitasyon.
- Fanmi ak parantay: manman, papa, frè, sè, kouzen, matant, tonton, granmoun, timoun.
- Manje, mache, pri, negosyasyon, transpò, randevou, travay, lekòl, legliz, lakou.
- Sante ak ijans: doulè, lafyèv, doktè, lopital, sekou, danje, avètisman.
- Santiman: kontan, tris, fache, wont, fyè, pè, espwa, kouraj, lanmou.

#### A.2 Gramè ak mòfoloji
- Mak tan ak aspè: "te", "ap", "pral", "ta", "fèk", "fin", "t ap".
- Négation: "pa", "pap", "pa ankò", "pa janm", "pa menm".
- Pwonon: mwen, ou, li, nou, yo; fòm kout: m, w, l, n.
- Kesyon: ki, kijan, kote, kilè, poukisa, konbyen, èske.
- Pliryèl: non + "yo"; egzanp: timoun yo, kay yo, liv yo.
- Posesyon: kay mwen, liv li, tèt pa m, zafè pa yo.

#### A.3 Chan semantik
- **Moun ak sosyete:** fanmi, lekòl, travay, leta, sante, espò, relijyon, zanmitay.
- **Lanati:** pyebwa, plant, bèt, lapli, solèy, rivyè, lanmè, tè, mòn.
- **Lide abstrè:** libète, jistis, diyite, respè, kouraj, lapè, dwa, responsablite.
- **Lavi pratik:** kay, rad, zouti, manje, lajan, sèvis, transpò, kominikasyon.

#### A.4 Rejis lang
- **Enfòmèl:** pale fanmi, zanmi, mache, rezo sosyal, blag, lang jèn.
- **Net:** nouvèl, leson, sèvis kliyan, dokiman kominotè, gid itilizatè.
- **Fòmèl:** legal, leta, medikal, syantifik, finansye, akademik.
- **Rejyonal:** Pòtoprens, Nò, Sid, Latibonit, zòn mòn, dyaspora.

#### A.5 Pratik kominikasyon
- Mande, bay lòd, pwopoze, refize, dakò, pa dakò, avèti, konseye, rakonte, negosye.
- Konprann kilti: 1804, Tousen, Desalin, Vodou, Katolik, Pwotestan, fanmi, dyaspora, transfè lajan, diyite, respè, solidarite.

### B. Konpetans pa domèn

Chak domèn anba a dwe gen vokabilè, fraz egzanp, ekspresyon, nivo fòmèl/enfòmèl, ak metadata sou sous li.`;

  const details = domainNames.map((name, idx) => {
    const n = idx + 1;
    return `#### B.${n} ${name}
- **Vokabilè kle:** non, vèb, adjektif, mezi, wòl, zouti, ak ekspresyon ki sèvi nan domèn sa a.
- **Kapasite lang:** eksplike lide yo klè, poze kesyon, bay enstriksyon, rezime enfòmasyon, epi itilize bon ton selon odyans lan.
- **Kontèks Ayiti:** mete egzanp lokal lè sa itil, tankou kominote, lekòl, mache, fanmi, leta, dyaspora, goud, dola, radyo, mizik, oswa pratik kiltirèl.
- **Done pou ranmase:** atik, gid, entèvyou, transkripsyon moun fè, dokiman ofisyèl, leson, glosè, ak tèks natif natal ki gen plis pase 95% kreyòl.`;
  }).join("\n\n");

  const close = `

---

## C. Nòt sou lis domèn nan

Lis la rive B.155 pou rete konpatib ak dokiman orijinal la. Domèn B.93 ki te repete nan ansyen vèsyon an te retire kòm doublon epi li rantre nan anviwònman/ekoloji. Se poutèt sa total fonksyonèl la se 154 domèn prensipal, men nimewotasyon referans lan rete B.1-B.155.

Objektif lis sa a se fè Antwanèt pa sèlman pale kreyòl, men pale kreyòl ki adapte ak travay, lekòl, lopital, tribinal, mache, radyo, estidyo mizik, laboratwa, fèm, bank, ak fanmi ayisyen yo.`;

  return `${intro}\n\n${details}${close}`;
}

docs["03_general_language_domains.md"] = domainDoc();

const dataDirs = [
  "data/tier1_foundation/news_archives/haiti_libres",
  "data/tier1_foundation/news_archives/matin_ht",
  "data/tier1_foundation/news_archives/ayisyen_com",
  "data/tier1_foundation/social_media/facebook_posts",
  "data/tier1_foundation/social_media/twitter_conversations",
  "data/tier1_foundation/social_media/tiktok_captions",
  "data/tier1_foundation/social_media/forum_discussions",
  "data/tier1_foundation/reference_material/wikipedia_creole",
  "data/tier1_foundation/reference_material/dictionary_entries",
  "data/tier1_foundation/reference_material/educational_content",
  "data/tier2_specialized/business_entrepreneurship/trade_guides",
  "data/tier2_specialized/business_entrepreneurship/business_blogs",
  "data/tier2_specialized/business_entrepreneurship/cooperatives",
  "data/tier2_specialized/business_entrepreneurship/market_reports",
  "data/tier2_specialized/government_legal/constitution_laws",
  "data/tier2_specialized/government_legal/government_announcements",
  "data/tier2_specialized/government_legal/administrative_procedures",
  "data/tier2_specialized/government_legal/legal_research",
  "data/tier2_specialized/technology_digital/tech_blogs",
  "data/tier2_specialized/technology_digital/software_documentation",
  "data/tier2_specialized/technology_digital/coding_tutorials",
  "data/tier2_specialized/technology_digital/digital_services_guides",
  "data/tier2_specialized/finance_trading/banking_information",
  "data/tier2_specialized/finance_trading/financial_news",
  "data/tier2_specialized/finance_trading/trading_guides",
  "data/tier2_specialized/finance_trading/cryptocurrency_defi",
  "data/tier2_specialized/healthcare/medical_information",
  "data/tier2_specialized/healthcare/public_health",
  "data/tier2_specialized/healthcare/healthcare_access",
  "data/tier2_specialized/healthcare/traditional_medicine",
  "data/tier3_enrichment/literature_culture/books_literary_works",
  "data/tier3_enrichment/literature_culture/historical_accounts",
  "data/tier3_enrichment/literature_culture/folklore_stories",
  "data/tier3_enrichment/literature_culture/music_entertainment",
  "data/tier3_enrichment/education/textbooks",
  "data/tier3_enrichment/education/academic_papers",
  "data/tier3_enrichment/education/course_materials",
  "data/tier3_enrichment/education/stem_content",
  "data/tier3_enrichment/radio_podcasts/news_broadcasting",
  "data/tier3_enrichment/radio_podcasts/talk_shows",
  "data/tier3_enrichment/radio_podcasts/educational_programs",
  "data/tier3_enrichment/radio_podcasts/entertainment_broadcasting",
  "data/tier3_enrichment/religion_spirituality/religious_texts",
  "data/tier3_enrichment/religion_spirituality/vodou_documentation",
  "data/tier3_enrichment/religion_spirituality/spiritual_teachings",
  "data/tier4_blockchain/blockchain_cryptocurrency/dhtg_ecosystem",
  "data/tier4_blockchain/blockchain_cryptocurrency/blok_trading_guides",
  "data/tier4_blockchain/blockchain_cryptocurrency/blockchain_education",
  "data/tier4_blockchain/blockchain_cryptocurrency/security_best_practices",
  "data/tier4_blockchain/financial_markets/stock_trading",
  "data/tier4_blockchain/financial_markets/currency_forex",
  "data/tier4_blockchain/financial_markets/investment_guides",
  "data/tier4_blockchain/financial_markets/financial_news_analysis",
  "data/tier4_blockchain/haiti_economic_context/local_business_practices",
  "data/tier4_blockchain/haiti_economic_context/import_export_economics",
  "data/tier4_blockchain/haiti_economic_context/agricultural_economics",
  "data/tier4_blockchain/haiti_economic_context/remittance_systems",
  "metadata",
  "vocabulary",
  "logs"
];

const leafDocs = [
  {
    dir: "data/tier1_foundation/news_archives/haiti_libres",
    title: "Achiv Nouvèl Haiti Libre",
    body: "Fichye sa a la pou rasanble atik nouvèl ki soti nan Haiti Libre. Chak atik dwe netwaye, retire meni ak piblisite, epi kenbe tit, dat, sous, otè si li disponib, ak tèks prensipal la. Kontni an dwe rete an kreyòl ayisyen klè, ak yon nòt kalite ki montre pousantaj kreyòl, kantite mo, domèn, ak nenpòt pasaj ki bezwen revizyon."
  },
  {
    dir: "data/tier1_foundation/news_archives/matin_ht",
    title: "Achiv Nouvèl Matin.ht",
    body: "Espas sa a fèt pou atik Matin.ht ki gen valè pou corpus fondasyon an. Mete atik politik, ekonomi, sekirite, sante, edikasyon, ak sosyete nan fichye separe. Chak fichye bezwen metadata sou dat piblikasyon, kategori, lisans, sous, ak nòt pite kreyòl. Si gen anpil franse oswa angle, make atik la pou revizyon."
  },
  {
    dir: "data/tier1_foundation/news_archives/ayisyen_com",
    title: "Achiv Nouvèl Ayisyen.com",
    body: "Katab sa a sèvi pou tèks nouvèl Ayisyen.com oswa sous ki sanble ak li. Objektif la se ranmase kreyòl ekri ki natirèl, aktyèl, epi itil pou aprann lang nouvèl, analiz, ak deskripsyon evènman. Chak dokiman dwe gen tit, dat, sous, kategori, kantite mo, ak rezilta tès melanj lang."
  },
  {
    dir: "data/tier1_foundation/social_media/facebook_posts",
    title: "Pòs Facebook Piblik",
    body: "Fichye yo isit la dwe soti sèlman nan kontni piblik ki legal pou itilize. Retire non, nimewo telefòn, adrès, oswa lòt detay pèsonèl ki pa nesesè. Objektif la se kaptire lang natirèl moun sèvi nan kominote ayisyen, dyaspora, biznis, fanmi, relijyon, ak diskisyon sosyal, san mete done prive nan corpus la."
  },
  {
    dir: "data/tier1_foundation/social_media/twitter_conversations",
    title: "Konvèsasyon Twitter/X",
    body: "Katab sa a la pou mesaj piblik kout ki montre reyaksyon rapid, opinyon, blag, nouvèl, ak lang modèn. Chak koleksyon dwe note hashtag, dat, sijè, ak kalite lang lan. Retire spam, bot, repete san sans, ak tèks ki twò melanje ak angle oswa franse."
  },
  {
    dir: "data/tier1_foundation/social_media/tiktok_captions",
    title: "Tit Ak Deskripsyon TikTok",
    body: "Materyèl TikTok yo itil pou lang jèn, tandans, mizik, blag, ak ekspresyon kout. Kenbe sèlman tèks piblik ki gen sans, epi separe l selon sijè tankou edikasyon, komedi, nouvèl, mizik, lafwa, biznis, oswa lavi chak jou. Metadata a dwe endike si lang lan enfòmèl, dyaspora, oswa rejyonal."
  },
  {
    dir: "data/tier1_foundation/social_media/forum_discussions",
    title: "Diskisyon Fowòm",
    body: "Fowòm yo bay kesyon, repons, konsèy, istwa pèsonèl, ak deba. Chak fichye dwe kenbe fil diskisyon an nan yon fason lizib, retire done pèsonèl, epi make wòl tèks la: kesyon, repons, temwayaj, konsèy, plent, oswa opinyon. Sa ede modèl la aprann jan moun mande èd ak jan yo reponn."
  },
  {
    dir: "data/tier1_foundation/reference_material/wikipedia_creole",
    title: "Wikipedia Kreyòl",
    body: "Sous sa a itil pou tèks ansiklopedik, definisyon, istwa, jewografi, biyografi, ak sijè jeneral. Netwaye markup, lyen ki pa itil, tablo ki kraze, ak referans ki pa nesesè nan tèks fòmasyon an. Kenbe tit, seksyon, sous, dat dump, ak kategori pou chak atik."
  },
  {
    dir: "data/tier1_foundation/reference_material/dictionary_entries",
    title: "Antre Diksyonè",
    body: "Antre diksyonè yo dwe ekri kreyòl-kreyòl. Chak antre bezwen mo a, pwononsyasyon si li disponib, pati diskou, definisyon, egzanp fraz, varyasyon rejyonal, ak domèn. Pa sèvi ak angle oswa franse kòm lang prensipal definisyon an, sof lè se yon nòt etimoloji oswa yon tèm teknik."
  },
  {
    dir: "data/tier1_foundation/reference_material/educational_content",
    title: "Materyèl Edikatif Debaz",
    body: "Katab sa a la pou leson, gid, egzèsis, ak eksplikasyon ki fèt pou elèv oswa gran piblik. Lang lan dwe klè, kòrèk, epi byen òganize. Chak fichye dwe endike nivo difikilte, sijè, domèn, kantite mo, ak si li soti nan yon sous ofisyèl, yon lekòl, yon pwofesè, oswa yon òganizasyon."
  },
  {
    dir: "data/tier2_specialized/business_entrepreneurship/trade_guides",
    title: "Gid Komès",
    body: "Gid komès yo dwe esplike enpò, ekspò, lisans, taks, anrejistreman biznis, acha, lavant, ak rapò ak kliyan. Lang lan dwe pratik, etap pa etap, epi apwopriye pou antreprenè ayisyen. Mete egzanp sou goud, dola, machandiz, transpò, depo, ak règleman lokal."
  },
  {
    dir: "data/tier2_specialized/business_entrepreneurship/business_blogs",
    title: "Blog Biznis",
    body: "Fichye sa yo dwe montre konsèy antreprenarya, eksperyans machann, jesyon ekip, maketing, finans, ak sèvis kliyan. Kenbe ton natirèl blog la, men retire piblisite ki pa itil. Chak atik bezwen sous, otè, dat, sijè, domèn, ak nòt pite kreyòl."
  },
  {
    dir: "data/tier2_specialized/business_entrepreneurship/cooperatives",
    title: "Dokiman Koperativ",
    body: "Koperativ yo enpòtan pou agrikilti, ekonomi lokal, kredi, ak òganizasyon kominotè. Dokiman yo dwe kouvri manm, kontribisyon, benefis, règleman, reyinyon, jesyon lajan, ak responsablite. Lang lan dwe fòmèl men fasil pou manm kominote a konprann."
  },
  {
    dir: "data/tier2_specialized/business_entrepreneurship/market_reports",
    title: "Rapò Mache",
    body: "Rapò mache yo dwe gen done sou pri, demann, òf, tandans, pwodiksyon, distribisyon, ak previzyon. Chak fichye dwe separe done nimerik ak analiz an pawòl. Mete sous done, dat, zòn, pwodwi, lajan ki sèvi, ak nivo konfyans."
  },
  {
    dir: "data/tier2_specialized/government_legal/constitution_laws",
    title: "Konstitisyon Ak Lwa",
    body: "Dokiman legal yo mande anpil presizyon. Kenbe atik, chapit, referans, ak lang ofisyèl la, men ajoute metadata ki montre sous ofisyèl la. Si gen tradiksyon oswa adaptasyon, make sa klè. Pa chanje sans legal la pandan netwayaj."
  },
  {
    dir: "data/tier2_specialized/government_legal/government_announcements",
    title: "Anons Gouvènman",
    body: "Katab sa a la pou dekrè, kominike, avi piblik, règleman, ak mesaj ministè. Chak fichye bezwen dat, enstitisyon, non dokiman, sijè, ak nivo ijans. Lang lan dwe rete fòmèl, klè, epi fidèl ak sous la."
  },
  {
    dir: "data/tier2_specialized/government_legal/administrative_procedures",
    title: "Pwosedi Administratif",
    body: "Pwosedi yo dwe esplike kijan moun fè demann, ranpli fòm, jwenn sètifika, lisans, paspò, viza, oswa sèvis leta. Tèks la dwe etap pa etap, ak lis dokiman obligatwa, frè, kote pou ale, ak delè si yo disponib."
  },
  {
    dir: "data/tier2_specialized/government_legal/legal_research",
    title: "Rechèch Legal",
    body: "Fichye sa yo ka gen analiz legal, desizyon tribinal, dwa sitwayen, modèl kontra, ak materyèl fòmasyon. Chak dokiman dwe separe opinyon legal ak tèks ofisyèl. Mete sous, dat, jiridiksyon, ak avètisman si dokiman an pa konsèy legal pèsonèl."
  },
  {
    dir: "data/tier2_specialized/technology_digital/tech_blogs",
    title: "Blog Teknoloji",
    body: "Blog teknoloji yo dwe kouvri telefòn, òdinatè, entènèt, aplikasyon, AI, sekirite, ak zouti dijital. Kenbe tèm teknik ki deja itilize nan kominote a, men bay glosè lè sa posib. Lang lan dwe natirèl, pa yon tradiksyon lou."
  },
  {
    dir: "data/tier2_specialized/technology_digital/software_documentation",
    title: "Dokimantasyon Lojisyèl",
    body: "Dokimantasyon lojisyèl dwe gen enstalasyon, konfigirasyon, itilizasyon, depanaj, mesaj erè, ak egzanp. Mete vèsyon lojisyèl, sistèm operasyon, dat, ak sous. Si gen kòd, pa tradui mo kle kòd yo; eksplike yo an kreyòl bò kote yo."
  },
  {
    dir: "data/tier2_specialized/technology_digital/coding_tutorials",
    title: "Leson Kòd",
    body: "Leson kòd yo dwe montre konsèp pwogramasyon, egzanp, erè komen, ak bon pratik. Lang kreyòl la dwe eksplike lojik la klè: varyab, fonksyon, kondisyon, bouk, API, bazdone, tès, ak deplwaman. Chak leson bezwen nivo: debutan, mwayen, oswa avanse."
  },
  {
    dir: "data/tier2_specialized/technology_digital/digital_services_guides",
    title: "Gid Sèvis Dijital",
    body: "Gid sa yo dwe ede moun sèvi ak imel, depo nwaj, bank sou entènèt, modpas, sekirite kont, e-commerce, ak sèvis piblik dijital. Bay etap klè, avètisman kont fwod, ak mo itilizatè yo ap wè sou ekran an."
  },
  {
    dir: "data/tier2_specialized/finance_trading/banking_information",
    title: "Enfòmasyon Bank",
    body: "Fichye bank yo dwe kouvri kont, depo, retrè, frè, prè, enterè, transfè, kat, sèvis mobil, ak règleman. Lang lan dwe presi, paske itilizatè yo ka pran desizyon finansye sou baz enfòmasyon sa yo. Mete dat ak sous ofisyèl chak fwa sa posib."
  },
  {
    dir: "data/tier2_specialized/finance_trading/financial_news",
    title: "Nouvèl Finansye",
    body: "Nouvèl finansye yo dwe kouvri to chanj, enflasyon, bank, mache, remèt lajan, komès, ak endikatè ekonomik. Chak fichye dwe gen dat, sous, lajan ki site, ak si done yo se rapò, analiz, oswa opinyon."
  },
  {
    dir: "data/tier2_specialized/finance_trading/trading_guides",
    title: "Gid Komès Finansye",
    body: "Gid komès yo dwe esplike aksyon, forex, kripto, risk, pòtfolyo, stop-loss, take-profit, likidite, ak divèsifikasyon. Pa fè pwomès pwofi. Chak dokiman dwe gen avètisman risk epi li dwe sèvi ak egzanp ki klè pou moun ann Ayiti ak nan dyaspora."
  },
  {
    dir: "data/tier2_specialized/finance_trading/cryptocurrency_defi",
    title: "Kriptomonnen Ak DeFi",
    body: "Materyèl sa a dwe esplike bous, kle prive, seed phrase, tranzaksyon, frè rezo, kontra entelijan, echanj, staking, ak risk fwod. Lang lan dwe fasil pou debutan, men ase egzak pou pa kreye move konpreyansyon."
  },
  {
    dir: "data/tier2_specialized/healthcare/medical_information",
    title: "Enfòmasyon Medikal",
    body: "Dokiman medikal yo dwe kouvri sentòm, maladi, prevansyon, tretman, medikaman, nitrisyon, ak lè pou chèche swen. Pa prezante enfòmasyon an kòm dyagnostik pèsonèl. Mete sous medikal serye, dat, ak nivo revizyon."
  },
  {
    dir: "data/tier2_specialized/healthcare/public_health",
    title: "Sante Piblik",
    body: "Sante piblik kouvri vaksen, epidemi, dlo, ijyèn, maladi kontajye, kanpay kominotè, ak avètisman. Lang lan dwe klè pou gran piblik, ak mesaj ki ka sèvi nan radyo, afich, lekòl, legliz, ak sant kominotè."
  },
  {
    dir: "data/tier2_specialized/healthcare/healthcare_access",
    title: "Aksè Swen Sante",
    body: "Fichye sa yo dwe ede moun konprann lopital, klinik, sèvis ijans, pri, asirans, randevou, medikaman, ak dosye medikal. Mete zòn jewografik, kalite sèvis, ak enfòmasyon pratik san mete done pèsonèl pasyan."
  },
  {
    dir: "data/tier2_specialized/healthcare/traditional_medicine",
    title: "Medsin Tradisyonèl",
    body: "Katab sa a dwe trete remèd fèy, pratik fanmi, konesans granmoun, ak tradisyon byennèt avèk respè. Li dwe separe temwayaj kiltirèl ak prèv medikal. Pa ankouraje moun ranplase swen medikal ijans ak remèd ki pa verifye."
  },
  {
    dir: "data/tier3_enrichment/literature_culture/books_literary_works",
    title: "Liv Ak Travay Literè",
    body: "Literati bay modèl bèl fraz, imaj, emosyon, ak ritm. Fichye yo dwe respekte dwa otè. Mete otè, tit, dat, lisans, jan literè, epi si tèks la se powèm, istwa kout, woman, esè, oswa pyès teyat."
  },
  {
    dir: "data/tier3_enrichment/literature_culture/historical_accounts",
    title: "Kont Istorik",
    body: "Kont istorik yo dwe kouvri endepandans, peryòd kolonyal, lidè, mouvman sosyal, kominote, ak evènman resan. Kenbe sous la klè, epi separe istwa dokimante ak memwa pèsonèl oswa opinyon."
  },
  {
    dir: "data/tier3_enrichment/literature_culture/folklore_stories",
    title: "Kont Ak Lejann",
    body: "Kont, lejann, Bouki ak Malis, istwa lakou, ak pawòl granmoun ede modèl la aprann imajinasyon kreyòl. Kenbe ton oral la lè li natirèl, men bay metadata sou rejyon, moun ki rakonte, ak kontèks kiltirèl."
  },
  {
    dir: "data/tier3_enrichment/literature_culture/music_entertainment",
    title: "Mizik Ak Amizman",
    body: "Katab sa a la pou revizyon mizik, entèvyou atis, nouvèl amizman, ak analiz kiltirèl. Pou pawòl chante, respekte dwa otè epi pa mete gwo pasaj ki pa gen pèmisyon. Konsantre sou deskripsyon, kontèks, ak vokabilè mizik."
  },
  {
    dir: "data/tier3_enrichment/education/textbooks",
    title: "Manyèl Lekòl",
    body: "Manyèl lekòl yo bay lang fòmèl, definisyon, egzèsis, ak eksplikasyon. Chak fichye dwe endike nivo klas, matyè, otè, piblikatè, lisans, ak dat. Kenbe chapit yo pwòp, epi make tablo oswa imaj ki pa antre nan tèks la."
  },
  {
    dir: "data/tier3_enrichment/education/academic_papers",
    title: "Atik Akademik",
    body: "Atik akademik yo dwe kouvri rechèch, metòd, rezilta, diskisyon, ak bibliyografi. Lang lan ka teknik, men metadata a dwe ede klase domèn nan. Mete rezime, mo kle, otè, enstitisyon, dat, ak kondisyon itilizasyon."
  },
  {
    dir: "data/tier3_enrichment/education/course_materials",
    title: "Materyèl Kou",
    body: "Materyèl kou ka gen plan leson, nòt, objektif aprantisaj, egzèsis, ak devwa. Chak fichye dwe klè sou nivo elèv la, sijè a, longè leson an, ak konpetans li vize devlope."
  },
  {
    dir: "data/tier3_enrichment/education/stem_content",
    title: "Kontni STEM",
    body: "STEM mande presizyon nan matematik, syans, teknoloji, ak jeni. Kenbe senbòl, fòmil, inite mezi, ak tèm teknik yo egzak. Eksplikasyon yo dwe an kreyòl klè, ak egzanp lokal lè sa posib."
  },
  {
    dir: "data/tier3_enrichment/radio_podcasts/news_broadcasting",
    title: "Transkripsyon Nouvèl Radyo",
    body: "Transkripsyon sa yo dwe fèt pa moun oswa byen revize pa moun. Kenbe non emisyon, estasyon, dat, animatè, envite, ak sijè. Retire bri, repete san sans, ak erè ASR, men pa retire ritm natirèl pale a nèt."
  },
  {
    dir: "data/tier3_enrichment/radio_podcasts/talk_shows",
    title: "Emisyon Pale Ak Entèvyou",
    body: "Talk show yo montre deba, entèripsyon, dakò, dezakò, blag, ak fason moun esplike opinyon yo. Make wòl chak moun lè sa posib: animatè, envite, moun ki rele, ekspè, oswa manm piblik la."
  },
  {
    dir: "data/tier3_enrichment/radio_podcasts/educational_programs",
    title: "Pwogram Edikatif Radyo",
    body: "Pwogram edikatif yo ka kouvri sante, lekòl, agrikilti, teknoloji, dwa, oswa ekonomi. Lang lan souvan mwatye fòmèl, mwatye konvèsasyon. Kenbe egzanp, kesyon, repons, ak definisyon ki itil pou fòmasyon modèl la."
  },
  {
    dir: "data/tier3_enrichment/radio_podcasts/entertainment_broadcasting",
    title: "Emisyon Amizman",
    body: "Emisyon amizman yo itil pou blag, mizik, lang popilè, entèvyou atis, ak reyaksyon piblik. Kenbe kontèks kiltirèl la, men evite pasaj ki vyole dwa otè. Metadata dwe endike jan mizik oswa kalite amizman an."
  },
  {
    dir: "data/tier3_enrichment/religion_spirituality/religious_texts",
    title: "Tèks Relijye",
    body: "Tèks relijye yo dwe trete ak respè. Mete sous, tradisyon relijye, dat, ak lisans. Kenbe lang lapriyè, predikasyon, meditasyon, ansèyman, ak pawòl kominotè san fè karikati oswa melanje tradisyon yo mal."
  },
  {
    dir: "data/tier3_enrichment/religion_spirituality/vodou_documentation",
    title: "Dokimantasyon Vodou",
    body: "Dokimantasyon Vodou dwe respekte pratik, moun, ak kominote yo. Pa prezante enfòmasyon sansib oswa sakre san pèmisyon. Mete kontèks kiltirèl, istorik, ak espirityèl, epi evite lang ki stigmatize oswa senplifye tradisyon an."
  },
  {
    dir: "data/tier3_enrichment/religion_spirituality/spiritual_teachings",
    title: "Ansèyman Espirityèl",
    body: "Ansèyman espirityèl yo ka gen meditasyon, konsèy lavi, etik, motivasyon, ak refleksyon. Lang lan dwe natirèl, respekte divèsite kwayans, epi make sous la. Tèks la itil pou aprann lang abstrè, emosyon, ak konsèy."
  },
  {
    dir: "data/tier4_blockchain/blockchain_cryptocurrency/dhtg_ecosystem",
    title: "Ekosistèm DHTG",
    body: "Dokiman DHTG yo dwe esplike objektif, itilizasyon, tranzaksyon, bous, frè, sekirite, ak relasyon ak ekonomi lokal. Kenbe tèm teknik yo konsistan, mete avètisman risk, epi make vèsyon dokiman an ak dat mizajou."
  },
  {
    dir: "data/tier4_blockchain/blockchain_cryptocurrency/blok_trading_guides",
    title: "Gid Komès BLOK",
    body: "Gid BLOK yo dwe kouvri achte, vann, kenbe, sekirite, risk mache, ak fason itilizatè yo verifye enfòmasyon. Pa bay pwomès pwofi. Chak gid dwe ekri an kreyòl klè, ak etap ki pa konfonn itilizatè debutan."
  },
  {
    dir: "data/tier4_blockchain/blockchain_cryptocurrency/blockchain_education",
    title: "Edikasyon Blòkchèn",
    body: "Materyèl edikasyon blòkchèn dwe esplike blòk, tranzaksyon, validasyon, nœud, kontra entelijan, DeFi, NFT, ak sekirite. Sèvi ak egzanp lokal tankou transfè lajan, resi, koperativ, ak dosye ki bezwen transparans."
  },
  {
    dir: "data/tier4_blockchain/blockchain_cryptocurrency/security_best_practices",
    title: "Bon Pratik Sekirite",
    body: "Sekirite se priyorite nan kripto. Fichye yo dwe esplike kle prive, seed phrase, modpas, phishing, fo sit, fo apèl, verifikasyon adrès, ak bakòp. Lang lan dwe bay avètisman klè san fè moun panike."
  },
  {
    dir: "data/tier4_blockchain/financial_markets/stock_trading",
    title: "Komès Aksyon",
    body: "Komès aksyon dwe kouvri pri, lòd, dividann, analiz, risk, pòtfolyo, nouvèl konpayi, ak mache k ap monte oswa bese. Mete diferans ant enfòmasyon edikatif ak konsèy finansye pèsonèl."
  },
  {
    dir: "data/tier4_blockchain/financial_markets/currency_forex",
    title: "Lajan Ak Forex",
    body: "Forex dwe esplike to chanj, pè lajan, goud, dola, frè, spread, risk, ak transfè entènasyonal. Kontèks Ayiti enpòtan anpil, paske to chanj lan afekte manje, gaz, lwaye, remèt lajan, ak biznis."
  },
  {
    dir: "data/tier4_blockchain/financial_markets/investment_guides",
    title: "Gid Envèstisman",
    body: "Gid envèstisman yo dwe esplike objektif, tan, risk, retou, divèsifikasyon, ekonomi, dèt, ak bidjè. Lang lan dwe pridan, edikatif, epi pa dwe pwomèt rezilta. Egzanp yo dwe adapte ak moun ki touche an goud oswa ki resevwa dola."
  },
  {
    dir: "data/tier4_blockchain/financial_markets/financial_news_analysis",
    title: "Analiz Nouvèl Finansye",
    body: "Analiz finansye dwe separe done, opinyon, ak previzyon. Chak fichye bezwen dat, sous, mache ki konsène, endikatè, ak limit analiz la. Mete avètisman lè enfòmasyon an ka chanje vit."
  },
  {
    dir: "data/tier4_blockchain/haiti_economic_context/local_business_practices",
    title: "Pratik Biznis Lokal",
    body: "Pratik biznis lokal yo kouvri konfyans, relasyon, negosyasyon, kredi enfòmèl, machann, depo, transpò, ak repitasyon. Tèks yo dwe montre kijan moun fè biznis nan lavi reyèl san jije oswa karikature kominote yo."
  },
  {
    dir: "data/tier4_blockchain/haiti_economic_context/import_export_economics",
    title: "Ekonomi Enpò Ak Ekspò",
    body: "Fichye sa yo dwe kouvri pò, ladwàn, taks, lisans, transpò, depo, machandiz, ak règleman. Mete mo teknik yo an kreyòl klè, ak egzanp sou pri, reta, risk, ak dokiman ki nesesè."
  },
  {
    dir: "data/tier4_blockchain/haiti_economic_context/agricultural_economics",
    title: "Ekonomi Agrikòl",
    body: "Ekonomi agrikòl dwe kouvri rekòt, pri, mache, kooperativ, angrè, irigasyon, transpò, depo, pèdi apre rekòt, ak ekspòtasyon. Egzanp yo dwe respekte konesans peyizan ak reyalite klima, tè, ak finansman."
  },
  {
    dir: "data/tier4_blockchain/haiti_economic_context/remittance_systems",
    title: "Sistèm Transfè Lajan",
    body: "Transfè lajan enpòtan pou fanmi, dyaspora, ak ekonomi lokal. Dokiman yo dwe esplike frè, to chanj, vitès, sekirite, sèvis, prèv tranzaksyon, ak fason moun konpare opsyon yo. Lang lan dwe senp, egzak, epi pratik."
  }
];

function fileNameForDir(dir) {
  return `${path.basename(dir)}.md`;
}

const creoleSegments = {
  data: "done",
  tier1_foundation: "nivo1_fondasyon",
  tier2_specialized: "nivo2_espesyalize",
  tier3_enrichment: "nivo3_anrichisman",
  tier4_blockchain: "nivo4_blokchen",
  news_archives: "achiv_nouvel",
  haiti_libres: "haiti_libre",
  matin_ht: "matin_ht",
  ayisyen_com: "ayisyen_com",
  social_media: "rezo_sosyal",
  facebook_posts: "piblikasyon_facebook",
  twitter_conversations: "konvesasyon_twitter",
  tiktok_captions: "tit_tiktok",
  forum_discussions: "diskisyon_fowom",
  reference_material: "materyel_referans",
  wikipedia_creole: "wikipedia_kreyol",
  dictionary_entries: "antre_diksyonè",
  educational_content: "kontni_edikatif",
  business_entrepreneurship: "biznis_antreprenarya",
  trade_guides: "gid_komes",
  business_blogs: "jounal_entenet_biznis",
  cooperatives: "koperativ",
  market_reports: "rapo_mache",
  government_legal: "leta_legal",
  constitution_laws: "konstitisyon_lwa",
  government_announcements: "anons_gouvenman",
  administrative_procedures: "pwosedi_administratif",
  legal_research: "rechèch_legal",
  technology_digital: "teknoloji_dijital",
  tech_blogs: "jounal_entenet_teknoloji",
  software_documentation: "dokimantasyon_lojisyel",
  coding_tutorials: "leson_kod",
  digital_services_guides: "gid_sevis_dijital",
  finance_trading: "finans_komes",
  banking_information: "enfomasyon_bank",
  financial_news: "nouvel_finansye",
  trading_guides: "gid_komes_finansye",
  cryptocurrency_defi: "kriptomonnen_finans_desantralize",
  healthcare: "swen_sante",
  medical_information: "enfomasyon_medikal",
  public_health: "sante_piblik",
  healthcare_access: "akse_swen_sante",
  traditional_medicine: "medsin_tradisyonel",
  literature_culture: "literati_kilti",
  books_literary_works: "liv_travay_litere",
  historical_accounts: "kont_istorik",
  folklore_stories: "kont_lejann",
  music_entertainment: "mizik_amizman",
  education: "edikasyon",
  textbooks: "manyel_lekol",
  academic_papers: "atik_akademik",
  course_materials: "materyel_kou",
  stem_content: "syans_teknoloji_jeni_matematik",
  radio_podcasts: "radyo_ak_emisyon_odyo",
  news_broadcasting: "difizyon_nouvel",
  talk_shows: "emisyon_pale",
  educational_programs: "pwogram_edikatif",
  entertainment_broadcasting: "difizyon_amizman",
  religion_spirituality: "relijyon_espirityalite",
  religious_texts: "teks_relijye",
  vodou_documentation: "dokimantasyon_vodou",
  spiritual_teachings: "anseyman_espirityel",
  blockchain_cryptocurrency: "blokchen_kriptomonnen",
  dhtg_ecosystem: "ekosistem_dhtg",
  blok_trading_guides: "gid_komes_blok",
  blockchain_education: "edikasyon_blokchen",
  security_best_practices: "bon_pratik_sekirite",
  financial_markets: "mache_finansye",
  stock_trading: "komes_aksyon",
  currency_forex: "echanj_deviz_etranje",
  investment_guides: "gid_envestisman",
  financial_news_analysis: "analiz_nouvel_finansye",
  haiti_economic_context: "konteks_ekonomi_ayiti",
  local_business_practices: "pratik_biznis_lokal",
  import_export_economics: "ekonomi_enpo_ekspo",
  agricultural_economics: "ekonomi_agrikol",
  remittance_systems: "sistem_transfe_lajan",
  metadata: "metadone",
  vocabulary: "vokabile",
  logs: "jounal"
};

function toCreolePath(p) {
  return p
    .split("/")
    .map((segment) => creoleSegments[segment] || segment)
    .join("/");
}

function creoleFileNameForDir(dir) {
  return `${path.basename(toCreolePath(dir))}.md`;
}

function buildTreeMarkdown() {
  const allDirs = ["data", ...dataDirs].map(toCreolePath).sort();
  const lines = ["# Pyebwa Konplè Fichye Kreyòl", "", "Dokiman sa a montre estrikti travay la ak fichye .md ki te kreye pou chak branch done. Tout chemen yo ekri an kreyòl.", ""];
  for (const doc of leafDocs) {
    lines.push(`- ${toCreolePath(doc.dir)}/${creoleFileNameForDir(doc.dir)}`);
  }
  lines.push("", "## Katab Prensipal Yo", "");
  for (const dir of allDirs) {
    lines.push(`- ${dir}/`);
  }
  return lines.join("\n");
}

fs.mkdirSync(out, { recursive: true });
for (const dir of dataDirs) {
  mkdirp(toCreolePath(dir));
  write(path.join(toCreolePath(dir), ".gitkeep"), "");
}

for (const [file, content] of Object.entries(docs)) {
  write(file, content);
}

for (const doc of leafDocs) {
  write(path.join(toCreolePath(doc.dir), creoleFileNameForDir(doc.dir)), `# ${doc.title}

${doc.body}

## Metadata Obligatwa

- Sous:
- Dat ranmasaj:
- Dat piblikasyon:
- Domèn:
- Rejis lang:
- Kantite mo:
- Pousantaj kreyòl:
- Lisans:
- Nòt revizyon:

## Kontni

Kòmanse mete tèks kreyòl ayisyen verifye isit la. Chak nouvo dokiman dwe rete klè, byen òganize, epi ase long pou sèvi objektif domèn nan san ranpli espas ak pawòl ki pa itil.`);
}

write("PYEBWA.md", buildTreeMarkdown());

write("metadone/README.md", `# Metadone

Katab sa a la pou fichye metadata corpus la: sous, dat, lisans, domèn, kantite mo, nòt kalite, ak rezilta validasyon.`);

write("vokabile/README.md", `# Vokabilè

Katab sa a la pou endèks vokabilè, glosè domèn, frekans mo, ekspresyon, pwovèb, ak tèm teknik.`);

write("jounal/README.md", `# Jounal

Katab sa a la pou jounal tretman, jounal QA, fichye ki rejte, ak rapò validasyon.`);

console.log(`Generated Haitian Creole documentation in ${out}`);
