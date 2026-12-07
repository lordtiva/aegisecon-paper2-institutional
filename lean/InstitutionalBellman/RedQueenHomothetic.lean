import Mathlib.Analysis.SpecialFunctions.Log.Basic
import Mathlib.Tactic

namespace InstitutionalBellman

section RedQueen

variable {Ω : Type*} [Fintype Ω]

theorem red_queen_budget_rescaling
    {c K Kp q E g Fval : ℝ} (hE : 0 < E) (hg : 0 < 1 + g) :
    c + Kp = q * K + E * Fval ↔
      c / ((1 + g) * E) + Kp / ((1 + g) * E) =
        (q / (1 + g)) * (K / E) + (1 / (1 + g)) * Fval := by
  have hE0 : E ≠ 0 := ne_of_gt hE
  have hg0 : 1 + g ≠ 0 := ne_of_gt hg
  constructor
  · intro h
    field_simp
    nlinarith
  · intro h
    field_simp at h
    have hmul : (c + Kp) = q * K + E * Fval := by
      have hdiv : ((1 + g) * E) ≠ 0 := mul_ne_zero hg0 hE0
      nlinarith
    exact hmul

theorem red_queen_bellman_identity
    (η β E : ℝ) (g : Ω → ℝ) (P : Ω → Ω → ℝ) (φ : Ω → ℝ)
    (Vhat : ℝ → Ω → ℝ) (c K' : ℝ) (ω : Ω)
    (hE : 0 < E) (hc : 0 < c) (hg : ∀ ω', 0 < 1 + g ω')
    (hβ1 : β ≠ 1)
    (hP_row : ∑ ω' : Ω, P ω ω' = 1)
    (hφ : φ ω = (η / (1 - β)) * Real.log (1 + g ω) + β * ∑ ω' : Ω, P ω ω' * φ ω') :
    η * Real.log c + (1 - η) * Real.log 1 +
        β * ∑ ω' : Ω, P ω ω' *
          (Vhat (K' / ((1 + g ω) * E)) ω' + φ ω' + (η / (1 - β)) * Real.log ((1 + g ω) * E)) =
      (η * Real.log (c / ((1 + g ω) * E)) + (1 - η) * Real.log 1 +
        β * ∑ ω' : Ω, P ω ω' * Vhat (K' / ((1 + g ω) * E)) ω') +
        φ ω + (η / (1 - β)) * Real.log E := by
  have hgω : 0 < 1 + g ω := hg ω
  have h1β : 1 - β ≠ 0 := sub_ne_zero.mpr (Ne.symm hβ1)
  have hlog_c :
      Real.log c = Real.log (c / ((1 + g ω) * E)) + Real.log (1 + g ω) + Real.log E := by
    have hprod : 0 < (1 + g ω) * E := mul_pos hgω hE
    rw [Real.log_div hc.ne' hprod.ne', Real.log_mul hgω.ne' hE.ne']
    ring
  have hlog_gE : Real.log ((1 + g ω) * E) = Real.log (1 + g ω) + Real.log E :=
    Real.log_mul hgω.ne' hE.ne'
  have hsum_split :
      ∑ ω' : Ω, P ω ω' *
        (Vhat (K' / ((1 + g ω) * E)) ω' + φ ω' + (η / (1 - β)) * Real.log ((1 + g ω) * E)) =
      (∑ ω' : Ω, P ω ω' * Vhat (K' / ((1 + g ω) * E)) ω') +
      (∑ ω' : Ω, P ω ω' * φ ω') +
      ((η / (1 - β)) * (Real.log (1 + g ω) + Real.log E)) * (∑ ω' : Ω, P ω ω') := by
    simp_rw [mul_add, Finset.sum_add_distrib, ← Finset.sum_mul, hlog_gE]
    ring
  rw [hsum_split, hP_row, mul_one, hlog_c, hφ]
  field_simp
  ring

theorem red_queen_shift_unique [Nonempty Ω]
    (β : ℝ) (hβ0 : 0 ≤ β) (hβ1 : β < 1)
    (P : Ω → Ω → ℝ) (hP_nonneg : ∀ i j, 0 ≤ P i j) (hP_row : ∀ i, ∑ j : Ω, P i j = 1)
    (b φ₁ φ₂ : Ω → ℝ)
    (h1 : ∀ i, φ₁ i = b i + β * ∑ j : Ω, P i j * φ₁ j)
    (h2 : ∀ i, φ₂ i = b i + β * ∑ j : Ω, P i j * φ₂ j) :
    φ₁ = φ₂ := by
  let d : Ω → ℝ := fun i => |φ₁ i - φ₂ i|
  obtain ⟨i₀, _, hi₀⟩ := Finset.exists_max_image Finset.univ d Finset.univ_nonempty
  have hmax : ∀ j, d j ≤ d i₀ := fun j => hi₀ j (Finset.mem_univ j)
  have h_step : d i₀ ≤ β * d i₀ := by
    have hdiff : φ₁ i₀ - φ₂ i₀ = β * ∑ j : Ω, P i₀ j * (φ₁ j - φ₂ j) := by
      rw [h1 i₀, h2 i₀]
      simp_rw [mul_sub, Finset.sum_sub_distrib]
      ring
    have habs : d i₀ = β * |∑ j : Ω, P i₀ j * (φ₁ j - φ₂ j)| := by
      dsimp [d]
      rw [hdiff, abs_mul, abs_of_nonneg hβ0]
    have htri : |∑ j : Ω, P i₀ j * (φ₁ j - φ₂ j)| ≤ ∑ j : Ω, P i₀ j * d j := by
      calc
        |∑ j : Ω, P i₀ j * (φ₁ j - φ₂ j)|
            ≤ ∑ j : Ω, |P i₀ j * (φ₁ j - φ₂ j)| := Finset.abs_sum_le_sum_abs _ _
        _ = ∑ j : Ω, P i₀ j * d j := by
          refine Finset.sum_congr rfl fun j _ => ?_
          rw [abs_mul, abs_of_nonneg (hP_nonneg i₀ j)]
    have hbound : ∑ j : Ω, P i₀ j * d j ≤ d i₀ := by
      calc
        ∑ j : Ω, P i₀ j * d j
            ≤ ∑ j : Ω, P i₀ j * d i₀ :=
          Finset.sum_le_sum fun j _ => mul_le_mul_of_nonneg_left (hmax j) (hP_nonneg i₀ j)
        _ = (∑ j : Ω, P i₀ j) * d i₀ := by rw [← Finset.sum_mul]
        _ = d i₀ := by rw [hP_row i₀, one_mul]
    nlinarith
  have hd0 : d i₀ = 0 := by
    have hnn : 0 ≤ d i₀ := abs_nonneg _
    nlinarith
  funext i
  have hdi : d i = 0 := le_antisymm (by linarith [hmax i]) (abs_nonneg _)
  exact sub_eq_zero.mp (abs_eq_zero.mp hdi)

end RedQueen

end InstitutionalBellman
