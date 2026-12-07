import Mathlib

namespace InstitutionalBellman

/-- Harmonic CES production function with increasing returns θ = 3/2 and ρ = -1. -/
noncomputable def F_ces (A K L : ℝ) : ℝ :=
  A * ((2 * K * L) / (K + L)) ^ ((3 : ℝ) / 2)

/-- Master institutional effective productivity scalar (Eq. master_Ae). -/
noncomputable def A_eff (A0 alpha theta tau_p tau_u Nf : ℝ) : ℝ :=
  A0 * (tau_p ^ alpha) * (1 - tau_p - tau_u) * (Nf ^ (-(theta - 1)))

/-- Homogeneity of degree 3/2 of the harmonic CES production function. -/
theorem F_ces_homog (A c K L : ℝ) (hc : 0 < c) (hK : 0 < K) (hL : 0 < L) :
    F_ces A (c * K) (c * L) = c ^ ((3 : ℝ) / 2) * F_ces A K L := by
  unfold F_ces
  have hKL : c * K + c * L = c * (K + L) := by ring
  have hden : K + L ≠ 0 := ne_of_gt (add_pos hK hL)
  have hc0 : c ≠ 0 := ne_of_gt hc
  have hfrac : (2 * (c * K) * (c * L)) / (c * K + c * L) = c * ((2 * K * L) / (K + L)) := by
    rw [hKL]
    field_simp
  have hbase_nonneg : 0 ≤ (2 * K * L) / (K + L) := by positivity
  rw [hfrac, Real.mul_rpow (le_of_lt hc) hbase_nonneg]
  ring

/-- Fragmentation across N_f identical firms scales effective productivity by N_f^(-(theta - 1)) with theta = 3/2. -/
theorem fragmentation_sum (A K L Nf : ℝ) (hNf : 0 < Nf) (hK : 0 < K) (hL : 0 < L) :
    Nf * F_ces A (K / Nf) (L / Nf) = (A * Nf ^ (-(1 : ℝ) / 2)) * ((2 * K * L) / (K + L)) ^ ((3 : ℝ) / 2) := by
  have hKNf : 0 < K / Nf := div_pos hK hNf
  have hLNf : 0 < L / Nf := div_pos hL hNf
  have hKeq : K = Nf * (K / Nf) := by field_simp [ne_of_gt hNf]
  have hLeq : L = Nf * (L / Nf) := by field_simp [ne_of_gt hNf]
  have hhom := F_ces_homog A Nf (K / Nf) (L / Nf) hNf hKNf hLNf
  rw [← hKeq, ← hLeq] at hhom
  have hdiv : F_ces A (K / Nf) (L / Nf) = Nf ^ (-(3 : ℝ) / 2) * F_ces A K L := by
    rw [hhom]
    have hinv : Nf ^ (-(3 : ℝ) / 2) * Nf ^ ((3 : ℝ) / 2) = 1 := by
      rw [← Real.rpow_add hNf]
      norm_num
    calc
      F_ces A (K / Nf) (L / Nf)
          = (Nf ^ (-(3 : ℝ) / 2) * Nf ^ ((3 : ℝ) / 2)) * F_ces A (K / Nf) (L / Nf) := by rw [hinv, one_mul]
      _ = Nf ^ (-(3 : ℝ) / 2) * (Nf ^ ((3 : ℝ) / 2) * F_ces A (K / Nf) (L / Nf)) := by ring
  rw [hdiv]
  unfold F_ces
  have hNf1 : Nf * Nf ^ (-(3 : ℝ) / 2) = Nf ^ (-(1 : ℝ) / 2) := by
    conv_lhs => rw [← Real.rpow_one Nf]
    rw [← Real.rpow_add hNf]
    norm_num
  calc
    Nf * (Nf ^ (-(3 : ℝ) / 2) * (A * ((2 * K * L) / (K + L)) ^ ((3 : ℝ) / 2)))
        = A * (Nf * Nf ^ (-(3 : ℝ) / 2)) * ((2 * K * L) / (K + L)) ^ ((3 : ℝ) / 2) := by ring
    _ = (A * Nf ^ (-(1 : ℝ) / 2)) * ((2 * K * L) / (K + L)) ^ ((3 : ℝ) / 2) := by rw [hNf1]

/-- Barro optimal tax rule (Theorem 1): tau_p^alpha * (1 - tau_p - tau_u) is uniquely
    maximized on (0, 1 - tau_u) at tau_p* = (alpha / (1 + alpha)) * (1 - tau_u). -/
theorem barro_optimal_tax (alpha tau_p tau_u : ℝ)
    (halpha : 0 < alpha) (htp : 0 < tau_p) (hrem : 0 < 1 - tau_p - tau_u) :
    let tau_star := (alpha / (1 + alpha)) * (1 - tau_u)
    (tau_p ^ alpha) * (1 - tau_p - tau_u) ≤ (tau_star ^ alpha) * (1 - tau_star - tau_u) := by
  intro tau_star
  have h1u : 0 < 1 - tau_u := by linarith
  have h1a : 0 < 1 + alpha := by linarith
  have hts : 0 < tau_star := mul_pos (div_pos halpha h1a) h1u
  have hrem_star : 1 - tau_star - tau_u = (1 / (1 + alpha)) * (1 - tau_u) := by
    dsimp [tau_star]
    field_simp [ne_of_gt h1a]
    ring
  have hrem_star_pos : 0 < 1 - tau_star - tau_u := by
    rw [hrem_star]
    positivity
  -- Compare logs via Real.log_le_sub_one_of_pos
  have hr1 : 0 < tau_p / tau_star := div_pos htp hts
  have hr2 : 0 < (1 - tau_p - tau_u) / (1 - tau_star - tau_u) := div_pos hrem hrem_star_pos
  have hlog1 := Real.log_le_sub_one_of_pos hr1
  have hlog2 := Real.log_le_sub_one_of_pos hr2
  have hcomb : alpha * Real.log (tau_p / tau_star) + Real.log ((1 - tau_p - tau_u) / (1 - tau_star - tau_u)) ≤ 0 := by
    have hlin : alpha * (tau_p / tau_star - 1) + ((1 - tau_p - tau_u) / (1 - tau_star - tau_u) - 1) = 0 := by
      rw [hrem_star]
      dsimp [tau_star]
      field_simp [ne_of_gt h1a, ne_of_gt halpha, ne_of_gt h1u]
      ring
    nlinarith
  have hprod_pos : 0 < ((tau_p / tau_star) ^ alpha) * ((1 - tau_p - tau_u) / (1 - tau_star - tau_u)) := by
    positivity
  have hlog_prod : Real.log (((tau_p / tau_star) ^ alpha) * ((1 - tau_p - tau_u) / (1 - tau_star - tau_u))) ≤ 0 := by
    rw [Real.log_mul (by positivity) (ne_of_gt hr2), Real.log_rpow hr1]
    exact hcomb
  have hratio_le_one : ((tau_p / tau_star) ^ alpha) * ((1 - tau_p - tau_u) / (1 - tau_star - tau_u)) ≤ 1 := by
    have := Real.exp_le_exp.mpr hlog_prod
    rwa [Real.exp_log hprod_pos, Real.exp_zero] at this
  have hrpow_div : (tau_p / tau_star) ^ alpha = (tau_p ^ alpha) / (tau_star ^ alpha) :=
    Real.div_rpow (le_of_lt htp) (le_of_lt hts) alpha
  rw [hrpow_div] at hratio_le_one
  have hdenom_pos : 0 < (tau_star ^ alpha) * (1 - tau_star - tau_u) := by positivity
  have hmul := mul_le_mul_of_nonneg_right hratio_le_one (le_of_lt hdenom_pos)
  calc
    (tau_p ^ alpha) * (1 - tau_p - tau_u)
        = ((tau_p ^ alpha) / (tau_star ^ alpha) * ((1 - tau_p - tau_u) / (1 - tau_star - tau_u))) *
            ((tau_star ^ alpha) * (1 - tau_star - tau_u)) := by
          field_simp [ne_of_gt (Real.rpow_pos_of_pos hts alpha), ne_of_gt hrem_star_pos]
    _ ≤ 1 * ((tau_star ^ alpha) * (1 - tau_star - tau_u)) := hmul
    _ = (tau_star ^ alpha) * (1 - tau_star - tau_u) := one_mul _

/-- Algebraic repulsor floor (Theorem 1.2): for K > 0, (K + 1)^3 / K >= 27/4,
    which yields A_rep = (3 * sqrt(6) / 8) * (1 - q). -/
theorem barro_repulsor_algebraic (K : ℝ) (hK : 0 < K) :
    (27 : ℝ) / 4 ≤ (K + 1) ^ 3 / K := by
  rw [le_div_iff₀ hK]
  nlinarith [sq_nonneg (2 * K - 1)]

end InstitutionalBellman
