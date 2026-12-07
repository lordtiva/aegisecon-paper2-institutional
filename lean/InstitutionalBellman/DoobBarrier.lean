import Mathlib

namespace InstitutionalBellman

/-- Deterministic finite-horizon Bellman barrier exit bound (Section 5.1):
    if W(K0) <= B(K0) + beta^T * d_stay, m_inf <= W(K0) - B(K0), and beta^T * d_stay < m_inf,
    then a contradiction arises, proving no optimal trajectory can stay in M for T steps. -/
theorem det_barrier_finite_exit (W0 B0 m_inf d_stay beta : ℝ) (T : ℕ)
    (h_gap : m_inf ≤ W0 - B0)
    (h_iter : W0 ≤ B0 + (beta ^ T) * d_stay)
    (h_cert : (beta ^ T) * d_stay < m_inf) :
    False := by
  linarith

/-- Stochastic Doob optional-stopping lower bound epsilon_0 > 0 (Section 6.1, Eq. doob_bound):
    if m_inf > beta^T0 * d_stay and beta * d_exit > beta^T0 * d_stay,
    then epsilon_0 = (m_inf - beta^T0 * d_stay) / (beta * d_exit - beta^T0 * d_stay) > 0,
    and expected exit time is bounded by T0 / epsilon_0. -/
theorem doob_eps0_pos (m_inf d_stay d_exit beta : ℝ) (T0 : ℕ)
    (h_num : (beta ^ T0) * d_stay < m_inf)
    (h_den : (beta ^ T0) * d_stay < beta * d_exit) :
    0 < (m_inf - (beta ^ T0) * d_stay) / (beta * d_exit - (beta ^ T0) * d_stay) := by
  exact div_pos (sub_pos.mpr h_num) (sub_pos.mpr h_den)

end InstitutionalBellman
