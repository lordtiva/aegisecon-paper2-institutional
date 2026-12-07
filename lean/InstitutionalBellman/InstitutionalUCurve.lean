import Mathlib.Analysis.SpecialFunctions.Log.Basic
import Mathlib.Analysis.SpecialFunctions.Pow.Real
import Mathlib.Tactic

namespace InstitutionalBellman

noncomputable def effectiveA (A0 α τp τu Nf θ : ℝ) : ℝ :=
  A0 * τp ^ α * (1 - τp - τu) * Nf ^ (-(θ - 1))

noncomputable def τpStar (α τu : ℝ) : ℝ :=
  (α / (1 + α)) * (1 - τu)

lemma τpStar_pos {α τu : ℝ} (hα : 0 < α) (hτu : τu < 1) : 0 < τpStar α τu := by
  unfold τpStar
  positivity

lemma one_sub_τpStar_sub_τu {α τu : ℝ} (hα : 0 < α) :
    1 - τpStar α τu - τu = (1 - τu) / (1 + α) := by
  unfold τpStar
  have h1α : 1 + α ≠ 0 := by linarith
  field_simp
  ring

theorem effectiveA_pos {A0 α τp τu Nf θ : ℝ}
    (hA0 : 0 < A0) (hτp : 0 < τp) (hfeas : τp + τu < 1) (hNf : 0 < Nf) :
    0 < effectiveA A0 α τp τu Nf θ := by
  unfold effectiveA
  have h1 : 0 < 1 - τp - τu := by linarith
  have h2 : 0 < τp ^ α := Real.rpow_pos_of_pos hτp α
  have h3 : 0 < Nf ^ (-(θ - 1)) := Real.rpow_pos_of_pos hNf _
  positivity

theorem log_effectiveA_deriv_zero_iff {α τp τu : ℝ}
    (hα : 0 < α) (hτp : 0 < τp) (hfeas : τp + τu < 1) :
    α / τp - 1 / (1 - τp - τu) = 0 ↔ τp = τpStar α τu := by
  have h1 : 1 - τp - τu ≠ 0 := by linarith
  have hτp0 : τp ≠ 0 := ne_of_gt hτp
  have h1α : 1 + α ≠ 0 := by linarith
  unfold τpStar
  constructor
  · intro h
    have hmul : α * (1 - τp - τu) = τp := by
      field_simp at h
      linarith
    field_simp
    linarith
  · intro h
    rw [h]
    field_simp
    ring

theorem effectiveA_le_max {A0 α τp τu Nf θ : ℝ}
    (hA0 : 0 < A0) (hα : 0 < α) (hτp : 0 < τp) (hfeas : τp + τu < 1) (hNf : 0 < Nf) :
    effectiveA A0 α τp τu Nf θ ≤ effectiveA A0 α (τpStar α τu) τu Nf θ := by
  have hτu : τu < 1 := by linarith
  set p := τpStar α τu
  set q := 1 - p - τu
  have hp : 0 < p := τpStar_pos hα hτu
  have hq_eq : q = (1 - τu) / (1 + α) := one_sub_τpStar_sub_τu hα
  have hq : 0 < q := by rw [hq_eq]; positivity
  have hrem : 0 < 1 - τp - τu := by linarith
  have hlog1 : Real.log (τp / p) ≤ τp / p - 1 :=
    Real.log_le_sub_one_of_pos (div_pos hτp hp)
  have hlog2 : Real.log ((1 - τp - τu) / q) ≤ (1 - τp - τu) / q - 1 :=
    Real.log_le_sub_one_of_pos (div_pos hrem hq)
  have hsum_lin : α * (τp / p - 1) + ((1 - τp - τu) / q - 1) = 0 := by
    have h1α : 1 + α ≠ 0 := by linarith
    have h1u : 1 - τu ≠ 0 := by linarith
    have hp_def : p = (α / (1 + α)) * (1 - τu) := rfl
    rw [hp_def, hq_eq]
    field_simp
    ring
  have hcomb : α * Real.log (τp / p) + Real.log ((1 - τp - τu) / q) ≤ 0 := by
    nlinarith
  have hlog_prod :
      α * Real.log (τp / p) + Real.log ((1 - τp - τu) / q) =
      Real.log ((τp ^ α * (1 - τp - τu)) / (p ^ α * q)) := by
    have hpa : 0 < p ^ α := Real.rpow_pos_of_pos hp α
    have hτpa : 0 < τp ^ α := Real.rpow_pos_of_pos hτp α
    rw [← Real.log_rpow (div_pos hτp hp) α]
    rw [Real.div_rpow (le_of_lt hτp) (le_of_lt hp) α]
    rw [← Real.log_mul (div_pos hτpa hpa).ne' (div_pos hrem hq).ne']
    congr 1
    field_simp [hpa.ne', hq.ne']
  rw [hlog_prod] at hcomb
  have hdiv_pos : 0 < (τp ^ α * (1 - τp - τu)) / (p ^ α * q) := by
    have hpa : 0 < p ^ α := Real.rpow_pos_of_pos hp α
    have hτpa : 0 < τp ^ α := Real.rpow_pos_of_pos hτp α
    positivity
  have hle1 : (τp ^ α * (1 - τp - τu)) / (p ^ α * q) ≤ 1 := by
    rwa [Real.log_nonpos_iff hdiv_pos.le] at hcomb
  have hdenom : 0 < p ^ α * q := by
    have hpa : 0 < p ^ α := Real.rpow_pos_of_pos hp α
    positivity
  have hcore : τp ^ α * (1 - τp - τu) ≤ p ^ α * q := (div_le_one hdenom).mp hle1
  unfold effectiveA
  have hNf_pos : 0 < Nf ^ (-(θ - 1)) := Real.rpow_pos_of_pos hNf _
  have h1 := mul_le_mul_of_nonneg_left hcore hA0.le
  have h2 := mul_le_mul_of_nonneg_right h1 hNf_pos.le
  simpa only [mul_assoc] using h2

theorem effectiveA_lt_max_of_ne {A0 α τp τu Nf θ : ℝ}
    (hA0 : 0 < A0) (hα : 0 < α) (hτp : 0 < τp) (hfeas : τp + τu < 1) (hNf : 0 < Nf)
    (hne : τp ≠ τpStar α τu) :
    effectiveA A0 α τp τu Nf θ < effectiveA A0 α (τpStar α τu) τu Nf θ := by
  have hτu : τu < 1 := by linarith
  set p := τpStar α τu
  set q := 1 - p - τu
  have hp : 0 < p := τpStar_pos hα hτu
  have hq_eq : q = (1 - τu) / (1 + α) := one_sub_τpStar_sub_τu hα
  have hq : 0 < q := by rw [hq_eq]; positivity
  have hrem : 0 < 1 - τp - τu := by linarith
  have hratio_ne : τp / p ≠ 1 := by
    intro h
    apply hne
    have hp0 : p ≠ 0 := ne_of_gt hp
    field_simp at h
    linarith
  have hlog1 : Real.log (τp / p) < τp / p - 1 :=
    Real.log_lt_sub_one_of_pos (div_pos hτp hp) hratio_ne
  have hlog2 : Real.log ((1 - τp - τu) / q) ≤ (1 - τp - τu) / q - 1 :=
    Real.log_le_sub_one_of_pos (div_pos hrem hq)
  have hsum_lin : α * (τp / p - 1) + ((1 - τp - τu) / q - 1) = 0 := by
    have h1α : 1 + α ≠ 0 := by linarith
    have h1u : 1 - τu ≠ 0 := by linarith
    have hp_def : p = (α / (1 + α)) * (1 - τu) := rfl
    rw [hp_def, hq_eq]
    field_simp
    ring
  have hcomb : α * Real.log (τp / p) + Real.log ((1 - τp - τu) / q) < 0 := by
    nlinarith
  have hlog_prod :
      α * Real.log (τp / p) + Real.log ((1 - τp - τu) / q) =
      Real.log ((τp ^ α * (1 - τp - τu)) / (p ^ α * q)) := by
    have hpa : 0 < p ^ α := Real.rpow_pos_of_pos hp α
    have hτpa : 0 < τp ^ α := Real.rpow_pos_of_pos hτp α
    rw [← Real.log_rpow (div_pos hτp hp) α]
    rw [Real.div_rpow (le_of_lt hτp) (le_of_lt hp) α]
    rw [← Real.log_mul (div_pos hτpa hpa).ne' (div_pos hrem hq).ne']
    congr 1
    field_simp [hpa.ne', hq.ne']
  rw [hlog_prod] at hcomb
  have hdiv_pos : 0 < (τp ^ α * (1 - τp - τu)) / (p ^ α * q) := by
    have hpa : 0 < p ^ α := Real.rpow_pos_of_pos hp α
    have hτpa : 0 < τp ^ α := Real.rpow_pos_of_pos hτp α
    positivity
  have hlt1 : (τp ^ α * (1 - τp - τu)) / (p ^ α * q) < 1 := by
    rwa [Real.log_neg_iff hdiv_pos] at hcomb
  have hdenom : 0 < p ^ α * q := by
    have hpa : 0 < p ^ α := Real.rpow_pos_of_pos hp α
    positivity
  have hcore : τp ^ α * (1 - τp - τu) < p ^ α * q := (div_lt_one hdenom).mp hlt1
  unfold effectiveA
  have hNf_pos : 0 < Nf ^ (-(θ - 1)) := Real.rpow_pos_of_pos hNf _
  have h1 := mul_lt_mul_of_pos_left hcore hA0
  have h2 := mul_lt_mul_of_pos_right h1 hNf_pos
  simpa only [mul_assoc] using h2

theorem physical_repulsor_floor {Ae q K : ℝ}
    (hK : 0 < K) (hq : q ≤ 1)
    (hfeas : Ae * (2 * K / (K + 1)) ^ ((3 : ℝ) / 2) ≥ (1 - q) * K) :
    Ae ≥ (3 * Real.sqrt 6 / 8) * (1 - q) := by
  have hpoly : (27 : ℝ) / 4 * K ≤ (K + 1) ^ 3 := by
    have hsq : 0 ≤ (2 * K - 1) ^ 2 * (K + 4) := by positivity
    linarith
  have hK1 : 0 < K + 1 := by linarith
  have hfrac_nonneg : 0 ≤ 2 * K / (K + 1) := by positivity
  have h_rpow_sq :
      ((2 * K / (K + 1)) ^ ((3 : ℝ) / 2)) ^ 2 ≤ ((8 / (3 * Real.sqrt 6)) * K) ^ 2 := by
    have hpow : ((2 * K / (K + 1)) ^ ((3 : ℝ) / 2)) ^ 2 = (2 * K / (K + 1)) ^ 3 := by
      rw [← Real.rpow_natCast ((2 * K / (K + 1)) ^ ((3 : ℝ) / 2)) 2]
      rw [← Real.rpow_mul hfrac_nonneg]
      norm_num
    rw [hpow]
    have hrhs_sq : ((8 / (3 * Real.sqrt 6)) * K) ^ 2 = (32 / 27) * K ^ 2 := by
      have hs6 : (Real.sqrt 6) ^ 2 = 6 := Real.sq_sqrt (by norm_num)
      calc
        ((8 / (3 * Real.sqrt 6)) * K) ^ 2
            = 64 / (9 * (Real.sqrt 6) ^ 2) * K ^ 2 := by ring
        _ = 64 / (9 * 6) * K ^ 2 := by rw [hs6]
        _ = (32 / 27) * K ^ 2 := by ring
    rw [hrhs_sq]
    have hK1_3 : 0 < (K + 1) ^ 3 := by positivity
    calc
      (2 * K / (K + 1)) ^ 3 = 8 * K ^ 3 / (K + 1) ^ 3 := by rw [div_pow]; ring
      _ ≤ 8 * K ^ 3 / ((27 / 4) * K) := by
        apply div_le_div_of_nonneg_left (by positivity) (by positivity) hpoly
      _ = (32 / 27) * K ^ 2 := by
        have hK0 : K ≠ 0 := ne_of_gt hK
        field_simp
        ring
  have h_rpow_le : (2 * K / (K + 1)) ^ ((3 : ℝ) / 2) ≤ (8 / (3 * Real.sqrt 6)) * K := by
    have hrhs_nonneg : 0 ≤ (8 / (3 * Real.sqrt 6)) * K := by positivity
    nlinarith [sq_nonneg ((2 * K / (K + 1)) ^ ((3 : ℝ) / 2) - (8 / (3 * Real.sqrt 6)) * K)]
  have hAe_nonneg : 0 ≤ Ae := by
    by_contra hneg
    have hlt : Ae < 0 := lt_of_not_ge hneg
    have hpow_pos : 0 < (2 * K / (K + 1)) ^ ((3 : ℝ) / 2) :=
      Real.rpow_pos_of_pos (by positivity) _
    have h1 : Ae * (2 * K / (K + 1)) ^ ((3 : ℝ) / 2) < 0 := mul_neg_of_neg_of_pos hlt hpow_pos
    have h2 : 0 ≤ (1 - q) * K := by
      have : 0 ≤ 1 - q := by linarith
      positivity
    linarith
  have hmult : Ae * ((8 / (3 * Real.sqrt 6)) * K) ≥ (1 - q) * K := by
    nlinarith
  have hs6_pos : 0 < Real.sqrt 6 := Real.sqrt_pos.mpr (by norm_num)
  have hK0 : K ≠ 0 := ne_of_gt hK
  have h_inv : Ae * (8 / (3 * Real.sqrt 6)) ≥ 1 - q := by
    nlinarith
  calc
    Ae = (Ae * (8 / (3 * Real.sqrt 6))) * (3 * Real.sqrt 6 / 8) := by
      have hs6_ne : Real.sqrt 6 ≠ 0 := ne_of_gt hs6_pos
      field_simp
    _ ≥ (1 - q) * (3 * Real.sqrt 6 / 8) := by
      apply mul_le_mul_of_nonneg_right h_inv (by positivity)
    _ = (3 * Real.sqrt 6 / 8) * (1 - q) := by ring

theorem skiba_envelope_u_curve {s_inf A0 α τp τu Nf θ : ℝ}
    (hs : 0 < s_inf) (hA0 : 0 < A0) (hα : 0 < α)
    (hτp : 0 < τp) (hfeas : τp + τu < 1) (hNf : 0 < Nf) :
    s_inf * (effectiveA A0 α (τpStar α τu) τu Nf θ) ^ (-2 : ℝ) ≤
      s_inf * (effectiveA A0 α τp τu Nf θ) ^ (-2 : ℝ) := by
  have hAe_pos : 0 < effectiveA A0 α τp τu Nf θ := effectiveA_pos hA0 hτp hfeas hNf
  have hAmax_le : effectiveA A0 α τp τu Nf θ ≤ effectiveA A0 α (τpStar α τu) τu Nf θ :=
    effectiveA_le_max hA0 hα hτp hfeas hNf
  have hrpow : (effectiveA A0 α (τpStar α τu) τu Nf θ) ^ (-2 : ℝ) ≤
      (effectiveA A0 α τp τu Nf θ) ^ (-2 : ℝ) :=
    Real.rpow_le_rpow_of_nonpos hAe_pos hAmax_le (by norm_num)
  exact mul_le_mul_of_nonneg_left hrpow (le_of_lt hs)

end InstitutionalBellman
