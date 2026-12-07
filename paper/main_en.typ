#import "style.typ": *

#show: aegisecon_paper.with(
  title: "Institutional Traps, Firm Scale, and \"Red Queen\" Dynamics",
  subtitle: [Productive Public Spending, Firm Fragmentation, and Technological Waves via CEGIS-LP Bellman Barriers],
  short_title: [Institutional Traps, Firm Scale, and "Red Queen" Dynamics],
  paper_num: 2,
  lang: "en",
  date_str: "December 2026",
  repo_slug: "aegisecon-paper2-institutional",
  abstract: [
    Why do many economies that execute partial fiscal reforms remain trapped in low-income equilibria or diverge in the face of global technological accelerations? In this paper we unify three domestic institutional distortions —under- or over-provision of productive public spending ($tau_p$), unproductive bureaucracy ($tau_u$), and regulatory firm-size fragmentation ($N_f$)— into an exact effective productivity scalar $A_e (tau_p, tau_u, N_f) = A_0 tau_p^alpha (1 - tau_p - tau_u) N_f^(-(theta - 1))$ under a harmonic CES technology with increasing returns ($theta = 3\/2$). Coupling this institutional triad with Markovian political-fiscal alternation and a stochastic exogenous technological frontier $E_(t+1) = (1 + g_omega) E_t$ (*Red Queen* dynamics), we prove via homothetic rescaling that the two-dimensional problem collapses exactly to a one-dimensional Markov decision process in efficiency units with regime-dependent parameters $tilde(A)_omega = A_(e,omega)\/(1 + g_omega)$ and $tilde(q)_omega = q\/(1 + g_omega)$. Combining analytical theory mechanized in Lean 4 (`InstitutionalBellman`) with deterministic *CEGIS-LP* (`log-PWL`) synthesis, Doob optional stopping, and `libm`-free continuous interval auditing, we deliver four main results: (i) we derive the *Institutional U-Curve* of the critical Skiba threshold ($tau_p^* = 0.20$, $A_e^"peak" = 0.7757$) and the exact isomorphism between firm fragmentation and bureaucracy ($N_f = 4 <==> tau_u^"eq" = 0.40$; saddle-node collapse at $N_(f,*) = 56.69 < N_(f,"SN") = 56.79$); (ii) we expand the certified institutional area by $53.9 times$ over the baseline framework via a gap-free $63$-band continuous atlas ($A_e in [0.385, 0.780]$, $N_f in [1.00, 4.060]$, $T_"cert" in [4, 7]$); (iii) we certify 7/7 coupled Doob pairs under political volatility ($sup E[tau] in [20.82, 25.52]$) and uncover a *precautionary flight to safety* in continuous VFI (as $p_"rev"$ rises from $2%$ to $18%$, $max E_"VFI" [tau_H]$ falls from `3.483` to `3.444`); and (iv) we formally and numerically verify the pure *Red Queen* paradox, certifying 9/9 $(g_H, tau_u)$ regimes up to $tau_u^"max" = 0.30$ across a frozen archive of `80/80` certificates independently audited in zero-`libm` Rust and pure Python.
  ],
  keywords: [Institutional U-curve, firm fragmentation, Red Queen dynamics, Skiba points, Bellman barriers, CEGIS-LP, Doob optional stopping, Lean 4],
  jel: [`O11`, `O41`, `H21`, `H54`, `L11`, `C61`.],
)

// ============================================================================
// SECTION 1: INTRODUCTION AND EPISTEMOLOGICAL MAP
// ============================================================================
= Introduction and Epistemological Map

A central question in development macroeconomics is why incomplete fiscal or regulatory reforms so often fail to trigger sustained growth. Many developing countries partially improve public infrastructure or cut an isolated tax rate, yet remain stuck in a low-income basin or suffer periodic reversals that abort capital accumulation before crossing the critical takeoff threshold. Since the seminal contributions of Skiba (1978), Majumdar and Mitra (1982), and Dechert and Nishimura (1983), we know that in the presence of increasing returns to scale the planner's value function ceases to be globally concave and an indifference threshold (Skiba point) emerges: below that threshold, the economy converges inexorably toward productive extinction or a poverty trap; above it, it escapes toward a prosperous steady state.

However, the classical poverty-trap literature largely analyzes a deterministic environment with exogenous, fixed total factor productivity. In practice, an economy's real capacity to escape the trap depends on the simultaneous interaction of four economic and institutional forces:
1. *Productive public infrastructure vs. tax distortion ($tau_p$):* following Barro (1990), under-provision of public goods paralyzes the marginal productivity of private capital, whereas excessive tax pressure confiscates the surplus needed for saving, inducing a non-monotone U-shaped relationship on minimum viable capital.
2. *Unproductive bureaucracy and rent capture ($tau_u$):* current expenditure that raises neither output nor household utility reduces the net appropriability of private income without generating compensating productive externalities.
3. *Regulatory fragmentation of firm size ($N_f$):* size-dependent labor, credit, and tax regulations (Restuccia & Rogerson, 2008; Hsieh & Klenow, 2009) force production to atomize into multiple suboptimal establishments, destroying aggregate scale economies of degree $theta > 1$.
4. *Political-fiscal volatility and "Red Queen" dynamics:* even under sound current institutions, agents discount the probability of political reversal toward populist or extractive regimes, while the world technological frontier $E_t$ advances at stochastic Markovian rate $E_(t+1) = (1 + g_omega) E_t$. Like Carroll's Red Queen (Van Valen, 1973), an economy accumulating slowly relative to $E_t$ may survive in a static world yet fall into the trap when an accelerated technological wave erupts.

To prevent these four blocks from operating as disconnected chapters and to endow the analysis with rigorous mathematical guarantees beyond heuristic discrete meshes or neural networks, we build on the *First Passage Bellman Barriers* (FPBB) framework of Milei and Reidel (2026) —on its *Minimum Viable Scale* (MVS) specification— and on the certified *CEGIS-LP* synthesis architecture and stochastic Doob converse theorem established in Paper 1 of this series (`aegisecon-paper1-mvs`; Segura, 2026a). The unifying methodological bridge rests on two exact algebraic identities established in Section 3: first, the entire domestic institutional triad collapses without approximation into a single effective productivity scalar:
$ A_e (tau_p, tau_u, N_f) = A_0 thin tau_p^alpha (1 - tau_p - tau_u) N_f^(-(theta - 1)), $ <eq:master_Ae>
and second, under stochastic growth of the world technological frontier $E_(t+1) = (1 + g_omega) E_t$, the dynamics in efficiency units $hat(K)_t = K_t \/ E_t$ collapse exactly to a *single one-dimensional Markov decision process* with regime-dependent effective parameters:
$ tilde(A)_omega = (A_e (tau_(p,omega), tau_(u,omega), N_(f,omega))) / (1 + g_omega), #h(18pt) tilde(q)_omega = q / (1 + g_omega). $ <eq:master_markov>

With this exact unification, the paper answers a single quantitative economic question: *under what combinations of domestic institutions, political alternation risk, and speed of the global technological frontier is it possible to certify finite-time escape from the vulnerable development region —and when is the economy condemned to divergence or extinction.*

== Four Structural Contributions

The manuscript articulates four concrete contributions in economic theory, formal verification, and reproducible scientific computing:

1. *Institutional U-Curve and Bureaucracy--Fragmentation Isomorphism (Section 4):* We analytically characterize the U-shaped dependence of the critical Skiba threshold on the infrastructure tax rate $tau_p$ (*Theorem 1*, mechanized in Lean 4), proving a unique productive maximum at $tau_p^* (tau_u) = gamma (1 - tau_u)$ ($tau_p^*(0) = 0.20$, $A_e^"peak" = 0.775739$) and exactly bounding the physical repulsor ($A_"rep" = 0.073485$), the saddle-node bifurcation ($A_"SN" = 0.099524$), the global Skiba/Maxwell threshold ($A_* = 0.099611$), and the numerical crossing with the average-product envelope ($A_"cross" = 0.110400$). Furthermore, we prove in Lean 4 an exact isomorphism between industrial fragmentation and unproductive bureaucratic spending: $tau_u^"eq" (N_f; tau_p) = (1 - tau_p)(1 - N_f^(-(theta - 1)))$ (*Proposition 1*). At $tau_p = 0.20$, fragmenting a firm into $N_f = 4$ units is exactly equivalent to a $40%$ bureaucratic extraction, while existence of the prosperous equilibrium collapses at $N_(f,*) = 56.69 < N_(f,"SN") = 56.79$ (or $N_(f,*)^"peak" = 60.65 < N_(f,"SN")^"pico" = 60.75$ under Barro's optimum).

2. *$53.9 times$ Expansion of the Certified Institutional Space (Section 5):* Using deterministic *CEGIS-LP* synthesis over `log-PWL` splines and 1D adaptive partitioning verified in `libm`-free interval arithmetic, we replace the tiny original viability island ($A_e >= 0.749$, $tau_p in [0.117245, 0.304799]$) with a continuous atlas of $63$ contiguous bands over $A_e in [0.385, 0.780]$ fixing $(q, beta, eta) = (0.92, 0.97, 0.70)$ (*Proposition 2*). This expands the certified area of the $(tau_p, tau_u)$ plane by a factor of $53.93 times$ (from $0.003445$ to $0.18579$), extends the viable band to $tau_p in [0.00507, 0.71083]$ with certified tolerable bureaucracy up to $tau_u^"max" = 0.4030$, and transfers deterministic certification to the entire firm-fragmentation corridor $N_f in [1.00, 4.060]$ with horizons $T_"cert" in [4, 7]$ (*Proposition 3*).

3. *Political-Fiscal Volatility and Certified Precautionary Flight (Section 6):* We model Markovian alternation between a reformist regime $G$ ($A_G = 0.775739$) and an adverse regime $B$ ($A_B = 0.45$), certifying 7/7 coupled pairs of Doob staying barriers (restricted Bellman supersolutions) on $M_"pol" = [0.10, 0.18)$ for $p_"rev" in [2%, 18%]$ and $p_"ref" in {0.25, 1\/3, 0.50}$ with bounded expected exit times $sup E[tau] in [20.82, 25.52]$ periods (*Proposition 4*). In locally refined continuous value function iteration (VFI), we demonstrate the existence of *precautionary flight to safety*: as reversal risk $p_"rev"$ rises from $2%$ to $18%$ ($p_"ref" = 1\/3$), the VFI expected maximum staying time $max_(M_"pol" times Omega) E_"VFI" [tau_H]$ **falls from `3.483` to `3.444` periods** because the planner preemptively accelerates saving to escape the vulnerable zone before suffering an adverse political turn.

4. *Stochastic "Red Queen" Dynamics and Zero-Trust Audit (Sections 7 and 8):* We mechanize in Lean 4 the exact homothetic collapse toward $hat(K)_t = K_t \/ E_t$ (*Theorem 2*, shift $phi = [21.3207, 23.1512]$ with maximum Bellman residual $5.68 times 10^(-14)$), illustrate the pure *Red Queen* paradox via counterfactual simulations from $hat(K)_0 = 0.034 in (hat(S)_L, hat(K)_H^*)$ for $tau_u = 0.55$, and certify 9/9 $(g_H, tau_u)$ configurations up to $tau_u^"max" = 0.30$ with Doob bounds between $15.26$ and $31.84$ periods (*Proposition 5*). All public verification is consolidated in a *zero-trust* repository with a frozen archive of `80/80` certificates passing in `libm`-free pure Rust, independent 50-digit pure-Python auditing, adversarial mutation tests, and mechanized Lean 4 formalization.

== Epistemological Map

Following the methodological rigor discipline of the AegisEcon series, Table 1 delineates exactly which statements are proved in Lean 4, which are certified over continuous regions of parameters and states via directed intervals, and which are explored numerically with high-resolution continuous VFI.

#include "tables/en/table1_epistemological_map.typ"

// ============================================================================
// SECTION 2: RELATED LITERATURE
// ============================================================================
= Related Literature

Our work converges three strands usually treated separately in growth macroeconomics, public finance, and formal verification of dynamical systems.

== Poverty Traps, Increasing Returns, and Skiba Points

Since the classic papers by Skiba (1978), Majumdar and Mitra (1982), and Dechert and Nishimura (1983), non-concave technologies are well known to generate multiple steady states separated by a critical indifference threshold $S > 0$. Economies identical in technology and preferences diverge depending on whether their initial capital stock $K_0$ lies above or below $S$. Subsequent work established existence, continuity, and comparative statics of these thresholds (Kamihigashi & Roy, 2007; Akao, Kamihigashi, & Nishimura, 2011; Akao et al., 2022) and classified their global heteroclinic bifurcations (Wagener, 2003), while Kraay and McKenzie (2014) debated the empirical relevance of poverty traps versus slow-growth episodes under institutional constraints.

Unlike the tradition focused on qualitative asymptotic theorems or fixed-point simulations on finite grids, Milei and Reidel (2026) proposed certifying explicit finite-time bounds via *First Passage Bellman Barriers* on a harmonic CES model with increasing returns ($theta = 3\/2$, $rho = -1$) and elastic labor. In Paper 1 of this series (Segura, 2026a), we sharpened the deterministic analytical bounds of that benchmark, built the *CEGIS-LP* synthesizer over `log-PWL` bases, and proved a stochastic Doob converse theorem coupled to optimal selection. The present paper deploys that machinery on central questions in institutional economics and development: how fiscal design, industrial structure, political credibility, and exogenous technical progress shape the geometry and survival across those Skiba thresholds, while serving as a bridge to two-dimensional open-economy (`aegisecon-paper3-open2d`) and sovereign-debt (`aegisecon-paper4-sovereign`) extensions.

== Barro Productive Spending, Bureaucracy, and Firm Fragmentation ($N_f$)

Modeling productive public expenditure financed by distortionary taxes originates with Barro (1990), whose inverted-U curve on growth rates was extended to the composition between productive and unproductive spending by Futagami, Morita, and Shibata (1993), Glomm and Ravikumar (1994), and Devarajan, Swaroop, and Zou (1996). Our first contribution to this literature is to translate Barro's dilemma from linearly growing ($"AK"$) economies without traps into a CES environment with increasing returns and a Skiba threshold: in our model, fiscal error not only lowers long-run growth, but dramatically raises the critical threshold $S(tau_p, tau_u)$ in a U-shape until triggering saddle-node bifurcations where every prosperous steady state vanishes.

In parallel, the misallocation literature has empirically documented how size-dependent firm regulations constrain the growth of efficient plants and fragment the productive fabric (Restuccia & Rogerson, 2008; Guner, Ventura, & Xu, 2008; Hsieh & Klenow, 2009; Garicano, Lelarge, & Van Reenen, 2016). Under aggregate increasing returns ($theta = 3\/2$), we show that splitting aggregate capital and labor across $N_f$ suboptimal fragments contracts effective productivity by $N_f^(-(theta - 1))$ and establishes an exact isomorphism with bureaucratic fiscal waste $tau_u^"eq"$.

== Political Volatility, "Red Queen" Dynamics, and CEGIS-LP Certification

The impact of political instability and reform reversal probability on private investment was highlighted by Alesina and Tabellini (1991), Rodrik (1991), and Acemoglu (2005). In discrete dynamic programming, these discrete shocks correspond to Markov control processes with regime switching (Kushner, 1967; Hernández-Lerma & Lasserre, 1996; Meyn & Tweedie, 2009). Through continuous stochastic VFI we identify that the presence of a *recoverable* bad regime induces a *precautionary flight to safety*, a phenomenon that coexists with constructive uniform bounds obtained via Doob's optional stopping theorem (Doob, 1953) and stochastic barrier certificates (Prajna, Jadbabaie, & Pappas, 2007).

Finally, the evolutionary *Red Queen* principle (Van Valen, 1973), formalized in multi-country growth and technology transfer theory by Howitt (2000) and Acemoglu (2009), holds that a lagging economy must accumulate at least as fast as the world technological frontier to avoid relative divergence. We prove that, under logarithmic preferences and CES homogeneity, stochastic frontier growth collapses exactly into the reduced equation in efficiency units, enabling relative escape certification via *CEGIS-LP* (Solar-Lezama, 2008; Ravanbakhsh & Sankaranarayanan, 2019; Abate et al., 2021) implemented with sparse HiGHS linear programming (Huangfu & Hall, 2018) and `libm`-free interval verification (Moore, Kearfott, & Cloud, 2009; Tucker, 2011).

// ============================================================================
// SECTION 3: THE UNIFIED MODEL
// ============================================================================
= The Unified Model: Institutional Triad and Technological Frontier

This section derives the master equation integrating infrastructure, bureaucracy, and industrial fragmentation into a single institutional scalar $A_e$, and proves the exact collapse of dynamics with global technological waves into a one-dimensional Markov decision process.

== Institutional Master Equation: Barro--CES with $N_f$

Consider a discrete-time economy $t in {0, 1, 2, dots}$ inhabited by a unit continuum of infinite-horizon agents with separable preferences over consumption $c_t > 0$ and labor share $L_t in [0, 1)$:
$ U = E_0 sum_(t=0)^oo beta^t thin u(c_t, L_t), #h(16pt) u(c, L) = eta log c + (1 - eta) log(1 - L), $ <eq:prefs>
with discount factor $beta in (0, 1)$ and consumption weight $eta in (0, 1)$. The baseline aggregate technology takes the symmetric harmonic CES form with increasing returns to scale of degree $theta = 3\/2$ and gross complementarity $rho = -1$ (elasticity of substitution $sigma = 1\/(1 - rho) = 1\/2$):
$ F_A (K, L) = A [ 1 / 2 K^(-1) + 1 / 2 L^(-1) ]^(-3\/2) = A ( (2 K L) / (K + L) )^(3\/2). $ <eq:ces_prod>

In each period $t$, given a prevailing regime $omega_t in Omega$, domestic institutions operate through three simultaneous channels:

1. *Productive public spending ($tau_p$) and unproductive bureaucracy ($tau_u$):* The State levies an aggregate tax rate $tau = tau_p + tau_u in (0, 1)$ on gross output $Y_"gross"$. A fraction $tau_p > 0$ is devoted entirely to the flow of productive public goods and infrastructure $G_t = tau_p Y_"gross"$, while the remainder $tau_u >= 0$ represents unproductive bureaucratic spending or rent capture that neither raises productivity nor generates consumer utility. Adopting Barro's (1990) classical formulation combined with the CES technology $F_1$:
   $ Y_"gross" = tilde(A)_0 thin G_t^gamma thin [ F_1 (K_t, L_t) ]^(1 - gamma), #h(16pt) gamma in (0, 1). $
   Substituting $G_t = tau_p Y_"gross"$ and solving explicitly for $Y_"gross"$ yields:
   $ Y_"gross"^(1 - gamma) = tilde(A)_0 thin tau_p^gamma thin [ F_1 (K_t, L_t) ]^(1 - gamma) #h(8pt) ==> #h(8pt) Y_"gross" = A_0 thin tau_p^alpha thin F_1 (K_t, L_t), $
   where we define the reduced elasticity of productive spending $alpha := gamma \/ (1 - gamma) > 0$ and baseline productivity $A_0 := tilde(A)_0^(1\/(1 - gamma))$. Note that the private factor $[F_1 (K_t, L_t)]^(1 - gamma)$ retains homogeneity of degree $theta_0 = (1 - gamma) theta = 0.80 times 1.50 = 1.20 > 1$ before incorporating the scaling of public infrastructure $G_t = tau_p Y_"gross"$. Deducting the total tax burden $(tau_p + tau_u)$, net disposable private income equals:
   $ Y_"disp" = (1 - tau_p - tau_u) Y_"gross" = A_0 thin tau_p^alpha (1 - tau_p - tau_u) thin F_1 (K_t, L_t). $

2. *Regulatory fragmentation of firm size ($N_f >= 1$):* Suppose legal restrictions, labor thresholds, or credit segmentation force aggregate capital and labor $(K_t, L_t)$ to be split symmetrically across $N_f >= 1$ fragmented establishments or firms of scale $(K_t \/ N_f, L_t \/ N_f)$, preventing the capture of higher-level scale economies. We explicitly assume proportional per-establishment congestion in public infrastructure ($g_(i,t) = G_t \/ N_f = tau_p y_(i,t)$). Since $F_1$ is homogeneous of degree $theta = 3\/2$, each unit generates $F_1 (K_t \/ N_f, L_t \/ N_f) = N_f^(-theta) F_1 (K_t, L_t)$, so net aggregate output summed across the $N_f$ units equals:
   $ sum_(i=1)^(N_f) (1 - tau_p - tau_u) A_0 thin tau_p^alpha thin F_1 (K_t / N_f, L_t / N_f) = A_0 thin tau_p^alpha (1 - tau_p - tau_u) thin N_f^(-(theta - 1)) thin F_1 (K_t, L_t). $
   More generally, under heterogeneous establishments with shares $\{s_i\}_(i=1)^M$ ($sum s_i = 1$), the exact scale-loss factor equals $sum_(i=1)^M s_i^theta equiv N_f^(-(theta - 1))$, an effective Herfindahl--Rényi fragmentation index of order $theta$ that naturally justifies continuous values $N_f in R_(>= 1)$.

Consequently, the physical resource constraint in the absence of frontier change ($c_t + K_(t+1) = q K_t + Y_"disp"$, where $q = 1 - delta$ is the undepreciated capital fraction) collapses algebraically identically to $c_t + K_(t+1) = q K_t + F_(A_e) (K_t, L_t)$, with the single effective productivity scalar defined in @eq:master_Ae:
$ A_e (tau_p, tau_u, N_f) = A_0 thin tau_p^alpha (1 - tau_p - tau_u) thin N_f^(-(theta - 1)). $

In our central parameterization we fix MR's canonical values ($q = 0.92$, $beta = 0.97$, $eta = 0.70$, $theta = 3\/2$, $rho = -1$), together with the standard public-finance infrastructure elasticity $gamma = 0.20$ ($alpha = 1\/4$) and baseline scale $A_0 = 1.45$. This calibration ensures that at the fiscal optimum free of bureaucracy and fragmentation ($tau_p = 0.20, tau_u = 0, N_f = 1$) effective productivity reaches $A_e^"peak" = 0.775739$, comfortably enveloping MR's reference value $A_"MVS" = 0.75$.

#obs_box([Observation 1 (Fiscal Planner Scope and Multidimensional Frontier $d >= 2$)])[
  In @eq:master_Ae, fiscal policy $(tau_p, tau_u)$ and regulatory fragmentation $N_f$ operate as regime parameters taken as given in a **fiscal planner** problem that fully internalizes the period-by-period balanced budget rule $G_t = tau_p Y_"gross" (K_t, L_t)$. Two dynamic extensions lie outside the one-dimensional ($d = 1$) scope: (i) accumulating an *independent public infrastructure stock* $K_(g,t+1) = (1 - delta_g) K_(g,t) + tau_p Y_"gross"$; and (ii) incorporating sovereign debt or multiple assets $(K_t, B_t)$, which are developed in Papers 3 and 4 of this series (`aegisecon-paper3-open2d`, `aegisecon-paper4-sovereign`).
]

== Exact Reduction in Efficiency Units and Unified Bellman Equation

We now incorporate both political-institutional uncertainty and stochastic global technological progress. Let $omega_t in Omega$ be a finite irreducible Markov chain with transition matrix $P = [p_(omega omega')]_(omega, omega' in Omega)$. Each state $omega$ simultaneously determines the institutional block $(tau_(p,omega), tau_(u,omega), N_(f,omega))$ —and hence $A_(e,omega) = A_e (tau_(p,omega), tau_(u,omega), N_(f,omega))$— and the expansion rate of the exogenous technological frontier $E_t$:
$ E_(t+1) = (1 + g_(omega_t)) E_t, #h(16pt) E_0 > 0, #h(12pt) g_omega >= 0. $ <eq:frontier_law>

Defining the normalized variables $hat(K)_t := K_t \/ E_t$ and $hat(c)_t := c_t \/ E_t$, the scale-homogeneous technology $E_t dot F_(A_(e,omega)) (K_t \/ E_t, L_t)$ transforms the aggregate budget constraint $c_t + K_(t+1) = q K_t + E_t F_(A_(e,omega)) (K_t \/ E_t, L_t)$ into:
$ E_t hat(c)_t + (1 + g_omega) E_t hat(K)_(t+1) = q E_t hat(K)_t + E_t F_(A_(e,omega)) (hat(K)_t, L_t). $
Dividing both sides by $(1 + g_omega) E_t$ and defining growth-adjusted consumption $tilde(c)_t := hat(c)_t \/ (1 + g_omega) = c_t \/ E_(t+1)$, we obtain the reduced law of motion in the one-dimensional efficiency space $hat(K)_t$:
$ tilde(c)_t + hat(K)_(t+1) = tilde(q)_omega hat(K)_t + tilde(A)_omega F_1 (hat(K)_t, L_t), $ <eq:eff_budget>
where $tilde(A)_omega = A_(e,omega) \/ (1 + g_omega)$ and $tilde(q)_omega = q \/ (1 + g_omega)$ coincide exactly with master equation @eq:master_markov. In absolute levels, the homogeneous technology $Y_t = E_t F_(A_(e,omega)) (K_t \/ E_t, L_t)$ exhibits partial derivative $partial Y_t \/ partial E_t prop (K_t - (1\/2) E_t L_t)\/(K_t + E_t L_t)^(5\/2)$, negative at low scale ($hat(K)_t < L_t \/ 2$, including corridor $M_"pol"$) and positive above scale ($hat(K)_t > L_t \/ 2$): economically, this formalizes a Schumpeterian *technological obsolescence* (*vintage effect*) in which frontier growth $E_t$ proportionally raises the minimum viable scale, penalizing lagging capital. Substituting $c_t = (1 + g_omega) E_t tilde(c)_t$ into logarithmic utility @eq:prefs yields $u(c_t, L_t) = u(tilde(c)_t, L_t) + eta log(1 + g_omega) + eta log E_t$. As proved in Theorem 2 (Section 7), both the additive term $eta log E_t$ and the constant flow $eta log(1 + g_omega)$ are absorbed by the separable shift $phi_omega + (eta\/(1 - beta)) log E$, so the normalized-capital-dependent component $hat(V)(hat(K), omega)$ solves the reduced Markovian Bellman equation:
$ hat(V)(hat(K), omega) = max_((hat(K)' > 0, L in [0, 1) \ tilde(c) = tilde(q)_omega hat(K) + tilde(A)_omega F_1 (hat(K), L) - hat(K)' > 0)) { u(tilde(c), L) + beta sum_(omega' in Omega) p_(omega omega') hat(V)(hat(K)', omega') }. $ <eq:master_bellman>

This unified representation encompasses as special cases all three environments studied in Sections 4--7:
- *Static institutional regime (Sections 4 and 5):* $|Omega| = 1$, $g = 0$, $tilde(A) = A_e (tau_p, tau_u, N_f)$, $tilde(q) = q$.
- *Markovian political-fiscal alternation (Section 6):* $Omega = {G, B}$, $g_G = g_B = 0$, $p_(G B) = p_"rev"$, $p_(B G) = p_"ref"$, with institutional deterioration $A_(e,G) -> A_(e,B)$.
- *Stochastic "Red Queen" dynamics (Section 7):* $Omega = {L, H}$, fixed domestic institutions $(tau_p, tau_u, N_f)$ but world frontier alternating between slow expansion $g_L = 2%$ and technological wave $g_H in {3%, 5%, 7%}$, with transition rates $p_(L H) = p_"wave"$ and $p_(H L) = p_"end"$.

// ============================================================================
// SECTION 4: ANALYTICAL THEORY — U-CURVE AND EQUIVALENCE
// ============================================================================
= Analytical Theory: The Institutional U-Curve and Bureaucracy--Fragmentation Isomorphism

This section extracts the exact analytical properties of the deterministic institutional block (fixed $omega$, $g = 0$), characterizing the Skiba threshold U-curve, saddle-node bifurcations, and the exact isomorphism between firm fragmentation and unproductive bureaucratic spending.

== The Institutional U-Curve and Four Critical Boundaries

When an economy fixes bureaucracy $tau_u in [0, 1)$ and fragmentation $N_f >= 1$, varying productive infrastructure investment $tau_p in (0, 1 - tau_u)$ induces two opposing forces on private surplus: it initially enhances the physical efficiency of capital and labor via $tau_p^alpha$, but beyond a critical point tax confiscation $(1 - tau_p - tau_u)$ dominates and depresses private returns.

#thm_box("Theorem 1 (Institutional U-Curve and Critical Bifurcations)")[
  For any feasible bureaucracy $tau_u in [0, 1)$ and fragmentation $N_f >= 1$, effective productivity $A_e (tau_p, tau_u, N_f)$ in @eq:master_Ae is strictly log-concave in $tau_p in (0, 1 - tau_u)$ and attains its unique global maximum at:
  $ tau_p^* (tau_u) = gamma (1 - tau_u), #h(16pt) A_e^"max" (tau_u, N_f) = A_0 thin gamma^alpha (1 - gamma) (1 - tau_u)^(1 + alpha) N_f^(-(theta - 1)). $ <eq:barro_opt>
  Under the baseline calibration ($A_0 = 1.45, gamma = 0.20, alpha = 0.25, q = 0.92, beta = 0.97, eta = 0.70$):
  1. With zero bureaucracy and unified scale ($tau_u = 0, N_f = 1$), the productive peak occurs at $tau_p^* = 0.20$ with $A_e^"peak" = 1.45 times 0.20^(0.25) times 0.80 = 0.775739$, exceeding the lower bound $A_"MVS"^- = 0.749$ of the canonical MVS box over the narrow fiscal island $tau_p in [0.117245, 0.304799]$.
  2. Basic physical viability —existence of some capital $K > 0$ where gross output at full labor ($L = 1$) at least offsets depreciation, $F_(A_e)(K, 1) >= (1 - q) K$— requires exceeding the algebraic repulsor floor $A_e > A_"rep" = (3 sqrt(6) \/ 8)(1 - q) = 0.073485$ (corresponding to $tau_p in [6.597 times 10^(-6), 0.94865]$ when $tau_u = 0, N_f = 1$).
  3. With endogenous labor supply $L^*$, the first interior steady state compatible with the planner's Euler equation appears at the local saddle-node bifurcation $A_"SN" = 0.099524$; slightly above, at the global Skiba/Maxwell threshold $A_* = 0.099611$, the high steady-state value $V_H^*(A)$ overtakes the strictly contracting branch $V_"contract" (K_H^*; A)$.
  4. Across the entire feasible interval $tau_p in (0, 1 - tau_u)$, the analytical asymptotic Skiba envelope takes a strict *U*-shape: it descends to its global minimum at $tau_p^* (tau_u)$ and diverges toward both endpoints, given by:
     $ S_"env" (tau_p, tau_u, N_f) = s_oo^* [ A_e (tau_p, tau_u, N_f) ]^(-1\/r), #h(14pt) s_oo^* = 0.000800, #h(10pt) r = theta - 1 = 0.50, $ <eq:s_env_law>
     a bound confirmed by VFI numerical verification in Table 2 over $tau_p in [0.005, 0.880]$ ($tau_u = 0$), with minimum at $tau_p^* = 0.20$ ($S_"VFI" (0.20; 0) = 0.001498$).
]

#proof_box_en[
  Taking logarithms in @eq:master_Ae and differentiating with respect to $tau_p$ holding $(tau_u, N_f)$ constant yields $(partial log A_e) \/ (partial tau_p) = alpha \/ tau_p - 1 \/ (1 - tau_p - tau_u) = 0 <==> tau_p = tau_p^*(tau_u) = gamma (1 - tau_u)$, while concavity of $log$ guarantees the unique global maximum (mechanized in Lean 4: `effectiveA_le_max`, `effectiveA_lt_max_of_ne`). For the physical repulsor at full labor $L = 1$, the condition $A_e (2 K \/ (K + 1))^(3\/2) >= (1 - q) K$ is equivalent via $4(K+1)^3 - 27 K = (2K - 1)^2 (K + 4) >= 0$ to $A_e >= (3 sqrt(6) \/ 8)(1 - q) = 0.07348469$ (mechanized in `physical_repulsor_floor`). The local saddle-node bifurcation $A_"SN" = 0.0995245$ is characterized by simultaneous tangency of the Euler and intratemporal labor conditions, whereas at $A_* = 0.0996111$ the global Maxwell values equalize $V_H^*(A_*) = V_"contract" (K_H^*; A_*)$. Finally, @eq:s_env_law follows from the asymptotic scaling $A_e^(1\/r) S_(A_e) -> s_oo^* = 0.000800$ (mechanized in `skiba_envelope_u_curve`).
]

Table 2 presents fifteen representative points along the U-Curve for $tau_u = 0, N_f = 1$.

#include "tables/en/table2_u_curve_thresholds.typ"

Three quantitative features emerge from Table 2. First, while the Skiba threshold reaches its strict minimum at $tau_p^* = 0.20$ with $S_"VFI" = 0.001498$, neglecting public infrastructure down to $tau_p = 0.005$ more than quadruples the takeoff barrier ($S_"VFI" = 0.006381$), and over-taxing up to $tau_p = 0.80$ multiplies the minimum threshold by roughly $8.6 times$ ($S_"VFI" = 0.012816$, rising to $0.040066$ at $tau_p = 0.88$). Second, the ratio $S_"VFI" \/ S_"env"$ stays between $1.12$ and $1.21$ throughout the central corridor. Third, introducing unproductive bureaucracy ($tau_u > 0$) narrows the fiscal ceiling to $tau_p^* (tau_u) = 0.20(1 - tau_u)$ while shifting the entire U-Curve vertically upward, as shown in Figure 1, Panel A.

== Exact Bureaucracy--Fragmentation Isomorphism

We now prove that regulatory fragmentation of firm size acts mathematically as a disguised unproductive bureaucratic tax.

#thm_box("Proposition 1 (Exact Isomorphism Between Fragmentation and Unproductive Bureaucracy)")[
  For any fixed productive spending $tau_p in (0, 1)$, the economy with firm scale fragmented into $N_f >= 1$ establishments and zero bureaucracy ($tau_u = 0$) has the exact same effective productivity, identical value function $V(K)$, identical optimal policy rules $(K'(K), L(K))$, and exact same Skiba point $S$ as a unified-scale economy ($N_f = 1$) burdened with an equivalent unproductive bureaucracy equal to:
  $ tau_u^"eq" (N_f; tau_p) = (1 - tau_p) [ 1 - N_f^(-(theta - 1)) ]. $ <eq:nf_equiv>
  Under the harmonic technology ($theta = 3\/2$) and $tau_p = 0.20$:
  1. Operating with $N_f = 4$ industrial fragments is exactly equivalent to sustaining an unproductive bureaucracy of $tau_u^"eq" = 0.80 (1 - 4^(-0.5)) = 0.40$ ($40%$ of gross output).
  2. Under the canonical reference scale $A_0^"MVS" = 0.75$ ($N_f = 1$), dynamic economic viability collapses at the global Maxwell threshold $N_(f,*) = 56.69$ fragments ($A_e = A_* = 0.099611$), just prior to local saddle-node extinction $N_(f,"SN") = 56.79$ ($A_e = A_"SN" = 0.099524$). Under Barro's optimal peak ($A_e^"peak" = 0.775739$), those extinction thresholds lie at $N_(f,*)^"peak" = 60.65$ and $N_(f,"SN")^"peak" = 60.75$.
]

#proof_box_en[
  Equating $A_e (tau_p, 0, N_f) = A_e (tau_p, tau_u^"eq", 1)$ in @eq:master_Ae and canceling $A_0 tau_p^alpha > 0$ yields $(1 - tau_p) N_f^(-(theta - 1)) = 1 - tau_p - tau_u^"eq"$, from which @eq:nf_equiv follows (mechanized in Lean 4: `fragmentation_bureaucracy_isomorphism`, `tauUEquiv_mem_Ico`, and `tauUEquiv_four_harmonic`). With $tau_p = 0.20$ and $theta = 3\/2$, evaluating at $N_f = 4$ gives $0.40$. Solving $0.75 thin N_f^(-1\/2) = A_*$ yields $N_(f,*) = 56.6901$, and for $A_"SN" = 0.0995245$ gives $N_(f,"SN") = 56.7888$.
]

Table 3 displays the full spectrum of this equivalence from $N_f = 1$ to $N_f = 57$.

#include "tables/en/table3_fragmentation_equivalence.typ"

// ============================================================================
// SECTION 5: CONTINUOUS CEGIS-LP CERTIFICATION
// ============================================================================
= Continuous Certification over Institutional Regions and Firm Scale

While pointwise VFI illuminates the curvature of the Skiba threshold, it neither formally proves what holds across the continuum of parameters nor certifies a finite maximum escape horizon guaranteed for every optimal policy. This section deploys the certified *CEGIS-LP* (`log-PWL`) atlas verified in `libm`-free interval arithmetic, expanding the certified institutional policy domain by more than fifty-fold and transferring it identically to firm scale.

== `log-PWL` Barriers, Choice of $M_"pol"$, and Parametric Transparency

Given a fixed reduced parameter tuple $(A_e, q, beta, eta)$ in the deterministic case ($g = 0$), the certificate stores over the transit corridor $M = [b_m, h_m)$ and intermediate corridor $H_1 = [h_m, 0.80]$ three continuous piecewise-linear splines in $log K$ —a first-passage Bellman barrier $B(K)$, an upper Bellman ceiling $Psi(K)$, and a lower feasible witness $W(K)$, extending $B(K') := B(h_m)$ constantly for all $K' >= h_m$— satisfying:
1. $W(K) <= V(K) <= Psi(K)$ for all $K in M union H_1$.
2. On $M$, every admissible tuple $(K, K', L) in M times [b_m, Y_"max"] times [0, 1)$ with positive consumption $c = q K + F_(A_e)(K, L) - K' > 0$ that cannot be pruned by suboptimality against the witness ($u(c, L) + beta Psi(K') >= W(K)$) satisfies the staying-barrier inequality:
   $ u(q K + F_(A_e)(K, L) - K', L) + beta B(K') <= B(K), #h(14pt) (K' >= h_m ==> B(K') := B(h_m)), $ <eq:cegis_det_stay>
   together with analytical exit bounds into $H_2 = (0.80, oo)$ verified in `libm`-free IEEE-754 interval arithmetic.

Iterating @eq:cegis_det_stay along any optimal trajectory remaining in $M$ for $T$ consecutive periods and bounding $m_"inf" := inf_(K in M) (W(K) - B(K)) > 0$ together with $d_"stay" := sup_(K in M) (Psi(K) - B(K))$ constructively certifies the exact finite horizon $T_"cert" = min { T >= 1 : beta_+^T d_"stay" < m_"inf" }$.

#obs_box([Observation 2 (Formal Transparency on $M_"pol"$ and Fixed Atlas Parameterization)])[
  1. *Economic justification of $M_"pol" = [0.10, 0.18)$ vs. $M = [0.10, 0.28)$:* In the institutional extension (`barro_Ae_atlas`), political volatility (`political_markov`), and technological frontier (`red_queen_markov`) modules, we evaluate finite-time escape over $M_"pol" = [0.10, 0.18)$. When distortions reduce $A_e$ toward $0.385$, the upper attractor $K^*$ drops significantly and $h_m = 0.28$ lies too close to the deceleration zone; $h_"pol" = 0.18$ captures the *post-Skiba exit gate* (more than ten times above $S <= 0.014$). The `mvs_canonical` module preserves the original box $M = [0.10, 0.28)$ intact ($T_"cert" = 5$).
  2. *Fixed dimensions in the $63$-band Atlas vs. full 4D box:* While `mvs_canonical` simultaneously audits $(A, q, beta, eta) in [0.749, 0.751] times [0.9199, 0.9201] times [0.9699, 0.9701] times [0.6999, 0.7001]$, the continuous atlas `barro_Ae_atlas` certifies over $[0.385, 0.780]$ with $(q, beta, eta) = (0.92, 0.97, 0.70)$ fixed (exact degenerate intervals in the auditor).
]

== $53.9 times$ Expansion in the Institutional Policy Plane $(tau_p, tau_u)$

#cert_box("Proposition 2 (Continuous Policy-Plane Atlas and 53.9x Expansion)")[
  Fixing $(q, beta, eta) = (0.92, 0.97, 0.70)$ on the transit corridor $M_"pol" = [0.10, 0.18)$:
  1. All $63$ contiguous bands pass $100%$ continuous `libm`-free IEEE-754 interval verification ($union.big_(i=1)^(63) [A_(e,i)^-, A_(e,i)^+] = [0.385, 0.780]$, zero gaps), bounding the deterministic escape horizon within $T_"cert" in {4, 5, 6, 7}$ periods ($24$ bands at $T_"cert" = 4$, $21$ at $5$, $15$ at $6$, and $3$ at $7$).
  2. Projecting $A_e (tau_p, tau_u, 1) in [0.385, 0.780]$ onto the fiscal simplex $tau_p > 0, tau_u >= 0, tau_p + tau_u < 1$, the certified institutional area reaches $"Area"_"CEGIS" = 0.185793$, versus $"Area"_"MVS" = 0.003445$ for $A_e >= 0.749$ —a **$53.93 times$ expansion**.
  3. At zero bureaucracy ($tau_u = 0$), the certified fiscal range spans from $tau_p = 0.005072$ to $tau_p = 0.710831$. At $tau_p = 0.20$, the economy tolerates certified unproductive bureaucracy up to $tau_u^"max" = 0.402959$ (over $14.6 times$ the baseline maximum $tau_u^"MVS" = 0.02758$).
]

#figure(
  image("figures/en/fig1_u_curve_and_policy_plane.svg", width: 100%),
  caption: [Institutional U-curve and certified policy plane. *Panel A:* VFI Skiba threshold $S_"VFI" (tau_p; tau_u)$ for $tau_u in {0, 0.15, 0.30}$ alongside envelope $S_"env"$ ($tau_u = 0$). *Panel B:* effective productivity level sets $A_e (tau_p, tau_u)$ showing the $53.9 times$ expansion down to $A_e = 0.385$ ($tau_u^"max" = 0.403$).],
) <fig:u_curve_plane>

== Transfer to the Firm-Fragmentation Atlas ($N_f$)

By the exact isomorphism of Proposition 1, the very same $63$-band certified archive immediately delivers a continuous guarantee over firm fragmentation at $tau_p = 0.20, tau_u = 0$ via $N_f (A_e) = (A_e^"peak" \/ A_e)^2$:

#cert_box([Proposition 3 (Continuous Atlas in Firm Fragmentation $N_f$)])[
  At $(tau_p, tau_u) = (0.20, 0)$ ($A_e^"peak" = 0.775739$), the $63$ certified bands continuously cover every industrial structure from the integrated firm ($N_f = 1.00$) up to the certified critical fragmentation:
  $ N_f^("max,cert") = ( 0.775739 / 0.385 )^2 = 4.059846, $
  guaranteeing escape from $M_"pol" = [0.10, 0.18)$ within deterministic horizon $T_"cert" in {4, 5, 6, 7}$ periods (or $N_f^"max" (0.75) = 3.794906$ under $A_0^"MVS" = 0.75$).
]

#figure(
  image("figures/en/fig2_fragmentation_equivalence.svg", width: 100%),
  caption: [Firm-size distortion and continuous certification. *Panel A:* hyperbolic drop of $A_e (N_f)$ and exact correspondence with $tau_u^"eq" (N_f)$ at $tau_p = 0.20$ ($N_f = 4 <==> tau_u^"eq" = 0.40$, collapse $N_(f,*) = 56.69$). *Panel B:* certified horizon $T_"cert" in {4, 5, 6, 7}$ and minimum interval exit margin on $M_"pol"$ across all $63$ contiguous bands.],
) <fig:frag_equiv>

// ============================================================================
// SECTION 6: POLITICAL-FISCAL VOLATILITY
// ============================================================================
= Political-Fiscal Volatility: Reform Reversal and Stochastic Traps

We model political-fiscal alternation via a two-state Markov chain $Omega = {G, B}$ ($A_G = 0.775739$, $A_B = 0.45$, $g_G = g_B = 0$) with transition matrix $P = mat(1 - p_"rev", p_"rev"; p_"ref", 1 - p_"ref")$, where $p_"rev" in [0.02, 0.18]$ and $p_"ref" in {0.25, 1\/3, 0.50}$.

== Bilateral Markovian Formulation $(G, B)$ and Doob Staying Barriers

Applying the stochastic Doob converse theorem coupled to optimal selection (Segura, 2026a), coupled staying barriers $(B_G, B_B)$, ceilings $(Psi_G, Psi_B)$, and witnesses $(W_G, W_B)$ satisfy on $M_"pol" = [0.10, 0.18)$:
$ u(q K + F_(A_omega)(K, L) - K', L) + beta sum_(omega' in {G, B}) p_(omega omega') B_(omega') (K') <= B_omega (K), $ <eq:doob_markov>
with constant upper-boundary extension $B_(omega')(K') := B_(omega')(h_"pol")$ for $K' >= h_"pol"$. Defining $m_"inf" := min_omega inf_(M_"pol") (W_omega - B_omega) > 0$, $d_"stay" := max_omega sup_(M_"pol") (Psi_omega - B_omega)$, and $d_"exit" := max_omega (Psi_omega (Y_"max") - B_omega (h_"pol")) > 0$, Doob's Optional Stopping Theorem (Appendix A.3) yields:
$ epsilon.alt_0 (T_0) = (m_"inf" - beta_+^(T_0) d_"stay") / (beta_+ d_"exit" - beta_+^(T_0) d_"stay") > 0, #h(14pt) sup_((K_0, omega_0) in M_"pol" times {G, B}) E_(K_0, omega_0) [ tau_"exit" ] <= (T_0^"opt") / (epsilon.alt_0^"opt") =: E_tau^"opt". $ <eq:doob_bound>

== Iso-Skiba Curves and Precautionary Flight to Safety

Figure 3A plots the *iso-Skiba curves* $S_G (p_"rev", tau_(u,G))$: political uncertainty raises the minimum takeoff threshold in the good regime. Likewise, we evaluate two extreme adverse regimes ($A_B = 0.35$ and $A_B = 0.095 < A_"SN"$, Table A.2). Comparing the certified Doob bound against the exact VFI expected time (Table 4 and Figure 3B) reveals a striking bifurcation: while $sup E[tau]_"CEGIS"$ rises from `22.94` ($p_"rev" = 2%$) to `24.05` ($p_"rev" = 18%$), the VFI expected maximum $max_(M_"pol" times Omega) E_"VFI" [tau_H]$ **falls from `3.483` to `3.444` periods**. This *precautionary flight to safety* occurs because rapidly crossing $h_"pol" = 0.18$ in regime $G$ acts as real insurance against future reversals.

#cert_box("Proposition 4 (Doob Stochastic Certification under Political Alternation)")[
  For the Markovian system $(A_G = 0.775739, A_B = 0.45)$ on $M_"pol" = [0.10, 0.18)$ with $(q, beta, eta) = (0.92, 0.97, 0.70)$:
  1. All 7/7 evaluated configurations —$p_"rev" in {0.02, 0.05, 0.08, 0.12, 0.18}$ with $p_"ref" = 1\/3$, plus $p_"rev" = 0.08$ with $p_"ref" in {0.25, 0.50}$— admit coupled certified pairs $(B_G, B_B)$ audited in `libm`-free IEEE-754 intervals, with $epsilon.alt_0^"opt" in [0.4159, 0.4361]$ and $sup E[tau] in [20.82, 25.52]$ periods ($T_0^"opt" in {9, 10, 11}$).
  2. Reducing $p_"ref"$ from $0.50$ to $0.25$ at $p_"rev" = 8%$ raises the certified bound from $20.82$ to $25.52$ periods.
]

#include "tables/en/table4_political_markov.typ"

#figure(
  image("figures/en/fig3_political_volatility.svg", width: 100%),
  caption: [Political-fiscal volatility and precautionary flight. *Panel A:* iso-Skiba curves $S_G^"VFI" (p_"rev", tau_(u,G))$. *Panel B:* opposite evolution of the certified Doob bound ($sup E[tau]$ from `22.94` to `24.05`) versus the VFI expected maximum ($max E_"VFI" [tau_H]$ falling from `3.483` to `3.444`).],
) <fig:political_markov>

// ============================================================================
// SECTION 7: STOCHASTIC RED QUEEN DYNAMICS
// ============================================================================
= Stochastic "Red Queen" Dynamics: Technological Waves and Institutional Divergence

In a world where the technological frontier advances irregularly through innovation waves $E_(t+1) = (1 + g_(omega_t)) E_t$, we prove that bureaucratic institutions tolerable under slow growth can trigger irreversible collapse in efficiency units as soon as an accelerated wave strikes.

== Homothetic Invariance Theorem in Efficiency Units

#thm_box("Theorem 2 (Exact Homothetic Reduction in Red Queen Dynamics)")[
  Consider an economy with logarithmic preferences @eq:prefs, exogenous Markovian technological frontier $E_(t+1) = (1 + g_(omega_t)) E_t$, and aggregate technology $Y_t = E_t F_(A_(e,omega)) (K_t \/ E_t, L_t)$:
  1. For all $(K, E, omega) in (0, oo)^2 times Omega$, the two-dimensional optimal value function $V(K, E, omega)$ admits the exact additive decomposition:
     $ V(K, E, omega) = hat(V)(K / E, omega) + phi_omega + (eta / (1 - beta)) log E, $ <eq:rq_decomp>
     where $hat(V)(hat(K), omega)$ solves the reduced Bellman equation @eq:master_bellman with $(tilde(A)_omega, tilde(q)_omega) = (A_(e,omega)\/(1 + g_omega), q\/(1 + g_omega))$, and $phi = (phi_omega)_(omega in Omega)$ is the unique solution of the contractive linear system $(I - beta P) phi = (eta / (1 - beta)) log(1 + g)$.
  2. The optimal policy satisfies $K'(K, E, omega) = (1 + g_omega) E thin hat(K)'(K \/ E, omega)$ and $L(K, E, omega) = hat(L)(K \/ E, omega)$.
  3. In the baseline parameterization ($g_L = 0.02, g_H = 0.05, p_"wave" = 0.10, p_"end" = 0.25, tau_u = 0$), the shift equals $phi = [21.3207, 23.1512]$ and the Bellman operator residual reaches $5.684 times 10^(-14)$.
]

#proof_box_en[
  Substituting @eq:rq_decomp into the two-dimensional Bellman operator, applying the exact change of variables $hat(K) = K \/ E$, $hat(K)' = K' \/ [(1 + g_omega) E]$, and $tilde(c) = c \/ [(1 + g_omega) E]$, and factoring $eta log c = eta log tilde(c) + eta log(1 + g_omega) + eta log E$, all terms proportional to $log E$ and $log(1 + g_omega)$ cancel identically via $(I - beta P) phi = (eta\/(1 - beta)) log(1 + g)$, whose uniqueness follows from the contraction $beta < 1$ in the supremum norm (fully mechanized in Lean 4: `red_queen_budget_rescaling`, `red_queen_bellman_identity`, and `red_queen_shift_unique`).
]

== The Pure "Red Queen" Paradox and 9/9 Certified Surface

Fixing $(tau_p = 0.20, N_f = 1)$ and starting at $hat(K)_0 = 0.03400$:
- A bureaucratic country ($tau_u = 0.55$, $A_e = 0.24242$) has $hat(S)_L = 0.02731 < hat(K)_0 < hat(K)_H^* = 0.04987$: it survives without a wave ($hat(K)_(45) = 0.1231$), but upon receiving a wave $g_H = 5%$ over $t in [1, 16)$ it slides below $hat(S)_L$ and collapses to $hat(K)_(45) = 0.01099$.
- The reformed country ($tau_u = 0$) takes off in a "hockey stick" up to $hat(K)_(45) = 2.4507$ (Figure 4A).

#figure(
  image("figures/en/fig4_red_queen_dynamics.svg", width: 100%),
  caption: [Stochastic "Red Queen" dynamics. *Panel A:* simulated trajectories ($T=45$) from $hat(K)_0 = 0.03400$ under wave $t in [1, 16)$. *Panel B:* certified Doob surface $sup E[tau]$ over $(g_H, tau_u)$, verified `9/9` up to $tau_u^"max" = 0.30$ with boundary at $tau_u = 0.40$.],
) <fig:red_queen>

#cert_box("Proposition 5 (Certified Red Queen 9/9 Surface and Bureaucracy Ceiling)")[
  In @eq:master_bellman with $tau_p = 0.20, N_f = 1$:
  1. All 9/9 configurations $(g_H, tau_u) in {3%, 5%, 7%} times {0.00, 0.15, 0.30}$ are certified and audited in `libm`-free interval arithmetic, with $sup E[tau] in [15.26, 31.84]$ periods ($T_0^"opt" in [6, 13]$).
  2. At $tau_u = 0.40$ ($A_e = 0.3879$), the combined deflation $(tilde(A)_H, tilde(q)_H)$ during the wave pushes $tilde(A)_H < 0.377$, fixing the certifiable surface ceiling at $tau_u^"max" = 0.30$.
]

#include "tables/en/table5_red_queen_markov.typ"

// ============================================================================
// SECTION 8: ZERO-TRUST VERIFICATION ARCHITECTURE
// ============================================================================
= Zero-Trust Verification Architecture and Reproducibility

In line with the independent verification standard of the AegisEcon series, this public repository strictly separates the *private generator* (the CEGIS-LP synthesizer and high-resolution VFI solver remain private within AegisEcon) from the **zero-trust public auditor**, which verifies each certificate in a self-contained manner without trusting the code that produced it:

1. *Standalone auditor (`auditor/audit_standalone.py`):* written exclusively in the Python standard library (`non_std == []`, verified by AST), it implements IEEE-754 interval arithmetic and $50$-digit `Decimal` arithmetic without `libm`. It validates the SHA-256 digest of the master archive `certificates/cegis_certificates.json.xz` and audits `100%` of the certificates in `--pure-python` mode or by delegating the continuous Branch-and-Bound loops to the Rust core.
2. *`libm`-free Rust TCB core (`rust_verifier/src/lib.rs`):* compiled directly with `rustc` without external crates. Every interval logarithm is bounded by power-of-two range reduction, four nested square roots, and the positive power series of $2 "atanh"((z-1)\/(z+1))$ with an explicit remainder bound and bit-level directed rounding (`next_down`/`next_up`); the auxiliary exponential uses pure range reduction and Horner's scheme. The script `rust_verifier/build.py --check-only` inspects the PE/ELF import table to guarantee **zero `libm` transcendental symbols**.
3. *Mechanized formalization in Lean 4 (`lean/InstitutionalBellman/`):* proves with zero `sorry` and under the three standard axioms (`[propext, Classical.choice, Quot.sound]`, checked by `lean/CheckAxioms.lean`) the main analytical results: U-curve and physical repulsor (`InstitutionalUCurve.lean`), bureaucracy--fragmentation isomorphism (`FragmentationIsomorphism.lean`), and exact *Red Queen* homothetic reduction (`RedQueenHomothetic.lean`).
4. *Adversarial mutation suite (`tests/test_audit_mutations.py`, `7/7 PASSED`):* executes `6` targeted mutations (`M1–M6`) on SHA-256 digests, witnesses $W$, ceilings $Psi$, barriers $B$, transition matrices $P$, and Doob horizons $T_0^"opt"$, plus `1` clean negative control, verifying deterministic rejection of every corruption without false positives.

#include "tables/en/table6_audit_summary.typ"

// ============================================================================
// SECTION 9: CONCLUSIONS AND EMPIRICAL AGENDA
// ============================================================================
= Conclusions and Empirical Agenda ($d >= 2$)

This paper has integrated four central determinants of poverty traps under increasing returns —productive infrastructure ($tau_p$), unproductive bureaucracy ($tau_u$), firm fragmentation ($N_f$), and the dual risk of political reversal and global technological acceleration (*Red Queen*)— into a unified analytical and formal framework. Three conclusions stand out clearly: (1) partial reforms fail when $N_f = 4$ destroys the equivalent of $40%$ unproductive bureaucracy; (2) reversible political risk induces a *precautionary flight to safety* that shortens $max E_"VFI" [tau_H]$ from `3.483` to `3.444`; and (3) tolerating high bureaucracy in slow-growth eras condemns the economy to collapse as soon as a global technological wave strikes. The extension of this architecture to $d >= 2$ continuous state variables (open economy with sovereign debt and sovereign risk) is developed in Papers 3 and 4 of this series (`aegisecon-paper3-open2d`, `aegisecon-paper4-sovereign`).

// ============================================================================
// REFERENCES
// ============================================================================
#v(0.8em)
#heading(numbering: none)[References]
#set text(size: 9.2pt)

- Abate, A., Ahmed, D., Giacobbe, M., & Peruffo, A. (2021). Formal synthesis of Lyapunov neural networks. _IEEE Control Systems Letters_, 5(3), 773--778.
- Acemoglu, D. (2005). Politics and economics in weak and strong states. _Journal of Monetary Economics_, 52(7), 1199--1226.
- Acemoglu, D. (2009). _Introduction to Modern Economic Growth_. Princeton University Press.
- Akao, K., Ishii, H., Kamihigashi, T., & Nishimura, K. (2022). Existence of an optimal path in a continuous-time nonconcave Ramsey model. _Pure and Applied Functional Analysis_, 7(6), 1939--1952.
- Akao, K., Kamihigashi, T., & Nishimura, K. (2011). Monotonicity and continuity of the critical capital stock in the Dechert--Nishimura model. _Journal of Mathematical Economics_, 47(6), 677--682.
- Alesina, A., & Tabellini, G. (1991). A positive theory of fiscal deficits and government debt. _Review of Economic Studies_, 57(3), 403--414.
- Barro, R. J. (1990). Government spending in a simple model of endogenous growth. _Journal of Political Economy_, 98(5, Part 2), S103--S125.
- Dechert, W. D., & Nishimura, K. (1983). A complete characterization of optimal growth paths in an aggregated model with a non-concave production function. _Journal of Economic Theory_, 31(2), 332--354.
- Devarajan, S., Swaroop, V., & Zou, H. (1996). The composition of public expenditure and economic growth. _Journal of Monetary Economics_, 37(2), 313--344.
- Doob, J. L. (1953). _Stochastic Processes_. Wiley.
- Futagami, K., Morita, Y., & Shibata, A. (1993). Dynamic analysis of an endogenous growth model with public capital. _Scandinavian Journal of Economics_, 95(4), 607--625.
- Garicano, L., Lelarge, C., & Van Reenen, J. (2016). Firm size distortions and the productivity distribution: Evidence from France. _American Economic Review_, 106(11), 3439--3479.
- Glomm, G., & Ravikumar, B. (1994). Public investment in infrastructure in a simple growth model. _Journal of Economic Dynamics and Control_, 18(6), 1173--1187.
- Guner, N., Ventura, G., & Xu, Y. (2008). Macroeconomic implications of size-dependent policies. _Review of Economic Dynamics_, 11(4), 721--744.
- Hernández-Lerma, O., & Lasserre, J. B. (1996). _Discrete-Time Markov Control Processes: Basic Optimality Criteria_. Springer.
- Howitt, P. (2000). Endogenous growth and cross-country income differences. _American Economic Review_, 90(4), 829--846.
- Hsieh, C.-T., & Klenow, P. J. (2009). Misallocation and manufacturing TFP in China and India. _Quarterly Journal of Economics_, 124(4), 1403--1448.
- Huangfu, Q., & Hall, J. A. J. (2018). Parallelizing the dual revised simplex method. _Mathematical Programming Computation_, 10, 119--142.
- Kamihigashi, T., & Roy, S. (2007). A nonsmooth, nonconvex model of optimal growth. _Journal of Economic Theory_, 132(1), 435--460.
- Kraay, A., & McKenzie, D. (2014). Do poverty traps exist? Assessing the evidence. _Journal of Economic Perspectives_, 28(3), 127--148.
- Kushner, H. J. (1967). _Stochastic Stability and Control_. Academic Press.
- Majumdar, M., & Mitra, T. (1982). Intertemporal allocation with a non-convex technology: The aggregative framework. _Journal of Economic Theory_, 27(1), 101--136.
- Meyn, S. P., & Tweedie, R. L. (2009). _Markov Chains and Stochastic Stability_ (2nd ed.). Cambridge University Press.
- Milei, J., & Reidel, D. (2026). _Minimum Viable Scale: Bellman Barriers and the Economics of Survival_. Working paper (`minscale.org/paper/mvs.pdf`).
- Moore, R. E., Kearfott, R. B., & Cloud, M. J. (2009). _Introduction to Interval Analysis_. SIAM.
- Prajna, S., Jadbabaie, A., & Pappas, G. J. (2007). A framework for worst-case and stochastic safety verification using barrier certificates. _IEEE Transactions on Automatic Control_, 52(8), 1415--1428.
- Ravanbakhsh, H., & Sankaranarayanan, S. (2019). Learning control Lyapunov functions from counterexamples and demonstrations. _Autonomous Robots_, 43, 275--307.
- Restuccia, D., & Rogerson, R. (2008). Policy distortions and aggregate productivity with heterogeneous establishments. _Review of Economic Dynamics_, 11(4), 707--720.
- Rodrik, D. (1991). Policy uncertainty and private investment in developing countries. _Journal of Development Economics_, 36(2), 229--242.
- Segura, M. (2026a). _Sharpened Bellman Barriers, Asymptotic Equivalence, and Certified Stochastic Survival under Increasing Returns_. AegisEcon Research Series — Paper 1 / 4 (`aegisecon-paper1-mvs`).
- Segura, M. (2026c). _Debt Traps, Capital Flight, and Minimum Viable Scale: Certified Two-Dimensional Bellman Barriers under Country Risk and Political Volatility_. AegisEcon Research Series — Paper 3 / 4 (`aegisecon-paper3-open2d`).
- Segura, M. (2026d). _The Reform Valley of Death, FX Control Exit, and Certified Sovereign Risk: Two-Dimensional Bellman Barriers with Endogenous Transitions_. AegisEcon Research Series — Paper 4 / 4 (`aegisecon-paper4-sovereign`).
- Skiba, A. K. (1978). Optimal growth with a convex-concave production function. _Econometrica_, 46(3), 527--539.
- Solar-Lezama, A. (2008). _Program Synthesis by Sketching_. Ph.D. thesis, UC Berkeley.
- Tucker, W. (2011). _Validated Numerics: A Short Introduction to Rigorous Computations_. Princeton University Press.
- Van Valen, L. (1973). A new evolutionary law. _Evolutionary Theory_, 1, 1--30.
- Wagener, F. O. O. (2003). Skiba points and heteroclinic bifurcations, with applications to the shallow lake system. _Journal of Economic Dynamics and Control_, 27(9), 1533--1561.

// ============================================================================
// TECHNICAL APPENDIX
// ============================================================================
#pagebreak()
#set heading(numbering: "A.1.")
#counter(heading).update(0)
#counter(figure.where(kind: table)).update(0)
#show figure.where(kind: table): set figure(numbering: n => "A." + str(n))
#set text(size: 9.0pt)
#set par(leading: 0.46em, spacing: 0.46em)
#show heading.where(level: 2): set block(above: 0.58em, below: 0.28em)
#show math.equation: set block(above: 0.36em, below: 0.36em)

= Technical Appendix

== CES Homogenization Lemmas and Saddle-Node Derivatives

Let $F_1 (K, L) = [ (1\/2) K^(-1) + (1\/2) L^(-1) ]^(-3\/2) = (2 K L \/ (K + L))^(3\/2)$. For every scalar $lambda > 0$, $F_1 (lambda K, lambda L) = lambda^(3\/2) F_1 (K, L)$. The partial derivatives of $F_(A_e) (K, L) = A_e F_1 (K, L)$ equal:
$ partial_K F_(A_e) (K, L) = 3 A_e sqrt(2) (K^(1\/2) L^(5\/2)) / (K + L)^(5\/2), #h(16pt) partial_L F_(A_e) (K, L) = 3 A_e sqrt(2) (L^(1\/2) K^(5\/2)) / (K + L)^(5\/2). $
The local saddle-node bifurcation occurs at $A_"SN" = 0.099524495$, the global Skiba/Maxwell threshold at $A_* = 0.099611121$, and the numerical crossing with the average-product envelope at $A_"cross" = 0.110400460$.

== `log-PWL` Specification, Exit Bounds, and `libm`-Free Arithmetic

The `log-PWL` triples $(B_omega, Psi_omega, W_omega)$ of Propositions 2--5 cover $M_"pol" = [0.10, 0.18)$ (constant $B_omega$ for $K >= 0.18$), $W_omega$ on $[0.10, 5.5]$, and $Psi_omega$ on $[10^(-4), 90.0]$ with analytical logarithmic tail of slope $s_"hi" = eta\/(1 - beta) = 23.333dots$. Both `auditor/audit_standalone.py` ($50$-digit `Decimal`) and `rust_verifier/src/lib.rs` reduce $x = 2^m dot y$ ($y in [1, 2)$), apply four nested square roots down to $z in [1, 2^(1\/16))$, and evaluate $2 sum_(k=0)^5 s^(2k+1)\/(2k+1)$ at $s = (z - 1)\/(z + 1)$ adding the geometric remainder bound $(2 s^(13))\/(13(1 - s^2))$ with directed ULP adjustment.

#include "tables/en/tableA1_atlas_tiers.typ"

== Coupled Doob Optional Stopping Bound

For every initial pair $(K_0, omega_0) in M_"pol" times Omega$, let $tau_"exit" := inf {t >= 0 : K_t >= h_"pol"}$. The stopped process $Z_t := sum_(s=0)^(t-1) beta^s u(c_s, L_s) + beta^t B_(omega_t) (K_t)$ for $t <= tau_"exit"$ forms a discrete supermartingale by @eq:doob_markov. Applying Doob's Optional Stopping Theorem to the bounded stopping time $tau_"exit" and T_0$ yields $p_(T_0) >= epsilon.alt_0 (T_0) > 0$ and $sup E_(K_0, omega_0)[tau_"exit"] <= T_0^"opt" \/ epsilon.alt_0^"opt"$.

#include "tables/en/tableA2_flight_to_safety.typ"

== Numerical Verification of Theorem 2 and Shift $phi$ Independence

Evaluating the two-dimensional operator over $E in {1.0, 2.5, 10.0}$ on $hat(K) in [10^(-4), 50.0]$ ($g_L = 0.02, g_H = 0.05, p_"wave" = 0.10, p_"end" = 0.25, tau_u = 0$), $(I - beta P)phi = (eta\/(1 - beta))log(1 + g)$ yields $phi_L = 21.320704$ and $phi_H = 23.151232$, with maximum residual $5.68434 times 10^(-14)$.

== End-to-End Automated Verification Protocol

From the repository root (`https://github.com/lordtiva/aegisecon-paper2-institutional`):
```bash
python verify_all.py
```
This command executes end-to-end: `cargo test` in `rust_verifier/`, zero-`libm` import checking (`python rust_verifier/build.py --check-only`), full Rust audit of all `80/80` frozen certificates, pure-Python audit (`--pure-python --model mvs_canonical`), adversarial mutation tests (`pytest -v tests/test_audit_mutations.py`), Lean 4 build and axiom checking (`lake build && lake env lean CheckAxioms.lean`), bilingual figure and table regeneration (`--lang all`), and compilation of `paper/main_es.pdf` and `paper/main_en.pdf`.
