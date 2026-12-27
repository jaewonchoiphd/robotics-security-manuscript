# Paper Draft — "The Betrayal of Layer Transparency"

IEEEtran conference-format LaTeX draft combining the project's results (E1 CodecTrap-Sim + reproductions,
Lean theory 91 theorems, E2/E3 Pareto frontiers, E4 audit reproduction, E5 software-only Adaptive Cross-Layer
Contracts, six-stack audit).

## Build

```bash
./build.sh          # pdflatex -> bibtex -> pdflatex x2 -> build/main.pdf
```

Requires TeX Live (pdflatex, bibtex) with `styles/IEEEtran.cls` (v1.8b) and `styles/IEEEtran.bst`.

## Layout

```
paper/
├── main.tex                         # preamble + \input of sections
├── refs.bib                         # bibliography (IEEEtran.bst)
├── build.sh                         # build script; output build/main.pdf
├── styles/{IEEEtran.cls, IEEEtran.bst}
├── figures/*.png                    # figures copied from ../results and ../reports/figures
└── sections/
    ├── 01_intro.tex                 # contributions, scope
    ├── 02_background_audit.tex      # six-stack audit (Table 1: 0/48)
    ├── 03_codec_trap.tex            # E1 CodecTrap-Sim (Table 3 + Figs 1-2) + negative controls
    ├── 04_theory.tex                # Lean 4 proofs (Table 4) + shortcut threshold + SysAudit
    ├── 05_pareto.tex                # E2 Vision-Energy-Security, E3 Latency-Chunk-Controllability
    ├── 06_audit_repro.tex           # E4 M1-M5 (Table 2)
    ├── 07_contracts.tex             # Adaptive Cross-Layer Contracts (Table 4 verdict)
    ├── 08_discussion.tex            # Quadlemma, recipe, limitations
    ├── 09_related_ethics.tex        # related work + ethics
    └── 10_conclusion.tex            # conclusion + artifact availability
```

## Source data

All numbers are taken from `../reports/` (04, 04a–04e, 09–12) and the corresponding `../results/*.json`.
Status labels (measured / emulated / modeled) and honest caveats from the reports are preserved in the text.
