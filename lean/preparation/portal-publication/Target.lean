import Mathlib

open Finset

/-- The distinct sums of endpoint labels on edges. -/
noncomputable def HaslegraveQ54.edgeSums {V : Type*} [Fintype V]
    (G : SimpleGraph V) (f : V → ℤ) : Finset ℤ := by
  classical
  exact (univ.filter (fun p : V × V => G.Adj p.1 p.2)).image
    (fun p => f p.1 + f p.2)

/-- An exclusive sum labelling after adjoining r isolated vertices. -/
def HaslegraveQ54.ExclusiveLabelling {V : Type*} (G : SimpleGraph V)
    (r : ℕ) (f : V ⊕ Fin r → ℤ) : Prop :=
  Function.Injective f ∧ (∀ x, 0 < f x) ∧
  (∀ x y, x ≠ y → ((G.sum (⊥ : SimpleGraph (Fin r))).Adj x y ↔
    ∃ z, f x + f y = f z)) ∧
  (∀ z, (∃ x y, (G.sum (⊥ : SimpleGraph (Fin r))).Adj x y ∧
    f x + f y = f z) → ∃ i : Fin r, z = Sum.inr i)

/-- Haslegrave, Question 5.4. A single bound K works for every threshold N. -/
def wishpool_target_prop : Prop :=
  ∃ K : ℕ, ∀ N : ℕ, ∃ n : ℕ, ∃ G : SimpleGraph (Fin n),
    (∃ f : Fin n → ℤ, Function.Injective f ∧ (HaslegraveQ54.edgeSums G f).card ≤ K) ∧
    ∀ (r : ℕ) (g : Fin n ⊕ Fin r → ℤ),
      HaslegraveQ54.ExclusiveLabelling G r g → N < r
