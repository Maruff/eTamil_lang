# vaLam — வளம்

Resources, what they cost, and how that cost reaches the ledger.

A resource has a rate that changes over time, so `vikiqaqqYq_qEtu` asks which rate was in force on a date rather than which is current. Timesheets carry a state, and only approved entries are costed.

`paqivu.qmz` posts the result: labour, materials, subcontract, overhead, revenue, invoicing, advances and the provision for a contract that will lose money.

## Files

| File | What it holds | Functions |
|---|---|---|
| `nEraqqAL.qmz` | நேரத்தாள், the timesheet | `nEra_uLLItu` `uLLIttYc_caripAr` `nAL_moqqa_maNikaL` `mikYp_paqivA` `nilY_mARRam_cariyA` `nilYyY_mARRu` `ERRavY_mattum` `uLLIttYk_kaNakkitu` `qALYk_kaNakkitu` `paNikku_moqqam` `kattaNa_maNikaL` `vaLaqqukku_moqqam` |
| `paqivu.qmz` | பதிவு, project cost into the ledger | `natappuk_kaNakkuk_kuRi` `uzYppup_paqivu` `poruL_paqivu` `quNY_oppanqap_paqivu` `mElnilYp_paqivu` `varuvAyp_paqivu` `vilYppattiyal_paqivu` `muZpaNap_paqivu` `natta_oqukkIttup_paqivu` `Ittiya_celavu` `kAlam_varY_celavu` `celavY_oppitu` |
| `vaLam.qmz` | வளம், resources and what they cost | `vaLam_Akku` `vikiqap_paqivu` `vikiqaqqYq_qEtu` `mElaqika_vikiqam` `kAlaq_qiRaZ` `kitYkkum_maNikaL` `payaZpAttu_vikiqam` `kattaNa_vikiqam` `vaLaqqYq_qEtu` |
| `vaLam_cOqaZY.qmz` | tests for resources, timesheets and posting | — |

## uqavi — உதவி (worked examples)

`uqavi/` holds 33 runnable programs, one for each function above, named
after the function they demonstrate. Each shows the ordinary use and the
cases that are easy to get wrong, with the reasoning in English and Tamil.

They are run by `scripts/run_samples.sh`, so a sample that stops matching
its function fails rather than quietly going stale:

```
./scripts/run_samples.sh vaLam
```
