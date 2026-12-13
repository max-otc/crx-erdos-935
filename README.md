# Erdős Problem #935 in full: Lean 4 proofs of parts (i), (ii), (iii) and the solved variants

Lean-checked proof of part (i), conditional on abc, published 8 Dec 2026 (https://github.com/max-otc/crx-erdos-935, commit 3e8adc1). Palomar registered it as PALOMAR-2026-12-08-000057 from commit `b64587b` (branch `palomar`), a snapshot with the formal-conjectures abc as hypothesis and no Alpöge file. Unconditional since OpenAI's abc release on 12 Dec 2026; the Lean build against openai/math passes with standard axioms.

**Unconditional build.** Branch `palomar-v2`, commit [50ed88d](https://github.com/max-otc/crx-erdos-935/tree/50ed88de2aa46d211f873b7aed96967ce4861c74): parts (i) and (iii) in their formal-conjectures form, with the abc theorem of openai/math (commit 0a7d702). The rest of this page describes the 8 December 2026 release on this branch, with abc as a hypothesis.

**Credit.**
- Part (ii) and the variants `mahler` and `ell_two`: Daniel Veljjanoski, `veljjanoski/erdos935-palomar`, commit `80decbdd1cca367db2185caf5e62acefc28a71d6`, 1 November 2026 (Palomar entry PALOMAR-2026-11-01-000027, the `formal_proof` link of formal-conjectures; Apache-2.0). `AbcCond/Erdos935Pell.lean` is his `Solution.lean` with the namespace and imports changed; the proofs are unchanged. formal-conjectures credits part (ii) to van Doorn's Pell construction for Problem #367, also given by Aletheia (Feng et al., arXiv:2601.22401, §4.2); his proof uses the same Pell equation with n = x − 1. `mahler` is Erdős's argument from Mahler's result.
- Parts (i) and (iii) from abc: de Weger and van de Woestijne (Acta Arith. 90 (1999), Prop. 3.3), as presented by Shorey and Tijdeman (arXiv:1612.05438, Lemma 8.1). S. D. Hughes recorded the abc bound behind part (i) on the forum thread of Problem #367 (10 June 2026). Feng et al. (arXiv:2601.22401) note that abc gives part (iii). Left to Solve holds a Lean proof that the formal-conjectures abc implies `erdos_935.parts.iii` (`lefttosolve2/open-math-agents`, file `reductions/Erdos935.erdos_935.parts.iii.R1.H2.R1.H2.R1.lean`, commit `8afb54f7`, 4 December 2026). M. V. Prizmic posted the abc route to part (i) on 8 December 2026, with a Lean proof of part (i) for ℓ ≤ 2 from Alpöge's abc statement (`markprizmic1-source/oeis-conjecture-proofs`, commit `4181ed8c`, 01:40 ET), six minutes before this repository was first pushed. A Lean bridge from Alpöge's abc statement to the formal-conjectures abc is also in `riccardobrasca/statements_12_07`.

This repository adds the Lean proof of part (i) from abc for every ℓ, with part (iii) following, and all five formal statements in one place.

**Statements.** Every theorem of formal-conjectures `ErdosProblems/935.lean`, copied verbatim: `FC_parts_i`, `FC_parts_ii`, `FC_parts_iii`, `FC_variants_mahler`, `FC_variants_ell_two`. `FC_erdos_935` is their conjunction.

**Hypothesis** (parts (i) and (iii) only). The abc conjecture in the Masser–Oesterlé form (`MasserOesterle`, `AbcCond/Conjectures.lean`). `masserOesterle_of_statement` derives it from `AbcInequalityRationals.Statement`, the explicit abc statement released by L. Alpöge on 7 December 2026 (`Alpoge/`, fetched by `fetch-alpoge.sh` and checked by SHA-256; its proof is not yet released).

**Theorems** (namespace `AbcCond.Erdos935`):

| Theorem | Statement | Axioms |
|---|---|---|
| `erdos_935_of_abc` | `MasserOesterle → FC_erdos_935` (the whole problem) | propext, Classical.choice, Quot.sound |
| `erdos_935` | `FC_erdos_935`, from Alpöge's statement | also `sorryAx` until his proof is released |
| `erdos_935_parts_i_of_abc` | `MasserOesterle → FC_parts_i` | propext, Classical.choice, Quot.sound |
| `erdos_935_parts_iii_of_abc` | `MasserOesterle → FC_parts_iii` | propext, Classical.choice, Quot.sound |
| `erdos_935_parts_ii` | `FC_parts_ii` | propext, Classical.choice, Quot.sound |
| `erdos_935_variants_mahler` | `FC_variants_mahler` | propext, Classical.choice, Quot.sound |
| `erdos_935_variants_ell_two` | `FC_variants_ell_two` | propext, Classical.choice, Quot.sound |
| `erdos_935_parts_i`, `erdos_935_parts_iii` | parts (i), (iii) from Alpöge's statement | also `sorryAx` until his proof is released |

Files: `AbcCond/Erdos935.lean` (parts (i), (iii)), `AbcCond/Erdos935Pell.lean` (part (ii), variants), `AbcCond/Erdos935Full.lean` (the whole problem).

**Release theorems** (namespace `AbcCond.Release935`, `AbcCond/Release935/Solution.lean`): `erdos_935_parts_i_of_abc`, `erdos_935_parts_iii_of_abc`, `erdos_935_parts_i_of_statement`, `erdos_935_parts_iii_of_statement`. Each concludes the formal-conjectures text verbatim, with `MasserOesterle` or `AbcInequalityRationals.Statement` as hypothesis. Axioms: propext, Classical.choice, Quot.sound (`AXIOMS.txt`). `lake comparator` accepts them against `AbcCond/Release935/Challenge.lean` with the Lean kernel and nanoda; `AbcCond/Release935/Tests.lean` checks the definitions on small cases.

| File | Content |
|---|---|
| `paper/erdos-935-abc.pdf`, `.tex` | note, 4 pages |
| `FIDELITY.md` | statement fidelity, edge cases, checks |
| `ATTRIBUTION.md`, `PRIOR-ART.md` | sources, licences, copied text; dated literature log |
| `history.md`, `cite.bib`, `AXIOMS.txt` | history, citation, `#print axioms` output |
| `verify.sh`, `comparator-nanoda.json`, `SHA256SUMS` | replay, comparator input, hashes |

**Build.** Lean v4.37.0-rc1, Mathlib `31ce06ea`: `./fetch-alpoge.sh && lake exe cache get && lake build`.

**Verify.** `./verify.sh`, about 2.5 min with the Mathlib cache present: hashes, build, `lake env lean --trust=0 -DwarningAsError=true` with the axiom check, definition tests, `lake comparator` with the Lean kernel and nanoda. On macOS comparator runs without its bubblewrap sandbox; on Linux it runs sandboxed.

**AI role and owner.** AI systems wrote the Lean proofs and the note, searched the literature and packed the release files; independent AI runs checked the Lean, the statement match, the note and the credit (`history.md` per step). Checked and signed off by Max Guillabert (CRX), who answers for this release, and by C. Camelo (University of Warwick), 8 Dec 2026.

**License.** Apache-2.0 for `AbcCond/`; `AbcCond/Erdos935Pell.lean` keeps its author's Apache-2.0 notice. The files in `Alpoge/` belong to their author (`Alpoge/SOURCE.md`).

Max Guillabert (CRX), 8 December 2026.
