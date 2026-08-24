# Pwoje_A: Antwanèt LLM - Estrateji Tèks Kreyòl Ayisyen Pi
## Achitekti imèsyon lang konplè (domèn jeneral ak domèn espesyalize)

**Pwojè:** Antwanèt, LLM Ayiti-Kreyòl pou pale ak ekri kreyòl avèk bon jan flidite  
**Konsantrasyon:** Done tèks natif natal an kreyòl ayisyen, san melanj lang, ak yon sib 200GB+  
**Objektif:** Bati yon AI ki konprann epi ki sèvi ak kreyòl ayisyen natirèl nan lavi chak jou, sante, edikasyon, kilti, biznis, leta, teknoloji, finans, komès mache, ak blòkchèn  
**Dènye mizajou:** Jen 2026

---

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
- Sante, biznis, relijyon, istwa, konvèzasyon, espò, podcast, pwovèb, mizik, edikasyon.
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
5. **Vokabilè:** objektif la se 50,000+ mo diferan ak ekspresyon natirèl.
