# Statement fidelity: Erdős Problem 935, conditional on abc

**Claim.** Each of two hypotheses implies the formal-conjectures statements `Erdos935.erdos_935.parts.i` and `Erdos935.erdos_935.parts.iii`: (1) the abc conjecture in the formal-conjectures form `ABC.abc.variants.lt_constant_mul`; (2) Alpöge's released `AbcInequalityRationals.Statement`. Part ii is solved (Pell construction) and is not part of this claim. Part iii from abc is also in Lean in a Left to Solve reduction tree (`PRIOR-ART.md`). The problem itself stays open. Nothing unconditional is claimed.

## Informal statement

Problem text as quoted in the formal-conjectures docstrings (`935.lean` lines 45–48 and 79–82; source [Er76d, p. 32]; erdosproblems.com/935 refuses automated fetches, 403):

> For any integer $n=\prod p^{k_p}$ let $Q_2(n)$ be the powerful part of $n$, so that $Q_2(n) = \prod_{p,\ k_p\geq 2}p^{k_p}$. Is it true that, for every $\epsilon>0$ and $\ell\geq 1$, if $n$ is sufficiently large then $Q_2(n(n+1)\cdots(n+\ell))<n^{2+\epsilon}$?

> If $\ell\geq 2$ then is $\lim_{n\to \infty}\frac{Q_2(n(n+1)\cdots(n+\ell))}{n^{\ell+1}}=0$?

## Lean statements

formal-conjectures `599cfdf`, `FormalConjectures/ErdosProblems/935.lean`, copied verbatim; `Erdos367.B` from `367.lean` lines 37–38, verbatim.

Part i (lines 55–56):

```lean
∀ ε : ℝ, 0 < ε → ∀ ℓ : ℕ, 1 ≤ ℓ → ∀ᶠ n : ℕ in atTop,
  ((Erdos367.B 2 (∏ m ∈ Finset.Icc n (n + ℓ), m) : ℕ) : ℝ) < (n : ℝ) ^ (2 + ε)
```

Part iii (lines 89–91):

```lean
∀ ℓ : ℕ, 2 ≤ ℓ → Tendsto
  (fun n : ℕ ↦ ((Erdos367.B 2 (∏ m ∈ Finset.Icc n (n + ℓ), m) : ℕ) : ℝ) / (n : ℝ) ^ (ℓ + 1))
  atTop (nhds 0)
```

Release theorems (`AbcCond/Release935/Challenge.lean`, proved in `Solution.lean`): `erdos_935_parts_i_of_abc`, `erdos_935_parts_iii_of_abc` (hypothesis `AbcCond.MasserOesterle`), `erdos_935_parts_i_of_statement`, `erdos_935_parts_iii_of_statement` (hypothesis `AbcInequalityRationals.Statement`). `MasserOesterle` is FC `ABC.abc.variants.lt_constant_mul` (`Wikipedia/ABC.lean` lines 72–74) with the binders `(ε : ℝ) (hε : 0 < ε)` written as `∀ ε : ℝ, 0 < ε →`; `radical` is FC `ABC.radical` (line 33). Axioms of all four: `propext, Classical.choice, Quot.sound` (`AXIOMS.txt`).

## Edge cases

| Case | Informal | Lean | Match |
|---|---|---|---|
| ε, ℓ | every ε > 0, ℓ ≥ 1 | `∀ ε, 0 < ε → ∀ ℓ, 1 ≤ ℓ →` | yes |
| "n sufficiently large" | eventually | `∀ᶠ n in atTop` | yes |
| product | n(n+1)⋯(n+ℓ), ℓ + 1 factors | `∏ m ∈ Finset.Icc n (n + ℓ), m` | yes |
| Q₂ | product of p^{k_p} with k_p ≥ 2 | `Erdos367.B 2` | yes |
| strict bound | < n^{2+ε} | `<`, real power | yes |
| (iii) range | ℓ ≥ 2 | `2 ≤ ℓ`; FC notes ℓ = 1 fails (Pell solutions) | yes |
| limit | ratio → 0 | `Tendsto … atTop (nhds 0)`, `n ^ (ℓ + 1)` natural power | yes |
| n = 0 | not relevant (limit) | division by 0 gives 0 in Lean; only the tail matters | yes |

`AbcCond/Release935/Tests.lean` runs small cases against verbatim copies of the definitions: `B 2 1 = 1`, `B 2 12 = 4`, `B 2 10 = 1`, and at n = 8, ℓ = 2 the value in the statement is `B 2 720 = 144` (720 = 2⁴ · 3² · 5); the triple (1, 8, 9) meets every premise of the abc hypothesis; (2, 4, 6) breaks coprimality and (1, 8, 11) breaks only a + b = c.

## Variant proved

Conditional only.

- Hypothesis (1) is the abc conjecture, open. An independent check (7–8 Dec 2026) proves `MasserOesterle ↔ FC abc` and both 935 parts by `Iff.rfl` on the pasted FC text.
- Hypothesis (2) is Alpöge's file (SHA-256 `3272d992…f1af` as released; here with the module header, `Alpoge/SOURCE.md`). His proof is not released. `masserOesterle_of_statement` derives (1) from (2).
- The unconditional forms `erdos_935_parts_i`, `erdos_935_parts_iii` use Alpöge's `sorry` placeholder and are not claimed.

## Audit

- Independent AI check, 7–8 Dec 2026 23:57–00:05 ET: axioms, statement match by `Iff.rfl`, no hidden weakening, credit. PASS. Its credit fix to the route header is in `AbcCond/Erdos935.lean`.
- Independent AI check, 8 Dec 2026: release challenge text against FC, tests, the note `paper/erdos-935-abc.tex`, credit.
- `lake comparator`: accepted, Lean kernel and nanoda (`verify.sh` step 6).

## Human sign-off

Sign-off: Max Guillabert (CRX) and C. Camelo (University of Warwick), 8 Dec 2026.
