# upi — ஒருங்கிணைந்த பணப்பரிமாற்றம்

Unified payments: addresses, pay links and payment state.

`vilAcam.qmz` validates a virtual payment address, formats an amount the way the specification wants it, and builds and reads a pay link.

`nilYmY.qmz` is the state machine. It exists because the interesting question is not what state a payment is in but which moves between states are legitimate — a payment that has settled must not go back to pending, and `nakarqqu` refuses rather than allowing it.

## Files

| File | What it holds | Functions |
|---|---|---|
| `nilYmY.qmz` | where a UPI payment has got to | `nilYmYkaL` `aRiyappattaqA` `paNam_vanqaqA` `caripArkkavA` `mutinqaqA` `nakarvu_cariyA` `nakarqqu` |
| `upi_cOqaZY.qmz` | tests for addresses, pay links and payment states | — |
| `vilAcam.qmz` | UPI virtual payment addresses, and the pay link | `mukavari_cariyA` `kY_pakuqi` `qokY_cariyA` `qokY_urY` `urY_maRY` `paNam_iNYppu` `viruppaqqYc_cEr` `iNYppYp_pati` |

## uqavi — உதவி (worked examples)

`uqavi/` holds 15 runnable programs, one for each function above, named
after the function they demonstrate. Each shows the ordinary use and the
cases that are easy to get wrong, with the reasoning in English and Tamil.

They are run by `scripts/run_samples.sh`, so a sample that stops matching
its function fails rather than quietly going stale:

```
./scripts/run_samples.sh upi
```
