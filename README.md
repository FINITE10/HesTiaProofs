[![Lean 4](https://shields.io)](Millennium7.lean)
[![License: CC BY 4.0](https://shields.io)](LICENSE.txt)
[![Publisher](https://shields.io)](HestiaProofs_Publisher.cer)

> **Windows Desktop Release (`v1.0.0`):** Download the signed, tamper-locked Windows x64 executable (`HESTIA_Millennium_Portable.zip` + `.sha256`) from the **[Releases](../../releases/tag/v1.0.0)** tab or the official **Zenodo** archive.

# HestiaProofs ? Lean 4 Formal Witness Models & Referee Evaluation Artifact
Copyright (c) 2026 Maurelle Ganotisi Rivera JR. All Rights Reserved.

## 1. Epistemic Scope & Academic Framing
This artifact provides constructive Lean 4 state specifications, finite witness instances, non-tautological deductive reductions (`*_reduction`), and machine-checked non-vacuity countermodels (`*_countermodel`) across the seven Millennium Prize domains.
- **No Unconditional Claims:** Open conjectures are never asserted unconditionally; every decisive premise is isolated for referee inspection.
- **Zero External Dependencies:** `Millennium7.lean` compiles directly against Lean 4 core (`0 sorry`, `0 admit`, `depends on axioms: []`).

## 2. Independent Command-Line Verification (Windows, Linux & macOS)
Referees with Lean 4 (`elan`) installed can verify the SHA-256 provenance and run the Lean 4 kernel check in one command:
- **Windows (PowerShell):** `.\verify.ps1`
- **Linux / macOS (Bash):** `bash verify.sh`
- **Direct Lean CLI:** `lean Millennium7.lean`

Canonical SHA-256 of `Millennium7.lean` (UTF-8 LF):
`c66f475996cb5293fc33d6be5098bdefb634534bf2f40e47cbcd9bcf7b8cf5c1`

## 3. Interactive Workbench (`HESTIA_Millennium.exe` ? Windows x64)
Launch `HESTIA_Millennium.exe` to inspect each domain across **Academia**, **Layman**, and **ELI5** views, toggle **Show Detailed Proof & Countermodel Audit**, run live Lean 4 verification, or export a reproducible Markdown referee packet.

## Interactive Workbench Controls (`HESTIA_Millennium.exe`)
- **Audience Modes:** Switch between **Academia**, **Layman**, and **ELI5** from the top selector.
- **Keyboard Shortcuts:** Press `1`?`7` to open Problem 1?7, `0` for the Overview, and `Esc` to close modals.
- **Reader & Export Tools:** Use `A-` / `A+` to scale font size, `Find:` to highlight terms, `Copy View` / `Copy BibTeX` for one-click citations, `Export Referee Packet (.md)` for formal Markdown reports, and `Verify Package Integrity` for a live 11-file SHA-256 audit.

