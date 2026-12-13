# nErativari — நேரடிவரி

Direct tax: income, head by head, to the tax finally payable.

Income under each head with the set-off rules between them; Chapter VI-A deductions with their individual and combined ceilings; the slab computation with surcharge, marginal relief and cess; tax deducted at source; advance tax and the interest for paying it late; and deferred tax.

`varikkaNakku.qmz` can compare regimes, because which one costs less is a question about a particular person's income rather than a rule.

## Files

| File | What it holds | Functions |
|---|---|---|
| `kazivukaL.qmz` | கழிவுகள், Chapter VI-A | `kazivu_Akku` `qaZi_varampu` `kUttuk_kazivukaL` `mIqamuLLa_itam` `naZkotYk_kazivu` `kazivukkuriya_varumAZam` `aZumaqikkaqqakka_kazivu` `izanqa_kazivu` `varumAZaqqY_vattamitu` `moqqa_varikkuriya_varumAZam` |
| `mUlavari.qmz` | மூலவரி, tax deducted at source | `pirivu_Akku` `pitikka_vENtumA` `pitiqqa_atippatY` `payaZpatum_vIqam` `vari_nIkkiya_atippatY` `pitiqqaq_qokY` `ANtup_pitiqqam` `muzu_mAqawkaL` `pitikkAqa_vatti` `celuqqAqa_vatti` `campaLa_pitiqqam` `vattiq_qokY` |
| `muZvari.qmz` | முன்வரி, advance tax and the interest for | `maqippitta_vari` `katamY_uLLaqA` `mUqqavar_vilakku` `muZvariq_qavaNYkaL` `oRRYq_qavaNY_attavaNY` `qavaNY_varY_qEvY` `qavaNY_attavaNYyY_Akku` `vattikkuriya_atippatY` `mAqawkaLAka` `qavaNY_vatti` `kuRYpAttu_vatti` `qAmaqaq_qAkkal_vatti` `celuqqa_vENtiyaqu` |
| `nErativari_cOqaZY.qmz` | tests for the direct tax modules | — |
| `oqqivari.qmz` | ஒத்திவரி, deferred tax under Ind AS 12 | `vari_atippatY_coqqu` `vari_atippatY_poRuppu` `qaRkAlika_vERupAtu` `vERupAttu_vakY` `oqqivarik_kaNakku` `oqqivariyYq_qirattu` `awkIkarikkaqqakka_coqqu` `izappiZ_oqqivari` `ItuceyyalAmA` `oqqivari_mARRam` `moqqa_varic_celavu` `niranqara_qAkkam` `vIqa_oppuravu` |
| `varikkaNakku.qmz` | வரிக்கணக்கு, total income to tax payable | `atippatY_vari` `qaLLupatiyYk_kaNakkitu` `mElvari_pati` `mElvari_vikiqam` `mElvari_qokY` `viLimpu_nivAraNam` `kazivu_vari` `variyY_vattamitu` `variyYk_kaNakkitu` `muRYyY_Akku` `muRYyiZ_vari` `muRYkaLY_oppitu` |
| `varumAZam.qmz` | வருமானம், head by head | `campaLa_varumAZam` `nikara_ANtu_maqippItu` `vAtakYc_coqqu_varumAZam` `conqa_vIttu_varumAZam` `vIttu_izappY_Itucey` `kuRukiya_kAlamA` `kuRiyIttuc_celavu` `mUlaqaZa_AqAyam` `vilakkiya_AqAyam` `Ittu_viqikaL` `Ituceyya_mutiyumA` `qalYppu_Akku` `IttYc_cey` `moqqa_varumAZam` `qalYppYq_qEtu` `izappuq_qalYppukaL` |

## uqavi — உதவி (worked examples)

`uqavi/` holds 76 runnable programs, one for each function above, named
after the function they demonstrate. Each shows the ordinary use and the
cases that are easy to get wrong, with the reasoning in English and Tamil.

They are run by `scripts/run_samples.sh`, so a sample that stops matching
its function fails rather than quietly going stale:

```
./scripts/run_samples.sh nErativari
```
