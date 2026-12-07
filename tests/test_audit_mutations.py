"""Adversarial mutation tests for Paper 2 (Institutional Bellman) standalone auditor."""

import copy
import json
import lzma
from pathlib import Path
import sys

import pytest

ROOT = Path(__file__).resolve().parent.parent
sys.path.insert(0, str(ROOT))

from auditor import audit_standalone as aud  # noqa: E402

ARCHIVE_PATH = ROOT / "certificates" / "cegis_certificates.json.xz"


def _load_archive() -> dict:
    with lzma.open(ARCHIVE_PATH, "rb") as fh:
        return json.loads(fh.read().decode("utf-8"))


def test_clean_control_static_and_markov():
    lib = aud.load_dll(pure=False)
    assert lib is not None, "Rust DLL must be built for Paper 2 mutation tests"
    env = _load_archive()

    ok_rust, res_rust = aud.audit_archive(str(ARCHIVE_PATH), pure_python=False, model_name="mvs_canonical", verbose=False)
    assert ok_rust and res_rust[0]["ok"]
    ok_py, res_py = aud.audit_archive(str(ARCHIVE_PATH), pure_python=True, model_name="mvs_canonical", verbose=False)
    assert ok_py and res_py[0]["ok"]

    aud.audit_markov_cert(env["models"]["political_markov"]["certificates"][0], lib)
    aud.audit_markov_cert(env["models"]["red_queen_markov"]["certificates"][0], lib)


def test_m1_sha256_tampering(tmp_path: Path):
    env = _load_archive()
    env["models"]["mvs_canonical"]["certificates"][0]["b_m"] *= 1.0001
    bad_path = tmp_path / "tampered.json.xz"
    with lzma.open(bad_path, "wb") as fh:
        fh.write(json.dumps(env, separators=(",", ":")).encode("utf-8"))
    with pytest.raises(AssertionError, match="SHA-256 mismatch"):
        aud.audit_archive(str(bad_path), pure_python=True, model_name="mvs_canonical", verbose=False)


def test_m2_static_witness_policy_infeasible_fails():
    env = _load_archive()
    rec = copy.deepcopy(env["models"]["mvs_canonical"]["certificates"][0])
    rec["L"]["vals"][0] = 1.05
    with pytest.raises(AssertionError):
        aud.audit_static_cert(rec, None)


def test_m3_static_superbarrier_psi_slope_fails():
    env = _load_archive()
    rec = copy.deepcopy(env["models"]["mvs_canonical"]["certificates"][0])
    rec["Psi"]["s_lo"] = -1.0
    with pytest.raises(AssertionError):
        aud.audit_static_cert(rec, None)


def test_m4_static_staying_barrier_b_and_deadline_fails():
    lib = aud.load_dll(pure=False)
    env = _load_archive()
    rec = copy.deepcopy(env["models"]["mvs_canonical"]["certificates"][0])
    rec["B"]["vals"] = [v + 25.0 for v in rec["B"]["vals"]]
    with pytest.raises(AssertionError):
        aud.audit_static_cert(rec, lib)


def test_m5_political_markov_transition_and_barrier_tampering():
    lib = aud.load_dll(pure=False)
    env = _load_archive()
    rec_p = copy.deepcopy(env["models"]["political_markov"]["certificates"][0])
    rec_p["P"] = [[0.5, 0.9], [0.5, 0.5]]
    with pytest.raises(AssertionError):
        aud.audit_markov_cert(rec_p, lib)

    rec_b = copy.deepcopy(env["models"]["political_markov"]["certificates"][0])
    rec_b["B"][0]["vals"] = [v + 25.0 for v in rec_b["B"][0]["vals"]]
    with pytest.raises(AssertionError):
        aud.audit_markov_cert(rec_b, lib)


def test_m6_red_queen_doob_and_policy_tampering():
    lib = aud.load_dll(pure=False)
    env = _load_archive()
    rec_rq = copy.deepcopy(env["models"]["red_queen_markov"]["certificates"][0])
    rec_rq["doob"]["T0_opt"] = 0
    with pytest.raises(AssertionError):
        aud.audit_markov_cert(rec_rq, lib)

    rec_rq2 = copy.deepcopy(env["models"]["red_queen_markov"]["certificates"][0])
    rec_rq2["kp"][0]["vals"][0] = 0.001
    with pytest.raises(AssertionError):
        aud.audit_markov_cert(rec_rq2, None)
