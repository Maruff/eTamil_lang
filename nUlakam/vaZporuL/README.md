# vaZporuL — வன்பொருள்

Hardware: pins, time and serial ports, behind one API.

The same program runs against a Raspberry Pi's GPIO, a simulated board, or an Arduino through artino — `palakY()` says which. The `போலி_*` functions drive the simulated board, so hardware logic can be tested with `etamil --vm` before anything is uploaded.

The board files each name one board's pins under the same Tamil names, so a program written for an Uno reads the same as one written for a Pico.

## Files

| File | What it holds | Functions |
|---|---|---|
| `mekA.qmz` | மெகா: the Arduino Mega 2560's pins, and the hardware API | — |
| `muZY.qmz` | முனை: the pins, and which board this is | `palakY` `muZY_veLiyItu` `muZY_uLLItu` `muZY_mElizu_uLLItu` `muZY_ezuqu` `muZY_pati` `muZY_mARRu` `oppumY_pati` |
| `nAnO.qmz` | நானோ: the Arduino Nano's pins, and the hardware API | — |
| `nEram.qmz` | நேரம்: time, sound and the watchdog | `milli_noti` `kAqqiru` `oli_ezuppu` `oli_niRuqqu` `kAval_qotawku` `kAval_puquppi` |
| `pIkO.qmz` | பீகோ: the Raspberry Pi Pico's pins, and the hardware API | — |
| `pOli.qmz` | போலி: driving the simulated board, for tests | `pOli_muZY` `pOli_oppumY` `pOli_nEram` `pOli_qotar_Uttu` `pOli_qotar_veLiyItu` |
| `qotarqquRY.qmz` | தொடர்த்துறை: serial ports | `qotar_qiRa` `qotar_vari_pati` `qotar_ezuqu` `qotar_vari_ezuqu` `qotar_mUtu` |
| `rAspY.qmz` | ராஸ்பை: the Raspberry Pi's pins, and the hardware API | `qalYppu_muZY` |
| `vaZporuL.qmz` | வன்பொருள் (hardware): pins, time, serial | — |
| `vaZporuL_cOqaZY.qmz` | tests for pins, time and serial on the simulated board | — |
| `yUnO.qmz` | யூனோ: the Arduino Uno's pins, and the hardware API | — |

## uqavi — உதவி (worked examples)

`uqavi/` holds 25 runnable programs, one for each function above, named
after the function they demonstrate. Each shows the ordinary use and the
cases that are easy to get wrong, with the reasoning in English and Tamil.

They are run by `scripts/run_samples.sh`, so a sample that stops matching
its function fails rather than quietly going stale:

```
./scripts/run_samples.sh vaZporuL
```
