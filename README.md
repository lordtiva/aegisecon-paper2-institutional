<p align="center">
  <img src="assets/banner.jpg" alt="AegisEcon Paper 2 — Institutional Traps, Firm Scale, and Red Queen Dynamics" width="100%"/>
</p>

<h1 align="center">Institutional Traps, Firm Scale, and <i>Red Queen</i> Dynamics</h1>
<p align="center">
  <b>AegisEcon Research Series — Paper 2 / 4</b><br/>
  Productive Public Spending, Firm Fragmentation, and Technological Waves via CEGIS-LP Bellman Barriers<br/>
  <a href="README.md">English</a> · <a href="README.es.md">Español</a>
</p>

---

## AegisEcon Research Series

| # | Repository | Focus | Status |
|---|---|---|---|
| 1 | [`aegisecon-paper1-mvs`](https://github.com/lordtiva/aegisecon-paper1-mvs) | Sharpened Bellman Barriers, Asymptotic Equivalence & Stochastic MVS | Public Audit Layer |
| **2** | **[`aegisecon-paper2-institutional`](https://github.com/lordtiva/aegisecon-paper2-institutional)** | **Institutional U-Curve, Firm Fragmentation & Red Queen Dynamics** | **This Repository** |
| 3 | [`aegisecon-paper3-open2d`](https://github.com/lordtiva/aegisecon-paper3-open2d) | 2D Open-Economy MVS with Sovereign Debt | Public Audit Layer |
| 4 | [`aegisecon-paper4-sovereign`](https://github.com/lordtiva/aegisecon-paper4-sovereign) | Multi-Regime Sovereign Survival (`AegisEcon`) | Public Audit Layer |

---

## Overview

This repository contains the **zero-trust public verification layer** for Paper 2 of the AegisEcon Research Series. Proprietary CEGIS-LP synthesis and VFI solvers remain private in AegisEcon; every theorem, frozen certificate (`80/80`), figure, and bilingual manuscript (`paper/main_en.pdf`, `paper/main_es.pdf`) is independently verifiable from scratch using only open-source toolchains:

- **Pure-Stdlib Standalone Auditor** (`auditor/audit_standalone.py`): zero non-stdlib Python imports (`non_std == []`), SHA-256 integrity check, and `--pure-python` 50-digit `Decimal` fallback.
- **Zero-`libm` Rust TCB** (`rust_verifier/`): pure-Rust IEEE-754 directed-rounding Branch-and-Bound verifier with automated PE/ELF import inspection (`build.py --check-only`).
- **Lean 4.36.0 Formalization** (`lean/`): `InstitutionalBellman` formalizing Theorem 1 (Institutional U-Curve & physical repulsor), Proposition 1 (Bureaucracy–Fragmentation isomorphism), and Theorem 2 (Red Queen homothetic reduction & shift uniqueness) with `0 sorry` and standard axioms only (`[propext, Classical.choice, Quot.sound]`).

---

## Quick Verification

```bash
# 1. Build & verify the libm-free Rust TCB
python rust_verifier/build.py

# 2. Run the full end-to-end verification pipeline
python verify_all.py
```

---

## Repository Structure

```text
├── assets/banner.jpg              # Thematic series banner
├── auditor/audit_standalone.py    # Zero-dependency standalone auditor (Rust + 50d Decimal)
├── certificates/
│   ├── cegis_certificates.json.xz # Frozen 80/80 certified witnesses (SHA-256 locked)
│   ├── vfi_results.json           # Frozen VFI & summary metrics
│   ├── paper2_extras.json         # Frozen refined U-curve / Iso-Skiba / Red Queen data
│   └── paper2_vfi_curves.json     # Frozen tau_u = 0.15, 0.30 U-curve slices
├── lean/                          # Lean 4.36.0 formalization (InstitutionalBellman, 0 sorry)
├── paper/
│   ├── style.typ                  # Shared AegisEcon Typst editorial style
│   ├── main_en.typ / main_en.pdf  # English manuscript
│   ├── main_es.typ / main_es.pdf  # Spanish manuscript
│   ├── generate_figures.py        # Bilingual figure generator (--lang es|en|all)
│   ├── generate_tables.py         # Bilingual Typst table generator (--lang es|en|all)
│   ├── figures/{es,en}/           # Generated SVG + 300 dpi PNG figures
│   └── tables/{es,en}/            # Generated Typst tables
├── rust_verifier/                 # libm-free Rust TCB + Cargo.toml + build.py
├── tests/test_audit_mutations.py  # Adversarial mutation test suite
└── verify_all.py                  # One-command end-to-end pipeline
```

---

## Citation

```bibtex
@misc{segura2026institutional,
  author       = {Segura, Marcelo},
  title        = {Institutional Traps, Firm Scale, and Red Queen Dynamics},
  year         = {2026},
  howpublished = {AegisEcon Research Series, Paper 2/4},
  url          = {https://github.com/lordtiva/aegisecon-paper2-institutional}
}
```
