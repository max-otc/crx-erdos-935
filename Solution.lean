module

public import AbcCond

/-!
# Proofs of the theorems of `Challenge.lean`

Each theorem is proved from the development in `AbcCond`: `AbcCond.masserOesterle_of_abcFinite` turns
the hypothesis into the constant form of the abc conjecture, and the `_of_abc` theorems of `AbcCond`
conclude.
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
  AbcCond.Erdos935.erdos_935_parts_i_of_abc (AbcCond.masserOesterle_of_abcFinite habc)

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
  AbcCond.Erdos935.erdos_935_parts_iii_of_abc (AbcCond.masserOesterle_of_abcFinite habc)

end Erdos935
