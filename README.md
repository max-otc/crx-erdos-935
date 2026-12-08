# Erdős Problem #935 in full: parts (i) and (iii) from the abc conjecture, part (ii) and the solved variants unconditionally

**Credit.**
- Part (ii) and the variants `mahler` and `ell_two`: Daniel Veljjanoski, `veljjanoski/erdos935-palomar`, commit `80decbdd1cca367db2185caf5e62acefc28a71d6`, 1 November 2026 (Palomar entry PALOMAR-2026-11-01-000027, the `formal_proof` link of formal-conjectures; Apache-2.0). `AbcCond/Erdos935Pell.lean` is his `Solution.lean` with the namespace and imports changed; the proofs are unchanged. formal-conjectures credits part (ii) to van Doorn's Pell construction for Problem #367, also given by Aletheia (Feng et al., arXiv:2601.22401, §4.2); his proof uses the same Pell equation with n = x − 1. `mahler` is Erdős's argument from Mahler's result.
- Parts (i) and (iii) from abc: de Weger and van de Woestijne (Acta Arith. 90 (1999), Prop. 3.3), as presented by Shorey and Tijdeman (arXiv:1612.05438, Lemma 8.1). Feng et al. (arXiv:2601.22401) note that abc gives part (iii). M. V. Prizmic posted the abc route to part (i) on 8 December 2026, with a Lean proof of part (i) for ℓ ≤ 2 from Alpöge's abc statement (`markprizmic1-source/oeis-conjecture-proofs`, commit `4181ed8c`, 01:40 ET), six minutes before this repository was first pushed. A Lean bridge from Alpöge's abc statement to the formal-conjectures abc is also in `riccardobrasca/statements_12_07`.

This repository adds the Lean 4 proof of parts (i) and (iii) from abc for every ℓ, and states and proves the whole problem.

**Statements.** Every theorem of formal-conjectures `ErdosProblems/935.lean`, copied verbatim: `FC_parts_i`, `FC_parts_ii`, `FC_parts_iii`, `FC_variants_mahler`, `FC_variants_ell_two`. `FC_erdos_935` is their conjunction.

**Hypothesis** (parts (i) and (iii) only). The abc conjecture in the Masser–Oesterlé form (`MasserOesterle`, `AbcCond/Conjectures.lean`). `masserOesterle_of_statement` derives it from `AbcInequalityRationals.Statement`, the explicit abc statement released by L. Alpöge on 7 December 2026 (`Alpoge/`, copied byte for byte; its proof is not yet released).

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

**Build.** Lean v4.37.0-rc1, Mathlib `31ce06ea`: `lake exe cache get && lake build`.

**License.** Apache-2.0 for `AbcCond/`; `AbcCond/Erdos935Pell.lean` keeps its author's Apache-2.0 notice. The files in `Alpoge/` belong to their author (`Alpoge/SOURCE.md`).

Max Guillabert (CRX), 8 December 2026.
