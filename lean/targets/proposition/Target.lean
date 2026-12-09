import Mathlib.Algebra.BigOperators.Fin
import Mathlib.Combinatorics.SimpleGraph.Hasse
import Mathlib.Combinatorics.SimpleGraph.Prod
import Mathlib.Order.Lattice.Nat

open scoped BigOperators

/-- The Cartesian product of paths on `m` and `n` vertices. -/
abbrev leeLiuGrid (m n : ℕ) : SimpleGraph (Fin m × Fin n) :=
  (SimpleGraph.pathGraph m).boxProd (SimpleGraph.pathGraph n)

/-- The vertex values are at most two, and each closed neighborhood has weight at least two. -/
def leeLiuTwoDominating (m n : ℕ) (f : Fin m × Fin n → ℕ) : Prop :=
  (∀ v, f v ≤ 2) ∧ ∀ v, 2 ≤ f v + ∑ u ∈ (leeLiuGrid m n).neighborFinset v, f u

/-- The minimum total weight of an integer `{2}`-dominating function. -/
noncomputable def leeLiuGammaTwo (m n : ℕ) : ℕ :=
  sInf {w | ∃ f, leeLiuTwoDominating m n f ∧ ∑ v, f v = w}

/-- Lee–Liu Conjecture 2.5 for every positive width. -/
def wishpool_target_prop : Prop :=
  ∀ n : ℕ, 1 ≤ n → leeLiuGammaTwo 3 n = 3 * n / 2 + 1
