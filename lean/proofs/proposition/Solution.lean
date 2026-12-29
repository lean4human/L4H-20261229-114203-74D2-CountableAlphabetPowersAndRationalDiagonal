import Mathlib
import Target

theorem Hong.finitePower (A : Type) (hc : Countable A) (hi : Infinite A) (n : ℕ)
    (hn : 1 ≤ n) : Cardinal.mk (Fin n → A) = Cardinal.aleph0 := by
  have := hc
  have := hi
  have : Infinite (Fin n → A) :=
    Infinite.of_injective (fun (a : A) (_ : Fin n) => a) (by
      intro a b hab
      exact congrFun hab ⟨0, by omega⟩)
  exact Cardinal.mk_eq_aleph0 _

theorem Hong.sequencePower (A : Type) (hc : Countable A) (hi : Infinite A) :
    Cardinal.mk (ℕ → A) = Cardinal.continuum := by
  have := hc
  have := hi
  have hA : Cardinal.mk A = Cardinal.aleph0 := Cardinal.mk_eq_aleph0 A
  have hpow : Cardinal.mk A ^ Cardinal.mk ℕ = Cardinal.mk (ℕ → A) := Cardinal.power_def A ℕ
  rw [← hpow, hA, Cardinal.mk_nat, Cardinal.aleph0_power_aleph0]

theorem wishpool_solution : wishpool_target_prop := by
  refine ⟨fun A hc hi => ⟨fun n hn => Hong.finitePower A hc hi n hn,
    Hong.sequencePower A hc hi, ?_⟩, fun L => ⟨fun i => ?_, fun i => ?_⟩⟩
  · rw [Hong.sequencePower A hc hi]
    exact Cardinal.aleph0_lt_continuum
  · by_cases h : L i i = 1
    · exact Or.inr (by simp [h])
    · exact Or.inl (by simp [h])
  · by_cases h : L i i = 1
    · simp [h]
    · simpa [h] using fun hx => h hx.symm
