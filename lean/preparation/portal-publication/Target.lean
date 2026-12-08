import Mathlib.Analysis.Matrix.Spectrum
import Mathlib.Combinatorics.SimpleGraph.Metric

universe u

/-- The nonempty alternating runs of a connected threshold graph, in creation order.
For distinct vertices, adjacency is determined by the bit of the later run. -/
def schmidtTuraThresholdCells {V : Type u} (G : SimpleGraph V) : Prop :=
  ∃ h : ℕ, ∃ cell : V → Fin (2 * (h + 1)),
    Function.Surjective cell ∧
      ∀ v w, G.Adj v w ↔ v ≠ w ∧ (max (cell v) (cell w)).val % 2 = 1

/-- The real matrix of shortest-path lengths. -/
noncomputable def schmidtTuraDistance {V : Type u} (G : SimpleGraph V) : Matrix V V ℝ :=
  fun v w => (G.dist v w : ℝ)

theorem schmidtTuraDistance_hermitian {V : Type u} (G : SimpleGraph V) :
    (schmidtTuraDistance G).IsHermitian := by
  ext v w
  simp only [Matrix.conjTranspose_apply, star_trivial, schmidtTuraDistance]
  exact congrArg (fun n : ℕ => (n : ℝ)) SimpleGraph.dist_comm

/-- One index is counted for each strictly positive eigenvalue, with multiplicity. -/
noncomputable def schmidtTuraPositiveCount {V : Type u} [Fintype V] [DecidableEq V]
    (G : SimpleGraph V) : ℕ :=
  (Finset.univ.filter (fun i => 0 < (schmidtTuraDistance_hermitian G).eigenvalues i)).card

/-- Schmidt–Tura, arXiv:2612.02794v1, §8, Problem 8.4. -/
def wishpool_target_prop : Prop :=
  ∀ {V : Type u} [Fintype V] [DecidableEq V] (G : SimpleGraph V),
    2 ≤ Fintype.card V → schmidtTuraThresholdCells G →
      schmidtTuraPositiveCount G ≤ (Fintype.card V + 4) / 6
