# Erdős Problem #935, parts (i) and (iii), from the abc conjecture: Palomar snapshot

This branch is the snapshot submitted to the Palomar registry. The `main` branch holds the full release (paper, notes).

**Result.** `Challenge.lean` states, and `Solution.lean` proves, that the abc conjecture in the form of formal-conjectures `ABC.abc` implies parts (i) and (iii) of Erdős Problem 935 in their formal-conjectures form (`Erdos935.erdos_935.parts.i`, `Erdos935.erdos_935.parts.iii`, commit 599cfdf). Axioms: propext, Classical.choice, Quot.sound.

**Proof.** de Weger and van de Woestijne (Acta Arith. 90 (1999), Prop. 3.3), as presented by Shorey and Tijdeman (arXiv:1612.05438, Section 8): one application of abc gives rad(n(n+1)⋯(n+ℓ)) ≫ n^(ℓ−ε), and Q₂(N)·rad(N)² ≤ N² gives part (i); part (iii) follows from part (i). `AbcCond.masserOesterle_of_abcFinite` passes from `ABC.abc` to its constant form.

**Also in the tree, not compared.** Part (ii) and the variants `mahler` and `ell_two`, unconditional: a port of D. Veljjanoski's `veljjanoski/erdos935-palomar` (PALOMAR-2026-11-01-000027), Apache-2.0 (`AbcCond/Erdos935Pell.lean`, `AbcCond/Erdos935Full.lean`).

**Build.** Lean v4.37.0-rc1, Mathlib `31ce06ea`: `lake exe cache get && lake build`.

**License.** Apache-2.0 for the whole snapshot (`LICENSE`). Definitions and statements copied from formal-conjectures (Google DeepMind) are under its Apache-2.0 licence, as noted in each file.

Max Guillabert (CRX), 8 December 2026.
