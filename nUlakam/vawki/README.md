# vawki — வங்கி

Banking: interest, loans, and asset classification.

Simple, daily and compound interest, with the day-count convention as an argument rather than an assumption. Loan instalments and the amortisation schedule, and what it costs to settle early.

`coqqu.qmz` classifies an account by how long it has been overdue and says what has to be provided against it — with the rules dated, because the rules change and a past classification has to stay reproducible.

## Files

| File | What it holds | Functions |
|---|---|---|
| `coqqu.qmz` | சொத்து வகைப்பாடு (asset classification) | `viqimuRYkaLY_ERRu` `vakYppatuqqu` `oqukkItu` `caripArkkappatAqavY` `qotawkukiRaqA_eLiqu` |
| `coqqu_cOqaZY.qmz` | tests for asset classification | `vakY_peyar` |
| `kataZ.qmz` | கடன் (loans): the instalment, and the schedule | `mAqa_vikiqam` `mAqaq_qavaNY` `qavaNY_attavaNY` `moqqa_vatti` `moqqaq_qiruppi` `muZkUttiyE_atYqqAl` |
| `vatti.qmz` | வட்டி (interest) | `nAtkaL` `ANtup_pawku` `அடுக்கு` `eLiya_vatti` `nALAnqa_vatti` `kUttu_vatti` `muqirvuq_qokY` |
| `vawki_cOqaZY.qmz` | tests for interest and loans | — |

## uqavi — உதவி (worked examples)

`uqavi/` holds 18 runnable programs, one for each function above, named
after the function they demonstrate. Each shows the ordinary use and the
cases that are easy to get wrong, with the reasoning in English and Tamil.

They are run by `scripts/run_samples.sh`, so a sample that stops matching
its function fails rather than quietly going stale:

```
./scripts/run_samples.sh vawki
```
