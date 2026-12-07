import InstitutionalBellman.CESInstitutional

namespace InstitutionalBellman

/-- Equivalent unproductive bureaucracy rate induced by firm fragmentation N_f (Proposition 1). -/
noncomputable def tau_u_eq (theta tau_p Nf : ℝ) : ℝ :=
  (1 - tau_p) * (1 - Nf ^ (-(theta - 1)))

/-- Exact isomorphism between firm fragmentation (tau_u = 0, N_f) and unproductive bureaucracy
    (tau_u = tau_u_eq, N_f = 1) at any productive tax rate tau_p (Proposition 1). -/
theorem frag_iso_exact (A0 alpha theta tau_p Nf : ℝ) :
    A_eff A0 alpha theta tau_p 0 Nf =
      A_eff A0 alpha theta tau_p (tau_u_eq theta tau_p Nf) 1 := by
  unfold A_eff tau_u_eq
  rw [Real.one_rpow]
  ring

/-- Canonical evaluation (Proposition 1.1): at tau_p = 0.20, theta = 3/2, N_f = 4,
    fragmentation is exactly equivalent to 40% unproductive bureaucracy (tau_u_eq = 0.40). -/
theorem frag_iso_canonical_nf4 :
    tau_u_eq ((3 : ℝ) / 2) ((1 : ℝ) / 5) 4 = (2 : ℝ) / 5 := by
  unfold tau_u_eq
  have h4 : (4 : ℝ) = (2 : ℝ) ^ (2 : ℝ) := by norm_num
  have hpow : (4 : ℝ) ^ (-(((3 : ℝ) / 2) - 1)) = (1 : ℝ) / 2 := by
    rw [h4, ← Real.rpow_mul (by norm_num : (0 : ℝ) ≤ 2)]
    norm_num
    rw [show (-1 : ℝ) = -(1 : ℝ) by rfl, Real.rpow_neg (by norm_num : (0 : ℝ) ≤ 2), Real.rpow_one]
  rw [hpow]
  norm_num

/-- Monotonicity of equivalent bureaucracy in fragmentation N_f when theta > 1 and tau_p < 1. -/
theorem tau_u_eq_mono (theta tau_p Nf1 Nf2 : ℝ)
    (htheta : 1 < theta) (htp : tau_p < 1) (h1 : 0 < Nf1) (h12 : Nf1 ≤ Nf2) :
    tau_u_eq theta tau_p Nf1 ≤ tau_u_eq theta tau_p Nf2 := by
  unfold tau_u_eq
  have hexp : 0 < theta - 1 := by linarith
  have hrpow : Nf2 ^ (-(theta - 1)) ≤ Nf1 ^ (-(theta - 1)) := by
    rw [Real.rpow_neg (le_of_lt (lt_of_lt_of_le h1 h12)), Real.rpow_neg (le_of_lt h1)]
    rw [one_div, one_div]
    exact inv_anti₀ (Real.rpow_pos_of_pos h1 _) (Real.rpow_le_rpow (le_of_lt h1) h12 (le_of_lt hexp))
  have h1tp : 0 ≤ 1 - tau_p := by linarith
  exact mul_le_mul_of_nonneg_left (by linarith) h1tp

end InstitutionalBellman
