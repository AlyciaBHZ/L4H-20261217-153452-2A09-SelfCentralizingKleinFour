import Mathlib.GroupTheory.SpecificGroups.Cyclic.Basic
import Mathlib.GroupTheory.Subgroup.Centralizer
import Mathlib.SetTheory.Cardinal.Finite

def locallyFiniteGroup (G : Type*) [Group G] : Prop :=
  ∀ S : Set G, S.Finite → Finite (Subgroup.closure S)

def wishpool_target_prop : Prop :=
  ∀ (G : Type*) [Group G], (∀ g : G, ∃ n : ℕ, 0 < n ∧ g ^ n = 1) →
    (∃ H : Subgroup G, Nat.card H = 4 ∧ ¬ IsCyclic H ∧
      Subgroup.centralizer (H : Set G) = H) →
    locallyFiniteGroup G