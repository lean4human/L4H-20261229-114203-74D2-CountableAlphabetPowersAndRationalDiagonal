import Mathlib

def wishpool_target_prop : Prop := (
(∀ A : Type, Countable A → Infinite A → (∀ n : ℕ, 1 ≤ n → Cardinal.mk (Fin n → A) = Cardinal.aleph0) ∧ Cardinal.mk (ℕ → A) = Cardinal.continuum ∧ Cardinal.aleph0 < Cardinal.mk (ℕ → A)) ∧ (∀ L : ℕ → ℕ → ℚ, let t : ℕ → ℚ := fun i => if L i i = 1 then 2 else 1; (∀ i, t i = 1 ∨ t i = 2) ∧ (∀ i, t i ≠ L i i))
)
