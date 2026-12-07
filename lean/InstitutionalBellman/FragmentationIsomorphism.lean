import InstitutionalBellman.InstitutionalUCurve

namespace InstitutionalBellman

noncomputable def tauUEquiv (τp Nf θ : ℝ) : ℝ :=
  (1 - τp) * (1 - Nf ^ (-(θ - 1)))

theorem fragmentation_bureaucracy_isomorphism
    {A0 α τp Nf θ : ℝ} (hNf : 0 < Nf) :
    effectiveA A0 α τp 0 Nf θ = effectiveA A0 α τp (tauUEquiv τp Nf θ) 1 θ := by
  unfold effectiveA tauUEquiv
  have h1 : (1 : ℝ) ^ (-(θ - 1)) = 1 := Real.one_rpow _
  rw [h1]
  ring

theorem tauUEquiv_mem_Ico {τp Nf θ : ℝ}
    (hτp0 : 0 ≤ τp) (hτp1 : τp < 1) (hNf : 1 ≤ Nf) (hθ : 1 ≤ θ) :
    0 ≤ tauUEquiv τp Nf θ ∧ tauUEquiv τp Nf θ < 1 - τp := by
  unfold tauUEquiv
  have hNf_pos : 0 < Nf := by linarith
  have hexp_nonpos : -(θ - 1) ≤ 0 := by linarith
  have hrpow_pos : 0 < Nf ^ (-(θ - 1)) := Real.rpow_pos_of_pos hNf_pos _
  have hrpow_le_one : Nf ^ (-(θ - 1)) ≤ 1 :=
    Real.rpow_le_one_of_one_le_of_nonpos hNf hexp_nonpos
  have h1τp : 0 < 1 - τp := by linarith
  constructor
  · have : 0 ≤ 1 - Nf ^ (-(θ - 1)) := by linarith
    exact mul_nonneg (le_of_lt h1τp) this
  · have hlt : 1 - Nf ^ (-(θ - 1)) < 1 := by linarith
    nlinarith

theorem tauUEquiv_four_harmonic :
    tauUEquiv (1 / 5 : ℝ) 4 (3 / 2 : ℝ) = 2 / 5 := by
  unfold tauUEquiv
  have h4 : (4 : ℝ) ^ (-((3 / 2 : ℝ) - 1)) = 1 / 2 := by
    have h2 : (4 : ℝ) = 2 ^ (2 : ℝ) := by norm_num
    rw [h2, ← Real.rpow_mul (by norm_num)]
    norm_num
  rw [h4]
  norm_num

end InstitutionalBellman
