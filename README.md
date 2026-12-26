# Army Moves - commented disassembly

*(También [en español](README.es.md).)*

The commented disassembly of **Army Moves** (Dinamic, 1987) for the MSX, a two-sided tape, with one part of the game on each.

- **100 %** of the binary explained: 28,515 bytes of code and 60,144 of named data; not one byte unassigned.
- **51.6 %** of the instructions commented, 1,580 routines and labels.
- The listing reassembles into the dump **byte for byte** (`make verify`).
- The seven phases, with their maps and played in full: [THE PHASES](docs/THE-PHASES.md).
- The five codes that work, the BASIC inside and other finds: [SECRETS AND BUGS](docs/SECRETS-AND-BUGS.md).
- The compiled BASIC, recovered statement by statement in `src/programa_a.asm` and `src/programa_b.asm`.

The site: <https://antxiko.github.io/ArmyMoves-disassembly/>
(in Spanish: <https://antxiko.github.io/ArmyMoves-disassembly/es/>).

## Rebuilding it

The image of the original is not distributed. Put yours in the root as `armymoves_a.tsx` (sha1 `f0a89e47...`) and run `make`. The details are in [UNDER THE HOOD](docs/UNDER-THE-HOOD.md).

## Legal

The game belongs to its rights holders. The licence in `LICENSE` covers only the tools, comments, analysis and documentation here. See [LEGAL-NOTICE.md](LEGAL-NOTICE.md).
