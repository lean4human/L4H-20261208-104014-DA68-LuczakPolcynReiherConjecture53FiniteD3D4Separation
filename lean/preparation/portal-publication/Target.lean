import Mathlib.Combinatorics.SimpleGraph.Clique

/-- Definition 1.1 of Łuczak, Polcyn and Reiher. The count is of sequence positions. -/
def luczakPolcynReiherHasD {V : Type} (G : SimpleGraph V) (k : ℕ) : Prop :=
  letI : DecidableRel G.Adj := Classical.decRel G.Adj
  ∀ m : ℕ, 1 ≤ m → m ≤ k → ∀ x : Fin (3 * m) → V,
    ∃ y : V, m + 1 ≤ (Finset.univ.filter fun i => G.Adj y (x i)).card

/-- Conjecture 5.3 from Strong Brandt–Thomassé Theorems. -/
def wishpool_target_prop : Prop :=
  ∃ (V : Type) (G : SimpleGraph V),
    Finite V ∧ Maximal (fun H : SimpleGraph V => H.CliqueFree 3) G ∧
      luczakPolcynReiherHasD G 3 ∧ ¬ luczakPolcynReiherHasD G 4
