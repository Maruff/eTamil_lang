# qaLam — தளம்

Redis, in words rather than command strings.

Each function names what it does — `cEmi`, `etu`, `nIkku`, `oZRu_kUttu` — instead of asking the caller to remember SET, GET, DEL and INCR and to quote them correctly.

`etu` answers `சரி(இன்மை)` for a key that is not there rather than a `தவறு`: a missing key is an ordinary answer to a cache lookup, not a failure.

## Files

| File | What it holds | Functions |
|---|---|---|
| `retis.qmz` | Redis, in words rather than command strings | `cEmi` `kAlaqqutaZ_cEmi` `etu` `irukkiRaqA` `nIkku` `oZRu_kUttu` `muZ_cEr` `varicYp_pakuqi` `uyirppA` `illYyeZil_iyalpu` |
| `retis_cOqaZY.qmz` | tests for the client, against a server | `koNtuLLaqA_eLiqu` |

## uqavi — உதவி (worked examples)

`uqavi/` holds 10 runnable programs, one for each function above, named
after the function they demonstrate. Each shows the ordinary use and the
cases that are easy to get wrong, with the reasoning in English and Tamil.

They are run by `scripts/run_samples.sh`, so a sample that stops matching
its function fails rather than quietly going stale:

```
./scripts/run_samples.sh qaLam
```
