<p align="center">
  <img src="assets/banner.jpg" alt="AegisEcon Paper 2 — Trampas Institucionales, Escala de Firma y Dinámica Red Queen" width="100%"/>
</p>

<h1 align="center">Trampas Institucionales, Escala de Firma y Dinámica <i>Red Queen</i></h1>
<p align="center">
  <b>AegisEcon Research Series — Paper 2 / 4</b><br/>
  Gasto Público Productivo, Fragmentación Empresarial y Olas Tecnológicas mediante Barreras de Bellman CEGIS-LP<br/>
  <a href="README.md">English</a> · <a href="README.es.md">Español</a>
</p>

---

## Serie de Investigación AegisEcon

| # | Repositorio | Enfoque | Estado |
|---|---|---|---|
| 1 | [`aegisecon-paper1-mvs`](https://github.com/lordtiva/aegisecon-paper1-mvs) | Barreras de Bellman Afiladas, Equivalencia Asintótica y MVS Estocástico | Capa Pública |
| **2** | **[`aegisecon-paper2-institutional`](https://github.com/lordtiva/aegisecon-paper2-institutional)** | **Curva en U Institucional, Fragmentación Empresarial y Dinámica Red Queen** | **Este Repositorio** |
| 3 | [`aegisecon-paper3-open2d`](https://github.com/lordtiva/aegisecon-paper3-open2d) | Escala Mínima Viable en Economías Abiertas 2D con Deuda Soberana | Capa Pública |
| 4 | [`aegisecon-paper4-sovereign`](https://github.com/lordtiva/aegisecon-paper4-sovereign) | Supervivencia Soberana Multi-Régimen (`AegisEcon`) | Capa Pública |

---

## Descripción General

Este repositorio contiene la **capa pública de verificación *zero-trust*** del Paper 2 de la serie AegisEcon. Los motores propietarios de síntesis CEGIS-LP y resolución VFI permanecen privados en AegisEcon; cada teorema, certificado congelado (`80/80`), figura y manuscrito bilingüe (`paper/main_es.pdf`, `paper/main_en.pdf`) se verifica de forma independiente desde cero:

- **Auditor Autocontenido (`auditor/audit_standalone.py`):** cero importaciones fuera de la biblioteca estándar de Python (`non_std == []`), verificación SHA-256 y modo `--pure-python` (`Decimal` de 50 dígitos).
- **Núcleo Rust Libre de `libm` (`rust_verifier/`):** verificador Branch-and-Bound con inspección automática de cero símbolos trascendentes (`build.py --check-only`).
- **Formalización en Lean 4.36.0 (`lean/`):** `InstitutionalBellman` formalizando el Teorema 1, la Proposición 1 y el Teorema 2 con `0 sorry` y únicamente axiomas estándar (`[propext, Classical.choice, Quot.sound]`).

---

## Verificación Rápida

```bash
# 1. Compilar y verificar el núcleo Rust sin libm
python rust_verifier/build.py

# 2. Ejecutar el pipeline integral de verificación
python verify_all.py
```

---

## Cita

```bibtex
@misc{segura2026institutional,
  author       = {Segura, Marcelo},
  title        = {Trampas Institucionales, Escala de Firma y Dinámica Red Queen},
  year         = {2026},
  howpublished = {AegisEcon Research Series, Paper 2/4},
  url          = {https://github.com/lordtiva/aegisecon-paper2-institutional}
}
```
