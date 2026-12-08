module

public import Mathlib

/-!
# Erdős Problem 935, parts (i) and (iii), from the abc conjecture

Each theorem in this file proves a statement of formal-conjectures
(https://github.com/google-deepmind/formal-conjectures, commit `599cfdf`) from the abc conjecture
in the form `ABC.abc` of formal-conjectures: for every `ε > 0` there are only finitely many triples
`(a, b, c)` of pairwise coprime positive integers with `a + b = c` and `c > rad(abc) ^ (1 + ε)`, where
`rad(n)` is the product of the distinct prime factors of `n`. The abc conjecture is open; it is a
hypothesis of each theorem.

The definitions `ABC.radical` and `Erdos367.B` and the statements are copied verbatim from formal-conjectures
(Apache-2.0), files `FormalConjectures/Wikipedia/ABC.lean`, `FormalConjectures/ErdosProblems/935.lean`, `FormalConjectures/ErdosProblems/367.lean`, with the same names. formal-conjectures states the hypothesis as the
theorem `ABC.abc`; this project cannot import formal-conjectures, so the hypothesis is written out,
copied verbatim from `ABC.abc`, with `open ABC in` so that `radical` resolves. Each theorem is named
after its formal-conjectures statement, with the suffix `_of_abc`.
-/

@[expose] public section

namespace ABC

/--
The radical of `n` denoted is the product of the distinct prime factors of `n`.
-/
def radical (n : ℕ) : ℕ := n.primeFactors.prod id

end ABC

namespace Erdos367

/--
`B r n` is the $r$-full part of $n$: the product of prime powers $p^a \| n$ with $a \geq r$.
-/
def B (r n : ℕ) : ℕ :=
  ∏ i ∈ n.factorization.support with r ≤ n.factorization i, i ^ n.factorization i

end Erdos367

open Filter

namespace Erdos935

open ABC in
/-- For every $\varepsilon > 0$ and $\ell \geq 1$, the powerful part $Q_2$ of
$n(n+1)\cdots(n+\ell)$ is less than $n^{2+\varepsilon}$ for all sufficiently large $n$.

The conclusion is formal-conjectures `Erdos935.erdos_935.parts.i`, verbatim; the hypothesis is
formal-conjectures `ABC.abc`, written out. -/
theorem erdos_935.parts.i_of_abc
    (habc : ∀ (ε : ℝ) (hε : 0 < ε),
    {(a, b, c) : ℕ × ℕ × ℕ | 0 < a ∧ 0 < b ∧ 0 < c ∧ ({a, b, c} : Set ℕ).Pairwise Nat.Coprime ∧
    a + b = c ∧ (radical <| a * b * c : ℝ)^(1 + ε) < c}.Finite) :
    ∀ ε : ℝ, 0 < ε → ∀ ℓ : ℕ, 1 ≤ ℓ → ∀ᶠ n : ℕ in atTop,
      ((Erdos367.B 2 (∏ m ∈ Finset.Icc n (n + ℓ), m) : ℕ) : ℝ) < (n : ℝ) ^ (2 + ε) :=
  sorry

open ABC in
/-- For every $\ell \geq 2$, $Q_2(n(n+1)\cdots(n+\ell)) / n^{\ell+1} \to 0$.

The conclusion is formal-conjectures `Erdos935.erdos_935.parts.iii`, verbatim; the hypothesis is
formal-conjectures `ABC.abc`, written out. -/
theorem erdos_935.parts.iii_of_abc
    (habc : ∀ (ε : ℝ) (hε : 0 < ε),
    {(a, b, c) : ℕ × ℕ × ℕ | 0 < a ∧ 0 < b ∧ 0 < c ∧ ({a, b, c} : Set ℕ).Pairwise Nat.Coprime ∧
    a + b = c ∧ (radical <| a * b * c : ℝ)^(1 + ε) < c}.Finite) :
    ∀ ℓ : ℕ, 2 ≤ ℓ → Tendsto
      (fun n : ℕ ↦ ((Erdos367.B 2 (∏ m ∈ Finset.Icc n (n + ℓ), m) : ℕ) : ℝ) / (n : ℝ) ^ (ℓ + 1))
      atTop (nhds 0) :=
  sorry

end Erdos935
