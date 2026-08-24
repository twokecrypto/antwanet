# Pwoje_A: Antwanèt LLM - Estrateji Tèks Kreyòl Ayisyen Pi
## Achitekti imèsyon lang konplè (domèn jeneral ak domèn espesyalize)

**Pwojè:** Antwanèt, LLM Ayiti-Kreyòl pou pale ak ekri kreyòl avèk bon jan flidite  
**Konsantrasyon:** Done tèks natif natal an kreyòl ayisyen, san melanj lang, ak yon sib 200GB+  
**Objektif:** Bati yon AI ki konprann epi ki sèvi ak kreyòl ayisyen natirèl nan lavi chak jou, sante, edikasyon, kilti, biznis, leta, teknoloji, finans, komès mache, ak blòkchèn  
**Dènye mizajou:** Jen 2026

---

## IX. Estrikti Òganizasyon Done

### A. Achitekti katab

```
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
```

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
- Fè bakòp regilye apre chak gwo etap.
