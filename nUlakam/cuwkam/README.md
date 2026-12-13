# cuwkam — சுங்கம்

Customs and trade documents.

The assessable value from price, freight and insurance, and the duty cascade where each tax is charged on a base that includes the one before it. Tariff headings and whether a code falls under one.

Also the e-way bill: whether a consignment needs one, how long it stays valid for the distance, and the shape of a GSTIN.

## Files

| File | What it holds | Functions |
|---|---|---|
| `cuwkam.qmz` | சுங்கம் (customs) and trade documents | `maqippitaqqakka_maqippu` `cuwkak_kaNakku` `qalYppu_cariyA` `eNkaLE` `aqqiyAyam` `porunqumA` `qEvYyA` `cellupati_nAtkaL` `vaziccIttu_caripAr` `jiesti_eN_cariyA` `jiesti_mAnilam` `muqal_iraNtu` |
| `cuwkam_cOqaZY.qmz` | tests for the duty cascade, tariff headings and the e-way bill | — |

## uqavi — உதவி (worked examples)

`uqavi/` holds 12 runnable programs, one for each function above, named
after the function they demonstrate. Each shows the ordinary use and the
cases that are easy to get wrong, with the reasoning in English and Tamil.

They are run by `scripts/run_samples.sh`, so a sample that stops matching
its function fails rather than quietly going stale:

```
./scripts/run_samples.sh cuwkam
```
