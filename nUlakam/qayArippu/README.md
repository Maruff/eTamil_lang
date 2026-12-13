# qayArippu — தயாரிப்பு

Product management: the versions a product ships, how long each is supported, and the features promised to customers for a date.

A version is major.minor.patch with the major as the platform, and versions compare as numbers — 6.10.0 comes after 6.9.4, which a text comparison gets backwards. A version is current until one supersedes it and supported for a window after. A release commitment is judged on two questions, and `vAkkuRuqi.qmz` answers both from the register: was it delivered by the date, and when it slipped, was the customer told before the target passed rather than after.

Lifecycles here are held in `natappu_nilY`, the field `../qittam/nilYmARRam.qmz` moves, so a team that wants a register's transitions enforced writes the machine as data and uses the same calls as change control.

## Files

| File | What it holds | Functions |
|---|---|---|
| `paqippu.qmz` | பதிப்பு: versions and their support life | `iyalpu_Aqaravu_mAqawkaL` `paqippYp_pati` `paqippY_ezuqu` `paqippukaLY_oppitu` `paqippY_uyarqqu` `aqE_qaLamA` `Aqaravu_nilY` |
| `qayArippu_cOqaZY.qmz` | tests for the product management modules | — |
| `vAkkuRuqi.qmz` | வாக்குறுதி: release commitments to customers | `vAkkuRuqi_Akku` `uriya_nAL` `vAkkuRuqi_qiRanqaqA` `vAkkuRuqi_katanqaqA` `aRivippu_qEvYyA` `aRivippu_qAmaqamA` `qeriviqqaqAkap_paqi` `vAkkuRuqi_eNNikkYkaL` |

## uqavi — உதவி (worked examples)

`uqavi/` holds one runnable program for each function above, named
after the function it demonstrates. Each shows the ordinary use and the
cases that are easy to get wrong, with the reasoning in English and Tamil.

They are run by `scripts/run_samples.sh`, so a sample that stops matching
its function fails rather than quietly going stale:

```
./scripts/run_samples.sh qayArippu
```
