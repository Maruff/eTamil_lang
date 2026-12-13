# oruwkiNYppu — ஒருங்கிணைப்பு

Integration with Azure DevOps: keeping a PMO's tasks and a team's work items the same work, without either side re-keying it and without the two fighting over who changed what last.

Most of a two-way sync is not the HTTP call. It is deciding which status is which state when every process names its states differently (`varYpatam.qmz` falls back on the five fixed state categories); refusing, visibly, writes to fields the other side does not own (`pula_urimY.qmz`); not applying our own change when it comes back as a service hook (`varavu.qmz`); sending parents before children and retrying the right failures the right way (`aZuppu_varicY.qmz`, `mItci.qmz`); and not overwriting a teammate's edit made a second earlier (the `/rev` test in `ottu.qmz`). The REST client in `ajUr.qmz` is the small part, and it gives every failure one shape so the outbox handles them all the same way.

Task statuses and priorities are the ones in `../qittam/paNi.qmz`. Nothing here reads the clock or makes up a random number: the current time and the retry jitter are arguments, so every decision can be replayed in a test.

## Files

| File | What it holds | Functions |
|---|---|---|
| `aZuppu_varicY.qmz` | அனுப்பு வரிசை: the outbox | `aZuppu_uruppati_Akku` `varicYyil_uLLaqA` `aZuppaq_qayArAZavY` `aZuppiyaqAkap_paqi` `qOlviyYp_paqi` |
| `ajUr.qmz` | அஜூர்: the Azure DevOps REST client | `ajUr_paqippu` `ajUr_iNYppu_Akku` `ajUr_qalYppukaL` `qitta_urali` `paNiyuruppati_urali` `ajUr_aZuppu` `paNiyuruppatiyYp_peRu` `paNiyuruppatiyY_uruvAkku` `paNiyuruppatiyYq_qiruqqu` `viZAvY_Ottu` |
| `kYrEkY.qmz` | கைரேகை: fingerprints and idempotency keys | `nilYyAZa_vativam` `kYrEkY` `orumuRYk_kuRi` `kYrEkY_oZRA` |
| `mItci.qmz` | மீட்சி: retrying a call that failed | `aqika_muyaRcikaL` `mEl_kAqqiruppu` `mIL_muyalaqqakkaqA` `kAqqiruppu_notikaL` `kYvitalAmA` |
| `oruwkiNYppu_cOqaZY.qmz` | tests for the integration modules | — |
| `ottu.qmz` | ஒட்டு: JSON Patch bodies for work items | `ottuc_ceyal` `pula_ottu` `qiruqqac_cOqaZY` `peRROr_ottu` `kuRiccoRkaLY_iNY` `paNi_ottukaL` `ottukaL_cariyA` |
| `pula_urimY.qmz` | புல உரிமை: which side owns each field | `pula_urimY_Akku` `iyalpu_urimYkaL` `urimYyALar` `varavYp_piri` `aZuppavENtiyavY` |
| `varavu.qmz` | வரவு: service hooks and echoes | `varavu_mutivu` `kokkic_cIttu_cariyA` `kokki_nikazvYp_pati` |
| `varYpatam.qmz` | வரைபடம்: statuses, priorities, types, progress | `veLi_nilY_vEtpALarkaL` `nilYyiZ_vakYmY` `veLi_nilY` `uL_nilY` `muZZurimY_eN` `eNNilirunqu_muZZurimY` `vakY_viqi_Akku` `paNiyuruppati_vakY` `maNiyilirunqu_niRYvu` |
| `viZA.qmz` | வினா: WIQL for the reconciliation sweep | `qotakkaq_qEtal_nAtkaL` `viZA_mERkOL` `qEtal_qotakka_nAL` `mARiyavY_viZA` |

## uqavi — உதவி (worked examples)

`uqavi/` holds one runnable program for each function above, named
after the function it demonstrates. Each shows the ordinary use and the
cases that are easy to get wrong, with the reasoning in English and Tamil.
The ones that send a request point at `127.0.0.1:9`, which refuses at once, so
they run offline and show the failure shape a caller branches on.

They are run by `scripts/run_samples.sh`, so a sample that stops matching
its function fails rather than quietly going stale:

```
./scripts/run_samples.sh oruwkiNYppu
```
