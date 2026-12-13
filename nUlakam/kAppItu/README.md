# kAppItu — காப்பீடு

Insurance: policy, premium and claim.

Premiums at a percentage or per thousand, loaded and discounted, and pro-rated for a short period. On the claim side, the excess the insured bears and the average clause, which reduces a claim in proportion when the sum insured was less than the true value.

`kOral_qIrvu` applies both in the right order, which is the part that is easy to get wrong.

## Files

| File | What it holds | Functions |
|---|---|---|
| `kAppItu.qmz` | காப்பீடு (insurance): policy, premium, claim | `muZYmam` `AyiraqqiRku_muZYmam` `ERRa_iRakkaqqutaZ` `kuRukiya_kAlam` `kazivukkup_piZ` `carAcari_viqi` `kOral_qIrvu` `kOral_illA_calukY` `niluvYk_kOralkaL` |
| `kAppItu_cOqaZY.qmz` | tests for policy, premium and claim | — |

## uqavi — உதவி (worked examples)

`uqavi/` holds 9 runnable programs, one for each function above, named
after the function they demonstrate. Each shows the ordinary use and the
cases that are easy to get wrong, with the reasoning in English and Tamil.

They are run by `scripts/run_samples.sh`, so a sample that stops matching
its function fails rather than quietly going stale:

```
./scripts/run_samples.sh kAppItu
```
