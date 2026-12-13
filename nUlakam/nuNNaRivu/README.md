# nuNNaRivu — நுண்ணறிவு

Retrieval and language-model support, written in eTamil.

The same reasoning as the rest of `nUlakam`: if building an assistant for
eTamil required a different language, the claim that eTamil is sufficient for
the frameworks built on it would be false. Everything here is ordinary eTamil
over the host's arithmetic, strings and HTTP.

```etamil
இறக்கு "nUlakam/nuNNaRivu/coRpiri.qmz";
இறக்கு "nUlakam/nuNNaRivu/coRqEtal.qmz";

ஆவணங்கள் = [
    AvaNam_Akku("aNi", qEtal_paqawkaL("qalYkIz — reverse an array")),
    AvaNam_Akku("vari", qEtal_paqawkaL("vari_qokY — how much GST on an amount"))
];
குறியீட்டு = kuRiyIttu_Akku(ஆவணங்கள்);

ஒவ்வொரு பொருத்தம் இல் poruqqawkaL(குறியீட்டு, qEtal_paqawkaL("reverse an array")) {
    அச்சு பொருத்தம்.குறி;                     // aNi
}
```

## What this is for

Answering "which part of the documentation answers this question?" — and then,
optionally, asking a model to phrase the answer. The two halves are separate on
purpose. Retrieval alone is useful and costs milliseconds; generation is the
slow part and must never be required for the library to be of use.

## Modules

| File | Contents |
|---|---|
| `coRpiri.qmz` | text into terms — `pirippAZkaL` `pirippAZA` `iyalpAkku` `paqawkaL` `niRuqqup_paqamA` `poruLuLLavY` `qaZippaqawkaL` `qEtal_paqawkaL` |
| `eNNikkY.qmz` | counting terms — `AvaNam_Akku` `paqa_aqirveN` `eqqaZY_muRY` `AvaNa_aqirveN` `qaZiqqavY_uLLUr` `carAcari_AvaNa_nILam` `kuRiyIttu_Akku` |
| `coRqEtal.qmz` | relevance by shared words, BM25 — `kE1` `pi` `qalYkIz_aqirveN` `AvaNa_maqippeN` `poruqqawkaL` `ciRanqavY` |
| `muzuqqEtal.qmz` | full-text search on an index, BM25 through FTS5 — `peyar_cariyA` `col_qappi` `muZZottAkku` `viZaval_Akku` `viZaval_varicY` `attavaNY_Akku` `AvaNam_itu` `etYp_patti` `muzup_poruqqam` `AvaNa_eNNikkY` |
| `colvativam.qmz` | the other spellings of a name — `attavaNYyY_nirappu` `vERu_vativawkaL` `virinqa_paqawkaL` `peyarA` |
| `colvativam_qaravu.qmz` | **generated** — the 299 names with more than one spelling — `vativak_kuzukkaL` |
| `qicYyaZ.qmz` | vector arithmetic — `puLLip_perukkam` `qicY_aLavu` `orumYppatuqqu` `kOcYZ_oRRumY` `kUttuq_qicYyaZ` `matawkAkku` `carAcariq_qicYyaZ` |
| `oRRumY.qmz` | finding by meaning — `poqinqa_AvaNam` `aNmYyavY` `akalam_oqqaqA` `varampukkuL_aNmYyavY` |
| `iNYppu.qmz` | merging rankings — `kE_mARili` `pawkaLippu` `iNY_qaravaricYkaL` `iraNtY_iNY` `vakY_etY_payaZpatuqqu` |
| `qaravaricY.qmz` | ranking scored results — `maqippeN_peRu` `varicYppatuqqu` `muqal_cila` `varampukku_mEl` `mElOwkiyaqA` `itam_kuRi` `maqippeN_cEr` |
| `quNtAkkam.qmz` | splitting documents — `paqqikaLAka` `varikaLAka` `aLavukkERpaq_quNtAkku` `paqqikaLY_oZRiNY` `AvaNaqqYq_quNtAkku` |
| `utpoqippu.qmz` | text into vectors — `iyalpu_mukavari` `iyalpu_mAqiri` `urY_qayAri` `kOrikkY_utal` `paqilYp_piri` `poqi` `oZRYp_poqi` `cEvY_iyawkukiRaqA` |
| `urYyAkkam.qmz` | asking a model — `uLLUr_vazawkunar` `iyalpu_iNYyavazi` `iyalpu_mozi_mAqiri` `aqikapatcac_coRkaL` `vazawkunar_Akku` `uLLUr_vazawkunar_Akku` `qiRavukOl_qEvYyA` `qalYppukaLY_Akku` `kOrikkY_utalY_Akku` `paqiliRuppYp_piri` `uruvAkku` `kitYkkiRaqA` |
| `kELvi.qmz` | putting the question — `aqikapatca_mERkOLkaL` `oru_mERkOLiZ_nILam` `mERkOL_Akku` `curukku` `piZpulam_Akku` `aRivuRuqqal` `qUNtuqal_Akku` `mERkOL_illAqa_paqil` |
| `aLavItu.qmz` | measuring whether it works — `cOqaZY_Akku` `kaNtupitiqqa_itam` `qalYkIz_itam` `carAcari_qalYkIz_itam` `eqqaZY_muqal_cilavaRRil` `kaNtupitippu_vikiqam` `mutivukaLYq_qoku` |
| `matakkY.qmz` | logarithms — `iraNtiZ_matakkY` `iraNtiZ_atippatY_matakkY`. `இயற்கை_மடக்கை` and `பத்தின்_மடக்கை` are host builtins now |

## How they fit together

```
                    coRpiri  ──terms──►  eNNikkY  ──counts──►  coRqEtal ─┐
  a document                                                 (by word)   │
       │                                                                 ├─► iNYppu ─► qaravaricY
       │                                                                 │   (merge)     (rank)
  quNtAkkam ──chunks──► utpoqippu ──vectors──►  oRRumY  ──────────────────┘
                                             (by meaning)
                                                                         │
                                    kELvi ◄── the winning chunks ────────┘
                                      │
                                      ▼
                                  urYyAkkam ──► the phrased reply
                                                        │
                                              aLavItu ◄─┘  measures the whole path
```

`matakkY.qmz` sits underneath `coRqEtal.qmz`; `qicYyaZ.qmz` underneath
`oRRumY.qmz`.

## Why both kinds of search

They fail in different places, and each covers the other.

Word matching cannot find what shares no word with the question. "How do I
connect to postgres" and a function named `qaLam_iNY` have nothing in common
as text, so `coRqEtal.qmz` will never return it however it is tuned.

Meaning matching does not know what is rare. It has no notion that `அணி`
distinguishes a document while `the` does not, so a question whose exact term
appears in one place can still be answered with something vaguely related.

`iNYppu.qmz` runs both and rewards agreement — which is also why adding a
third, weaker retriever tends to make results *worse*: it dilutes the
agreement of the two that work.

## The constants, and how to change them

Each is a function rather than a literal so it is named where it is used, and
none should be changed without measuring:

| Constant | Where | What it controls |
|---|---|---|
| `kE1` = 1.2 | `coRqEtal.qmz` | how fast repeated terms stop helping |
| `pi` = 0.75 | `coRqEtal.qmz` | how strongly document length is normalised |
| `kE_mARili` = 60 | `iNYppu.qmz` | how much better rank 1 is than rank 2 |
| `aqikapatca_mERkOLkaL` = 3 | `kELvi.qmz` | how much material the model is shown |
| `aqikapatcac_coRkaL` = 160 | `urYyAkkam.qmz` | reply length, and most of the wait |

`aLavItu.qmz` exists so that changing any of them is an experiment rather than
an opinion. Keep two sets of questions: one written while diagnosing failures,
and one written independently and phrased differently. When they disagree,
believe the second — the first has usually had its wording copied into the
documentation it is scoring.

## Talking to a model

`utpoqippu.qmz` and `urYyAkkam.qmz` default to Ollama on `127.0.0.1`. Nothing
leaves the machine, and no account is needed to use any of this.

`urYyAkkam.qmz` also accepts other providers through `vazawkunar_Akku`, which
takes a key supplied by whoever is running the program. There is no default key
anywhere in this folder and no place one could be compiled in. A provider
needing a key that has not been given one fails before the request is made, so
the reason is "no key" rather than whatever the service returns.

Two mistakes are silent and worth stating plainly:

- **The same embedding model must index the documents and embed the questions.**
  Vectors from two models are unrelated coordinate systems. `akalam_oqqaqA` is
  there to be asked, because otherwise every comparison is skipped, the result
  is an empty list, and an empty list looks exactly like "nothing matched".
- **The text must be prepared identically both times.** Indexing with a title
  prepended and querying without it places the two sides by different rules.

## Reserved words

Several plain words cannot be used as names. `சொல்`, `உரை`, `தரவு`, `தலைப்பு`,
`இடம்`, `வரிசை`, `வரம்பு`, `முகவரி`, `பதில்`, `மதிப்பீடு`, `அணி` and `பொருள்`
are all keywords. Hence `பதம்` for a term, `சரம்` for a string, `தலைப்புரை`
for a title, `இடநிலை` for a position, `எல்லை` for a limit, `இணையவழி` for an
address and `பதிலிறுப்பு` for a response.

A reserved word used as a name does not fail where it is declared — it fails at
the first use, naming the word rather than the declaration.

## Precision

`இயற்கை_மடக்கை`, `பத்தின்_மடக்கை` and `வர்க்கமூலம்` are host builtins, computed on the
Decimal itself rather than through f64. They were series written in eTamil
until the host had them, and the series were accurate to about 28 digits, so
going through a binary float would have been a regression dressed as a
speed-up.

Two artifacts this page used to warn about are gone with them. `√25` is `5`,
not `5.000000000000000000000288615`, and `log10(1000)` is `3`, not
`3.0000000000000000000000000006` — the last needed its own builtin, because
`ln(x)/ln(10)` is not exact.

What is left in `matakkY.qmz` is the base-2 wrapper and the `ln 2` constant it
divides by, neither of which was ever the expensive part.

`coRqEtal.qmz` and `muzuqqEtal.qmz` compute the same BM25 and differ in where
the work happens. `coRqEtal.qmz` scores documents it is handed, which is right
when they are already in hand and few. `muzuqqEtal.qmz` keeps them in an FTS5
table and lets SQLite hold the inverted index, so a query touches the postings
for its own words rather than every document — which is what keeps a search
fast as a collection grows.

`colvativam_qaravu.qmz` is written by `scripts/generate_editor_support.py` from
the compiler's own token tables, so it cannot drift from what the language
accepts — and `generate_editor_support.py --check` fails if it does. Only names
with more than one spelling are in it: the standard library is Tamil-only, and
a group of one expands to nothing, which is the difference between 19 kB and
880 kB.

## uqavi — உதவி (worked examples)

`uqavi/` holds 101 runnable programs, one for each function above, named
after the function they demonstrate. Each shows the ordinary use and the
cases that are easy to get wrong, with the reasoning in English and Tamil.

They are run by `scripts/run_samples.sh`, so a sample that stops matching
its function fails rather than quietly going stale:

```
./scripts/run_samples.sh nuNNaRivu
```
