# cawkili — சங்கிலி

Hyperledger Fabric, through a REST gateway.

Queries and submissions to a chaincode, with the gateway's paths configurable because different gateways lay them out differently.

The part worth reading is `mOqalA`, which distinguishes a read-write conflict — two transactions touching the same key, where retrying is correct — from a real failure, where retrying just repeats the error. `mINtum_camarppi` uses it.

## Files

| File | What it holds | Functions |
|---|---|---|
| `fabric.qmz` | Hyperledger Fabric, through a REST gateway | `nuzYvu` `pAqYyY_amY` `muzu_mukavari` `utalYk_kattu` `vitYyYp_pati` `maqippitu` `camarppi` `mOqalA` `mINtum_camarppi` |
| `fabric_cOqaZY.qmz` | tests for the Fabric gateway client | — |

## uqavi — உதவி (worked examples)

`uqavi/` holds 9 runnable programs, one for each function above, named
after the function they demonstrate. Each shows the ordinary use and the
cases that are easy to get wrong, with the reasoning in English and Tamil.

They are run by `scripts/run_samples.sh`, so a sample that stops matching
its function fails rather than quietly going stale:

```
./scripts/run_samples.sh cawkili
```
