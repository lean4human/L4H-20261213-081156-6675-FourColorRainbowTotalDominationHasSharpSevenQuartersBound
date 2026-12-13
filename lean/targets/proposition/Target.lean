import Mathlib

def isRainbowProblemDominatingSet {V : Type*} (G : SimpleGraph V)
    (D : Finset V) : Prop :=
  ∀ v, v ∈ D ∨ ∃ w ∈ D, G.Adj v w

noncomputable def rainbowProblemDominationNumber {V : Type*} (G : SimpleGraph V) : Nat :=
  sInf {n | ∃ D : Finset V, isRainbowProblemDominatingSet G D ∧ D.card = n}

private def isRainbowTotalLabeling {V : Type*} (G : SimpleGraph V) {k : Nat}
    (f : V → Finset (Fin k)) : Prop :=
  (∀ v, f v = ∅ → ∀ i : Fin k, ∃ u, G.Adj v u ∧ i ∈ f u) ∧
  (∀ v (i : Fin k), f v = {i} → ∃ u, G.Adj v u ∧ i ∈ f u)

private def rainbowTotalLabelingWeight {V : Type*} [Fintype V] {k : Nat}
    (f : V → Finset (Fin k)) : Nat :=
  Finset.univ.sum fun v => (f v).card

private noncomputable def rainbowTotalDominationNumber {V : Type*} [Fintype V]
    (G : SimpleGraph V) (k : Nat) : Nat :=
  sInf {w | ∃ f : V → Finset (Fin k),
    isRainbowTotalLabeling G f ∧ rainbowTotalLabelingWeight f = w}

def wishpool_target_prop : Prop :=
  (∀ (V : Type) [Fintype V] (G : SimpleGraph V),
    0 < rainbowProblemDominationNumber G →
      7 * rainbowProblemDominationNumber G ≤ 4 * rainbowTotalDominationNumber G 4) ∧
  (∃ (V : Type) (finiteVertices : Fintype V) (G : SimpleGraph V),
    0 < rainbowProblemDominationNumber G ∧
      7 * rainbowProblemDominationNumber G =
        4 * @rainbowTotalDominationNumber V finiteVertices G 4)
