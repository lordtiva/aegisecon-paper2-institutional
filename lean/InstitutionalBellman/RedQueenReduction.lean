import InstitutionalBellman.CESInstitutional

namespace InstitutionalBellman

/-- Exact budget-constraint reduction in efficiency units K_hat = K / E (Theorem 2).
    Dividing c + K' = q * K + E * F_ces(A_e, K/E, L) by (1 + g) * E yields
    c_tilde + K'_hat = (q / (1 + g)) * K_hat + (A_e / (1 + g)) * F_ces(1, K_hat, L). -/
theorem bellman_rescaled_budget (A_e q g E K K' c L : ℝ)
    (hg : 0 < 1 + g) (hE : 0 < E)
    (hbudget : c + K' = q * K + E * F_ces A_e (K / E) L) :
    c / ((1 + g) * E) + K' / ((1 + g) * E) =
      (q / (1 + g)) * (K / E) + (A_e / (1 + g)) * F_ces 1 (K / E) L := by
  have hgE : (1 + g) * E ≠ 0 := ne_of_gt (mul_pos hg hE)
  have hE0 : E ≠ 0 := ne_of_gt hE
  have hg0 : 1 + g ≠ 0 := ne_of_gt hg
  unfold F_ces at hbudget ⊢
  calc
    c / ((1 + g) * E) + K' / ((1 + g) * E)
        = (c + K') / ((1 + g) * E) := by ring
    _ = (q * K + E * (A_e * ((2 * (K / E) * L) / (K / E + L)) ^ ((3 : ℝ) / 2))) / ((1 + g) * E) := by
        rw [hbudget]
    _ = (q / (1 + g)) * (K / E) +
          (A_e / (1 + g)) * (1 * ((2 * (K / E) * L) / (K / E + L)) ^ ((3 : ℝ) / 2)) := by
        field_simp [hg0, hE0]
        ring

/-- Exact additive separation of log-utility and frontier level log E (Theorem 2.1):
    eta * log(c) + (1 - eta) * log(1 - L) + beta * (V_hat + phi' + (eta / (1 - beta)) * log((1 + g) * E))
    absorbs (eta / (1 - beta)) * log(E) and (eta / (1 - beta)) * log(1 + g) identically. -/
theorem homothetic_log_decomp (eta beta g E c_tilde L V_hat phi' : ℝ)
    (hbeta : beta ≠ 1) (hg : 0 < 1 + g) (hE : 0 < E) (hc : 0 < c_tilde) :
    let c := (1 + g) * E * c_tilde
    eta * Real.log c + (1 - eta) * Real.log (1 - L) +
      beta * (V_hat + phi' + (eta / (1 - beta)) * Real.log ((1 + g) * E)) =
      (eta * Real.log c_tilde + (1 - eta) * Real.log (1 - L) + beta * V_hat) +
        ((eta / (1 - beta)) * Real.log (1 + g) + beta * phi') +
        (eta / (1 - beta)) * Real.log E := by
  intro c
  have h1b : 1 - beta ≠ 0 := sub_ne_zero.mpr hbeta.symm
  have hgE : (1 + g) * E ≠ 0 := ne_of_gt (mul_pos hg hE)
  have hlog_c : Real.log c = Real.log (1 + g) + Real.log E + Real.log c_tilde := by
    dsimp [c]
    rw [Real.log_mul hgE (ne_of_gt hc), Real.log_mul (ne_of_gt hg) (ne_of_gt hE)]
  have hlog_gE : Real.log ((1 + g) * E) = Real.log (1 + g) + Real.log E :=
    Real.log_mul (ne_of_gt hg) (ne_of_gt hE)
  rw [hlog_c, hlog_gE]
  field_simp [h1b]
  ring

end InstitutionalBellman
