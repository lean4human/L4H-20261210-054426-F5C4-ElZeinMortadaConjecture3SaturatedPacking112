import Mathlib.Combinatorics.SimpleGraph.Metric

def ElZeinMortadaC3.Subcubic {V : Type} [Fintype V] (G : SimpleGraph V)
    [DecidableRel G.Adj] : Prop :=
  ∀ v, G.degree v ≤ 3

def ElZeinMortadaC3.Saturated {V : Type} [Fintype V] [DecidableEq V]
    (k : ℕ) (G : SimpleGraph V) [DecidableRel G.Adj] : Prop :=
  ∀ v, G.degree v = 3 →
    ((G.neighborFinset v).filter (fun u => G.degree u = 3)).card ≤ k

def ElZeinMortadaC3.IsPacking112 {V : Type} (G : SimpleGraph V) : Prop :=
  ∃ c : V → Fin 3, ∀ u v, u ≠ v → c u = c v →
    if c u = 2 then (2 : ℕ∞) < G.edist u v else (1 : ℕ∞) < G.edist u v

/-- El Zein and Mortada, arXiv:2603.25113v1, Conjecture 3, p. 27. -/
def wishpool_target_prop : Prop :=
  ∀ (V : Type) [Fintype V] [DecidableEq V]
      (G : SimpleGraph V) [DecidableRel G.Adj],
    ElZeinMortadaC3.Subcubic G → ElZeinMortadaC3.Saturated 2 G →
    ElZeinMortadaC3.IsPacking112 G
