# atippatY — அடிப்படை

The fundamentals. Arrays, strings, records and arithmetic — the four things almost every other folder imports before it does anything of its own.

Nothing here knows about money, dates or accounting. That is deliberate: a helper that knows what a rupee is cannot be used to sort a list of pin numbers, and `kaNiqam.qmz` is imported by 57 files precisely because it does not.

Some of what used to live here now lives in the host. `பிரி`, `ஒன்றிணை` and `மாற்று` left `col.qmz`, and `புலம்_உள்ளதா` and `புலம்_அல்லது` left `poruL.qmz`, because a function defined here shadows a builtin of the same name. Each file records what went and why.

## Files

| File | What it holds | Functions |
|---|---|---|
| `aNi.qmz` | அணி (array) helpers | `uLLaqA` `itam_kAN` `qalYkIz` `vettu` `pulam_etu` `kAliyA` `pulaqqAl_vatikattu` `ovvoZRukkum` `vatikattu` `mati` `aNi_nirappu` |
| `aNi_cOqaZY.qmz` | tests for map, filter and fold | `iratti` `mEl_uLLavY` |
| `col.qmz` | சரம் (string) helpers | `ezuqqu` `quNtu` `qEtu` `koNtuLLaqA` `qotawkukiRaqA` `mutikiRaqA` `ozuwku` `qirumpaccey` `itamirunqu_nirappu` |
| `eNkaL.qmz` | எண்கள் (numbers): the operations on one or two of them | `muzumaqippu` `ciRiyaqu` `periyaqu` `muzu_eNNA` `mIqi` |
| `kaNiqam.qmz` | கணிதம் (math) helpers | — |
| `poruL.qmz` | பொருள் (record) helpers | `pulawkaL` `maqippItukaL` `kAliyA_paqivEtu` |
| `qokuppu.qmz` | தொகுப்பு (aggregates): reading one number out of many | `kUttu` `carAcari` `mikacciRiyaqu` `mikapperiyaqu` |
| `vikiqam.qmz` | விகிதம் (rates): percentages and arithmetic that lands on the paisa | `caqavIqam` `vattak_kazi` `kuRYyAk_kazi` `vattap_pawku` `vattap_perukku` `nAL_vikiqam` `vatta_mAqawkaL` |

`aNi.qmz`'s last three take a `செயல்` as a value — map, filter and fold. They were impossible until functions were values, and the loops written before them are left as they are.

## uqavi — உதவி (worked examples)

`uqavi/` holds 41 runnable programs, one for each function above, named
after the function they demonstrate. Each shows the ordinary use and the
cases that are easy to get wrong, with the reasoning in English and Tamil.

They are run by `scripts/run_samples.sh`, so a sample that stops matching
its function fails rather than quietly going stale:

```
./scripts/run_samples.sh atippatY
```
