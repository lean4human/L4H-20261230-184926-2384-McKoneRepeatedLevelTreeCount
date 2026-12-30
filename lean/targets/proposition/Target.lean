import Mathlib.Combinatorics.SimpleGraph.Acyclic
import Mathlib.Combinatorics.SimpleGraph.Metric
import Mathlib.Data.Nat.Prime.Defs
import Mathlib.Data.Set.Card

def mcKoneLevel {n : ℕ} (G : SimpleGraph (Fin n)) (r : Fin n) (i : ℕ) :
    Set (Fin n) := {v | G.dist r v = i}

def mcKoneEqual {n : ℕ} (G : SimpleGraph (Fin n)) (r : Fin n) : Prop :=
  ∀ i j : ℕ, 0 < i → 0 < j →
    (mcKoneLevel G r i).Nonempty → (mcKoneLevel G r j).Nonempty →
    (mcKoneLevel G r i).ncard = (mcKoneLevel G r j).ncard

def mcKoneClasses (n : ℕ) : Set (Set (SimpleGraph (Fin n) × Fin n)) :=
  {s | ∃ (G : SimpleGraph (Fin n)) (r : Fin n), G.IsTree ∧ mcKoneEqual G r ∧
    s = {x | ∃ e : G ≃g x.1, e r = x.2}}

noncomputable def mcKoneCount (n : ℕ) : ℕ := (mcKoneClasses n).ncard

def wishpool_target_prop : Prop :=
  ∃ m n : ℕ, 1 ≤ m ∧ m < n ∧ 2 < mcKoneCount m ∧ mcKoneCount m = mcKoneCount n
