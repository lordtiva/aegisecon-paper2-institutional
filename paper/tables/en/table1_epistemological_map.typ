#figure(
  table(
    columns: (1.20fr, 1.25fr, 1.85fr, 2.25fr),
    inset: 4.5pt,
    align: left,
    stroke: 0.45pt + luma(160),
    fill: (x, y) => if y == 0 { rgb("#0b2c4d") } else if calc.even(y) { rgb("#f6f9fc") } else { white },
    table.header(
      text(fill: white, weight: "bold", size: 8.5pt)[Result (Section)],
      text(fill: white, weight: "bold", size: 8.5pt)[Object / Domain],
      text(fill: white, weight: "bold", size: 8.5pt)[Proved Property or Bound],
      text(fill: white, weight: "bold", size: 8.5pt)[Certification Method],
    ),
    [#text(size: 8.3pt)[*Theorem 1* (4.1)]], [#text(size: 8.3pt)[U-curve $A_e (tau_p, tau_u, N_f)$]], [#text(size: 8.3pt)[$tau_p^* = 0.20, A_e^"peak" = 0.7757$; thresholds $A_"rep" = 0.0735, A_"SN" = 0.0995, A_* = 0.0996$]], [#text(size: 8.3pt)[Lean 4 (`InstitutionalUCurve.lean`, `0 sorry`) + CES bifurcation]],
    [#text(size: 8.1pt)[*Proposition 1* (4.2)]], [#text(size: 8.1pt)[Fragmentation $N_f <-> tau_u^"eq"$]], [#text(size: 8.1pt)[Exact isomorphism; saddle-node collapse $N_(f,*) = 56.69 < N_(f,"SN") = 56.79$]], [#text(size: 7.7pt)[Lean 4 (`FragmentationIsomorphism.lean`, `0 sorry`) + fixed point]],
    [#text(size: 8.3pt)[*Proposition 2* (5.2)]], [#text(size: 8.3pt)[Atlas $A_e in [0.385, 0.780]$ ($63$ b.)]], [#text(size: 8.3pt)[$T_"cert" in [4, 7]$; $53.9 times$ area expansion in $(tau_p, tau_u)$ plane]], [#text(size: 8.3pt)[Zero-`libm` Rust B&B + 50-digit Decimal]],
    [#text(size: 8.3pt)[*Proposition 3* (5.3)]], [#text(size: 8.3pt)[Atlas $N_f in [1.00, 4.060]$ ($63$ b.)]], [#text(size: 8.3pt)[Certified escape up to $N_f^"max" = 4.060$ ($tau_u^"eq" = 40.3%$)]], [#text(size: 8.3pt)[Isomorphism + continuous 1D audit]],
    [#text(size: 8.1pt)[*Proposition 4* (6.2--6.4)]], [#text(size: 8.1pt)[Political Markov $p_"rev" in [2%, 18%]$]], [#text(size: 8.1pt)[7/7 coupled Doob pairs: $sup E[tau] in [20.82, 25.52]$; precautionary flight]], [#text(size: 8.1pt)[Rust/Decimal Doob audit + VFI]],
    [#text(size: 8.1pt)[*Theorem 2* (7.1)]], [#text(size: 8.1pt)[_Red Queen_ homothetic invariance]], [#text(size: 8.1pt)[Exact 2D $->$ 1D reduction in $hat(K)_t = K_t \/ E_t$; Bellman residual $5.68 times 10^(-14)$]], [#text(size: 7.9pt)[Lean 4 (`RedQueenHomothetic.lean`, `0 sorry`) + VFI]],
    [#text(size: 8.1pt)[*Proposition 5* (7.3)]], [#text(size: 8.1pt)[Surface $(g_H, tau_u)$ (9/9 b.)]], [#text(size: 8.1pt)[Certified escape up to $tau_u^"max" = 0.30$ ($sup E[tau] in [15.26, 31.84]$)]], [#text(size: 8.1pt)[Zero-`libm` Rust Markov Doob audit]],
    [#text(size: 8.3pt)[*Verification* (8)]], [#text(size: 8.3pt)[Archive `80/80` certificates]], [#text(size: 8.3pt)[Zero errors in zero-`libm` Rust and pure Python; `7/7` adversarial tests (`M1–M6` + control)]], [#text(size: 8.3pt)[IEEE-754 intervals + Lean 4 + SHA-256]],
  ),
  caption: [Epistemological map of the manuscript's results by domain and validation method.],
) <tab:epistemo>
