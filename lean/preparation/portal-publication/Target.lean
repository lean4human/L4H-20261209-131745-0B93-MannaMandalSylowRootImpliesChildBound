import Mathlib.GroupTheory.Nilpotent
import Mathlib.GroupTheory.SpecificGroups.Cyclic

/-- The number of subgroups of order `p` in the given group. -/
noncomputable def MannaMandalSylowBounds.orderPSubgroupCount (p : ℕ)
    (G : Type*) [Group G] : ℕ :=
  Nat.card {D : Subgroup G // Nat.card D = p}

/-- The number of cyclic overgroups in which `C` is a maximal subgroup. -/
noncomputable def MannaMandalSylowBounds.maximalChildCount {G : Type*}
    [Group G] (C : Subgroup G) : ℕ :=
  Nat.card {D : Subgroup G // IsCyclic D ∧ C ≤ D ∧ IsCoatom (C.subgroupOf D)}

def MannaMandalSylowBounds.H1 (K : Type*) [Group K] [Finite K] : Prop :=
  ∀ p : ℕ, p.Prime → p ∣ Nat.card K → ∀ P : Sylow p K,
    MannaMandalSylowBounds.orderPSubgroupCount p P ≤ 2 * (Nat.card K / Nat.card P)

def MannaMandalSylowBounds.H2 (K : Type*) [Group K] [Finite K] : Prop :=
  ∀ p : ℕ, p.Prime → p ∣ Nat.card K → ∀ P : Sylow p K,
    ∀ C : Subgroup P, IsCyclic C → C ≠ ⊥ →
      MannaMandalSylowBounds.maximalChildCount C ≤
        2 * Nat.totient (Nat.card C) * (Nat.card K / Nat.card P) - 1

/-- Manna–Mandal, Problem 7.10, second question. -/
def wishpool_target_prop : Prop :=
  ∀ (K : Type) [Group K] [Finite K],
    Group.IsNilpotent K → Odd (Nat.card K) →
      MannaMandalSylowBounds.H1 K → MannaMandalSylowBounds.H2 K
