# Erdős Problem #935 (i) and (iii), conditional on the abc conjecture

**Credit.** The argument is due to de Weger and van de Woestijne (Acta Arith. 90 (1999), Prop. 3.3), as presented by Shorey and Tijdeman (arXiv:1612.05438, Lemma 8.1). Feng et al. (arXiv:2601.22401) note that abc gives part (iii). M. V. Prizmic posted the abc route to part (i) in prose on 8 December 2026. A Lean bridge from Alpöge's abc statement to the formal-conjectures abc is also in `riccardobrasca/statements_12_07`. This repository adds a Lean 4 proof of parts (i) and (iii) from abc, for every ℓ.

**Statements.** Parts (i) and (iii) of Erdős Problem #935, copied verbatim from formal-conjectures (`ErdosProblems/935.lean`) as `FC_parts_i` and `FC_parts_iii`. Part (ii) is already solved.

**Hypothesis.** The abc conjecture in the Masser–Oesterlé form (`MasserOesterle`, `AbcCond/Conjectures.lean`). `masserOesterle_of_statement` derives it from `AbcInequalityRationals.Statement`, the explicit abc statement released by L. Alpöge on 7 December 2026 (`Alpoge/`, copied byte for byte; its proof is not yet released).

**Theorems** (`AbcCond/Erdos935.lean`, namespace `AbcCond.Erdos935`):

| Theorem | Statement | Axioms |
|---|---|---|
| `erdos_935_parts_i_of_abc` | `MasserOesterle → FC_parts_i` | propext, Classical.choice, Quot.sound |
| `erdos_935_parts_iii_of_abc` | `MasserOesterle → FC_parts_iii` | propext, Classical.choice, Quot.sound |
| `erdos_935_parts_i`, `erdos_935_parts_iii` | the same from Alpöge's statement | also `sorryAx` until his proof is released |

**Build.** Lean v4.37.0-rc1, Mathlib `31ce06ea`: `lake exe cache get && lake build`.

**License.** Apache-2.0 for `AbcCond/`. The files in `Alpoge/` belong to their author (`Alpoge/SOURCE.md`).

Max Guillabert (CRX), 8 December 2026.
