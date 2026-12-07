"""End-to-end zero-trust verification pipeline for AegisEcon Paper 2 (Institutional Bellman)."""

import argparse
from pathlib import Path
import subprocess
import sys

ROOT = Path(__file__).resolve().parent


def run(cmd: list[str], cwd: Path = ROOT, label: str | None = None) -> None:
    if label:
        print(f"=== {label} ===", flush=True)
    res = subprocess.run(cmd, cwd=str(cwd))
    if res.returncode != 0:
        raise SystemExit(f"[FAIL] Command exited with {res.returncode}: {' '.join(cmd)}")


def main() -> int:
    ap = argparse.ArgumentParser(description="End-to-end verification for Paper 2")
    ap.add_argument("--skip-lean", action="store_true", help="Skip Lean 4 build & axiom check")
    ap.add_argument("--skip-paper", action="store_true", help="Skip figure/table/Typst generation")
    args = ap.parse_args()

    py = sys.executable

    run(["cargo", "test", "--quiet"], cwd=ROOT / "rust_verifier", label="Rust TCB cargo test")
    run([py, "rust_verifier/build.py", "--check-only"], label="Verify zero-libm TCB")
    run([py, "auditor/audit_standalone.py", "certificates/cegis_certificates.json.xz"], label="Audit 80/80 archive (Rust DLL)")
    run(
        [py, "auditor/audit_standalone.py", "certificates/cegis_certificates.json.xz", "--pure-python", "--model", "mvs_canonical"],
        label="Audit mvs_canonical sample (Pure-Python Decimal 50d)",
    )
    run([py, "-m", "pytest", "-v", "tests/test_audit_mutations.py"], label="Adversarial mutations (pytest)")

    if not args.skip_lean:
        run(["lake", "build"], cwd=ROOT / "lean", label="Lean 4 lake build")
        run(["lake", "env", "lean", "CheckAxioms.lean"], cwd=ROOT / "lean", label="Lean 4 CheckAxioms")

    if not args.skip_paper:
        run([py, "paper/generate_figures.py", "--lang", "all"], label="Generate Paper 2 figures (ES/EN)")
        run([py, "paper/generate_tables.py", "--lang", "all"], label="Generate Paper 2 tables (ES/EN)")
        import typst
        print("=== Compile Typst manuscripts (ES + EN) ===", flush=True)
        typst.compile(str(ROOT / "paper" / "main_es.typ"), output=str(ROOT / "paper" / "main_es.pdf"))
        typst.compile(str(ROOT / "paper" / "main_en.typ"), output=str(ROOT / "paper" / "main_en.pdf"))

    print("\n[OK] Paper 2 end-to-end verification PASSED.", flush=True)
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
