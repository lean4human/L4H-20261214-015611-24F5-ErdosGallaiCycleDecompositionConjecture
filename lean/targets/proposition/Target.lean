import Mathlib

def wishpool_target_prop : Prop := (
open scoped Classical in
  ∃ C : ℝ, 0 < C ∧
    ∀ (n : ℕ) (G : SimpleGraph (Fin n)),
      ∃ D : Finset G.Subgraph,
        (∀ H ∈ D, (H.coe.Connected ∧ H.coe.IsRegularOfDegree 2) ∨
          H.coe.edgeFinset.card = 1) ∧
        Set.PairwiseDisjoint (D : Set G.Subgraph) (fun H => H.edgeSet) ∧
        (⋃ H ∈ D, H.edgeSet) = G.edgeSet ∧
        (D.card : ℝ) ≤ C * (n : ℝ)
)
