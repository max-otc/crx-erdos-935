# History

Times ET. Newest last. Corrections and withdrawals go here as new entries.

| When | Version | Event | AI role | Human |
|---|---|---|---|---|
| 2026-12-07 23:18 | – | Work starts on Alpöge's 7 Dec statements-only release. | AI builds the problem table. | – |
| 2026-12-07 23:57 | 0.1 | `erdos_935_parts_i_of_abc`, `erdos_935_parts_iii_of_abc` compile (files pinned for the second check); standard axioms. | AI writes the Lean proofs. | – |
| 2026-12-08 00:05 | 0.1 | Independent check: PASS (axioms, statement match by `Iff.rfl`, credit); route credit in the Lean header corrected to Shorey–Tijdeman. | Independent AI check. | – |
| 2026-12-08 01:11 | 0.1 | Sweep: 84 hits, 18 marked "claim"; none covers the claim; X not read. | Search script. | – |
| 2026-12-08 01:40 | 0.1 | M. V. Prizmic publishes Lean for part i, ℓ ≤ 2, from Alpöge's statement (01:40) and a paper (01:41); his note on part i for every ℓ is from 01:28. Credited. | AI reads the commits. | – |
| 2026-12-08 01:50 | 0.2 | Check for stronger statements: shifted products ∏(a·n + bᵢ), folded in as a remark. | Independent AI run. | – |
| 2026-12-08 01:58 | 0.2 | Release files: comparator accepted (Lean kernel; Lean kernel and nanoda); `--trust=0 -DwarningAsError=true` passes; definition tests pass. | AI packs the files and runs the checks. | – |
| 2026-12-08 02:00 | 0.2 | Note `erdos-935-abc.tex` written (3 pages and references). | AI. | – |
| 2026-12-08 02:06 | 0.3 | Independent release check: statement match, tests and Lean references PASS; credit FAIL (Hughes not cited; Prizmic's paper revised at 01:58). Fixes applied in the note, README and metadata; remark needs b₀ ≥ 0; tests reworded, (1, 8, 11) replaces (1, 8, 10). | Independent AI check; AI applies the fixes. | – |
| 2026-12-08 02:40 | 0.3 | Sweep and read: a Left to Solve reduction tree derives part iii from abc in Lean (present 02:10 ET). Claim narrowed to part i for every ℓ; tree credited in the note, README, PRIOR-ART. | Search script; AI reads. | – |
| 2026-12-08 02:55 | 0.4 | Left to Solve date read from GitHub path history: abc step committed 4 Dec 2026 (8afb54f7), before this work; README, ATTRIBUTION, PRIOR-ART, note corrected. | GitHub API; AI. | – |
| 2026-12-08 03:13 | 0.5 | Release files added to this repository: note (`paper/`), `verify.sh`, `AbcCond/Release935/` (challenge, solution, tests), fidelity, attribution, prior art. README credit: the Left to Solve Lean proof of part iii from abc; the addition here is stated as the Lean proof of part i for every ℓ, with part iii following. | AI integrates the files and runs the build check. | – |
| pending | 1.0 | Sign-off. | – | pending: Max Guillabert |

## Status

- 935 stays open: the theorems are conditional; part ii is solved by others.
- This repository was made public at 01:46 ET on 8 Dec 2026 with the Lean files and README. The note, the replay script and the checks were added on 8 Dec 2026 (version 0.5).
