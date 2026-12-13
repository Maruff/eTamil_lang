# nAtkAtti — நாட்காட்டி

Dates and working days.

`nAL.qmz` is the calendar itself: validity, leap years, month ends, adding months and years, quarters and financial years. It checks the shape of a date without asking the host, so the same code runs on a board with no clock.

`vElYnAL.qmz` adds a calendar of weekly offs and holidays, so "five working days from now" is a question that can be answered.

## Files

| File | What it holds | Functions |
|---|---|---|
| `caripArppu.qmz` | சரிபார்ப்பு: is this a date, and what is in it | `kAlaq_qotakkam` `nAL_vativamA` `nAL_cellupatiyA` `nAL_caripAr` `nALAka_vativamY` `nAL_Akku` `ANtYp_peRu` `mAqaqqYp_peRu` `nALYp_peRu` `nettANtA` `mAqa_nAtkaL` |
| `mAqam.qmz` | மாதம்: month ends, and arithmetic in months and years | `mAqa_muqal` `mAqa_iRuqi` `mAqa_iRuqiyA` `mAqawkaLYk_kUttu` `ANtukaLYk_kUttu` `mutinqa_mAqawkaL` `mutinqa_ANtukaL` `pakuqi_mAqawkaL` `munqYyaqu` `pinqYyaqu` |
| `nAL.qmz` | நாள், the calendar itself | — |
| `nAtkAtti_cOqaZY.qmz` | tests for the calendar | — |
| `vAram.qmz` | வாரம்: weekdays, quarters and the financial year | `vAranAL` `vAranAL_peyar` `niqiyANtiZ_qotakka_ANtu` `kAl_ANtu_eN` |
| `vElYnAL.qmz` | வேலைநாள் (working days) | `qEtal_ellY` `nAtkAtti_Akku` `pattiyalil_uLLaqA` `vAra_OyvA` `vitumuRYyA` `vElY_nALA` `vElY_vAram_uLLaqA` `atuqqa_vElY_nAL` `munqYya_vElY_nAL` `nakarqqi_vElY_nAL` `vElY_nAtkaLYk_kUttu` `vElY_nAtkaLY_eNNu` `mutivu_nAL` `paNi_attavaNY` `uruttu` |

## uqavi — உதவி (worked examples)

`uqavi/` holds 40 runnable programs, one for each function above, named
after the function they demonstrate. Each shows the ordinary use and the
cases that are easy to get wrong, with the reasoning in English and Tamil.

They are run by `scripts/run_samples.sh`, so a sample that stops matching
its function fails rather than quietly going stale:

```
./scripts/run_samples.sh nAtkAtti
```
