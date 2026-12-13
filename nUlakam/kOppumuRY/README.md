# kOppumuRY — கோப்புமுறை

The file system: paths as text, and directories as listings.

Paths are written with `/` on every platform, the way an `இறக்கு` is, so the
same program reads the same on Windows and on Linux. `pAqY_iyalpAkku` is what
makes that true of a path that arrived from somewhere else — a shell, a
configuration file, another tool — and everything here normalises before it
looks at a path rather than trusting how it was spelled.

The path functions touch no disk. `pAqY_iNY`, `atippeyar`, `kOppaka_peyar`,
`nItci` and `peyar_mattum` are string work, and they answer for a path that
does not exist. Only `kOppakamA`, the listing and the walk ask the host anything.

A walk skips what it cannot read rather than failing, which is what lets it run
over a tree with a permission-denied corner in it. A listing of a directory that
is not there is a `தவறு`, because "nothing in it" and "no such directory" are
different answers and a caller collecting a corpus needs to tell them apart.

## Files

| File | What it holds | Functions |
|---|---|---|
| `kOppumuRY.qmz` | கோப்புமுறை (the file system): paths, directories, walking | `pAqY_iNY` `atippeyar` `kOppaka_peyar` `nItci` `peyar_mattum` `pAqY_iyalpAkku` `kOppakamA` `viZAtiyY_nALAka` `kOppaka_pattiyal` `kOppaka_nata` `nItciyAl_kOppukaL` `quNtu_aNi` |
| `kOppumuRY_cOqaZY.qmz` | tests: joining and splitting, existence and kind, listing and walking | — |

## uqavi — உதவி (worked examples)

`uqavi/` holds 12 runnable programs, one for each function above, named
after the function they demonstrate. Each shows the ordinary use and the
cases that are easy to get wrong, with the reasoning in English and Tamil.

They are run by `scripts/run_samples.sh`, so a sample that stops matching
its function fails rather than quietly going stale:

```
./scripts/run_samples.sh kOppumuRY
```
