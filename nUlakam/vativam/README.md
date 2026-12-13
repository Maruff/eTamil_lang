# vativam — வடிவம்

Formats — the shapes data takes when it leaves the program.

JSON, base64 and hex, and a document renderer that fills a template inside an .odt, .ods or .docx package.

`jEcAZ.qmz` is mostly gone: its parser and writer are host builtins now, because a recursive descent parser written in eTamil paid the language's string and record costs on every character and could not finish a 624 KB document. What is left is `jEcAZ_caram`, which quotes one string and is not on any hot path.

## Files

| File | What it holds | Functions |
|---|---|---|
| `AvaNam.qmz` | render a document template | `AvaNaqqil_uLLaqA` `eksemel_Akku` `pakuqiyY_etu` `varicYkkup_piZ` `mARip_peyar` `uRuppY_nirappu` `qokuqiyYq_qEtu` `AvaNam_nirappu` `piLanqa_kuRikaLY_iNY` `poqiyY_nirappu` `pitiehp_Akku` |
| `jEcAZ.qmz` | ஜேசான் (JSON), written in eTamil | `ezuqqu_maRY` `jEcAZ_caram` |
| `kuRiyAkkam.qmz` | குறியாக்கம் (encoding): base64 and hex | `aRupaqqunAZku_ezuqqukaL` `paqiZARu_ezuqqukaL` `aRupaqqunAZku_Akku` `aRupaqqunAZku_pati` `paqiZARu_Akku` `paqiZARu_pati` |

## uqavi — உதவி (worked examples)

`uqavi/` holds 18 runnable programs, one for each function above, named
after the function they demonstrate. Each shows the ordinary use and the
cases that are easy to get wrong, with the reasoning in English and Tamil.

They are run by `scripts/run_samples.sh`, so a sample that stops matching
its function fails rather than quietly going stale:

```
./scripts/run_samples.sh vativam
```
