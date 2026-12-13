# kaNakkiyal — கணக்கியல்

Double-entry bookkeeping: the chart of accounts, the ledger, and the statements that come out of it.

The ledger refuses an unbalanced transaction rather than posting it and leaving someone to find it later. Everything above it — the trial balance, the income statement, the balance sheet — is derived from postings rather than stored, so the statements cannot disagree with the ledger they came from.

Also here: GST on transactions, the rate that applied on a given date, depreciation, payroll, period close, and multi-company and multi-currency support.

## Files

| File | What it holds | Functions |
|---|---|---|
| `Uqiyam.qmz` | ஊதியம் (payroll) | `moqqac_campaLam` `nAtkaLukku_ERpa` `varamputaZ_pawkaLippu` `qakuqikkuL_pawkaLippu` `patinilY_vari` `paNikkotY` `campaLac_cIttu` |
| `aRikkYkaL.qmz` | அறிக்கைகள் (financial statements) | `இருப்பாய்வு` `வருமான_அறிக்கை` `இருப்புநிலை` `kAla_varumAZa_aRikkY` `nAL_iruppunilY` `kAla_iruppAyvu` `kaNakku_aRikkY` `paNappuzakka_aRikkY` `iruppAyvu_accitu` `varumAZa_aRikkY_accitu` `iruppunilY_accitu` |
| `coqqu_Uqiyam_cOqaZY.qmz` | tests for depreciation and payroll | — |
| `kAlam.qmz` | காலம் (reporting periods) | `kAlam_Akku` `inqiya_ANtu` `nAtkAtti_ANtu` `kAlaqqil_uLLaqA` `varYyilA` `kAlam_vivaram` |
| `kaNakkukaL.qmz` | கணக்குகள் (chart of accounts) | `vakY_coqqu` `vakY_poRuppu` `vakY_pawku` `vakY_varuvAy` `vakY_celavu` `kaNakku_Akku` `cellupatiyA` `paRRu_iyalpA` `iruppunilYkkAZaqA` `kaNakku_qEtu` `vakYyAl_vatikattu` |
| `mutippu.qmz` | ஆண்டு முடிப்பு (period close) | `mutippu_parivarqqaZY` `ANtY_muti` `mutikkappattaqA` |
| `niRuvaZam.qmz` | நிறுவனம் and நாணயம் | `niRuvaZam_Akku` `niRuvaZaqqutaZ_paqivitu` `niRuvaZa_vatikattu` `nANayam_Akku` `mARRu_vikiqam_Akku` `atippatYkku_mARRu` `vERupAttuq_qokY` `aZZiya_vERupAtu` |
| `oqukkItu.qmz` | ஒதுக்கீடு (assignment / clearing) | `oqukkItu_Akku` `oqukkappatta_moqqam` `payaZpatuqqappattaqu` `niluvYq_qokY` `oqukku` `niluvYp_pattiyal` `vayaqu_attavaNY` `vayaqu_attavaNY_accitu` |
| `pErEtu.qmz` | பேரேடு (the ledger) | `varicY_Akku` `paRRu_varicY` `varavu_varicY` `parivarqqaZY_Akku` `moqqa_paRRu` `moqqa_varavu` `camanilYyA` `paqivitu` `kaNakku_iruppu` `kaNakku_paqivukaL` `kAlam_vatikattu` `varY_vatikattu` `parivarqqaZY_qokY` `parivarqqaZY_nAL` `parivarqqaZY_eNkaL` |
| `qEymAZam.qmz` | தேய்மானம் (depreciation) | `nErkOttu_ANtu` `nErkOttu_vikiqam` `kuRYyum_ANtu` `pakuqi_ANtu` `nErkOttu_attavaNY` `kuRYyum_attavaNY` `moqqaq_qEyvu` `qokuqi_qEyvu` |
| `vari.qmz` | வணிகவரி (GST) on transactions | `vari_vikiqam_Akku` `vari_qokY` `variyutaZ_moqqam` `atippatYyY_piri` `mAnila_pirippu` `viRpaZY_parivarqqaZY` `koLmuqal_parivarqqaZY` `paNam_peRu` `paNam_celuqqu` `rokka_viRpaZY` `rokka_koLmuqal` `varavu_kuRippu` `paRRu_kuRippu` `eqir_paqivu` `qotakka_iruppu` |
| `vari_cOqaZY.qmz` | tests for the GST module | — |
| `vari_vikiqam.qmz` | finding the rate that applied | `vikiqam_qEtu` `patikaLY_ERRu` `pati_vari_kaNakkitu` `uL_mAnilamA` `mAnilap_peyar` `mAnilawkaL` `caripArkkappatAqa_vikiqawkaL` |
| `vari_vikiqam_cOqaZY.qmz` | tests for finding the rate that applied | — |

`vari_vikiqam.qmz` answers "what rate applied *then*", which is a different question from "what rate applies now" and the one an amended return actually needs.

## uqavi — உதவி (worked examples)

`uqavi/` holds 99 runnable programs, one for each function above, named
after the function they demonstrate. Each shows the ordinary use and the
cases that are easy to get wrong, with the reasoning in English and Tamil.

They are run by `scripts/run_samples.sh`, so a sample that stops matching
its function fails rather than quietly going stale:

```
./scripts/run_samples.sh kaNakkiyal
```
