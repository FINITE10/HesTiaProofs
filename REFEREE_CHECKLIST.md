# Peer-Review & Artifact Evaluation Checklist ? HestiaProofs v1.0.0
- **Author / Rights Holder:** Maurelle Ganotisi Rivera JR.
- **Canonical Lean 4 Core (`Millennium7.lean`):** `c66f475996cb5293fc33d6be5098bdefb634534bf2f40e47cbcd9bcf7b8cf5c1` (`73` lines, `0` imports, `0` `sorry`, `0` `admit`)
- **Publisher Authenticode Thumbprint:** `7B677BD04A1D9AC21C52F830BDDFAF0D5BBA3BDF`

## 1. Epistemic Scope Separation (Non-Circularity Guarantee)
- **What Is Proven (`PROVEN-WITHIN-MODEL`):** Seven universally quantified conditional reductions (`bsd_reduction`, `hodge_reduction`, `ns_reduction`, `poincare_reduction`, `pvsnp_reduction`, `riemann_reduction`, `ym_reduction`), seven constructive positive witnesses, and seven machine-checked non-vacuity countermodels (`*_countermodel`).
- **What Is NOT Claimed:** Unconditional resolution of the six open Clay Millennium Prize Problems or a full Mathlib formalization of Perelman's Ricci-flow proof (`OPEN-CONJECTURE` / `FORMALIZED-MODEL`).

## 2. Independent Reproduction Commands
- **Windows:** `powershell -NoProfile -ExecutionPolicy Bypass -File .\verify.ps1`
- **Linux / macOS:** `bash ./verify.sh`
- **Direct Lean 4 / Lake:** `lean Millennium7.lean` or `lake build`
- **Expected Axiom Footprint:** `[propext, Classical.choice, Quot.sound]` (zero custom axioms).
