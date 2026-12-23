---
name: One-cut Taylor counts from electric labels
does: Turn signed expansion counts on one cross-section into a positive measurement.
use_when: The time transfer has nonnegative even powers and the convolution is central.
kind: construction
field: Representation theory
status: proved
checked: Scan author checked SU(2) normalization and inverse cost
source: Hexagon 2612.04491v1 [Luka Buttigan, Wilson QCD, §II.C (7)–(8), §III and Theorem 3](https://hexagonmath.org/pdf/2612.04491v1) [GL3](https://github.com/ethanwsussman/Yang--Mills-LLM-experiment/blob/31a47c543775/YM4_sketch_500.tex#L2197-L2231) [2026-12-19 L190–208](https://github.com/jonathonreilly/qubit-lattice-axiom-framework/blob/claude/ym4d-hard-route/.claude/science/physics-loops/ym4d-hard-route-20261030/library/prior/arxiv-scan-2026-12-19-astra63.md#L190-L208)
found: 2026-12-19
---

## Statement

For the six-flavor SU(3) Wilson transfer with real fermion parameters, even common side $n\ge4$, $\beta>0$, draw joint electric labels with probabilities $\operatorname{Tr}(T^n P_{\boldsymbol\lambda})/Z$. On each link of one time cut independently given labels draw $(r,s)$ with weights $w_{rs}m_{rs,\lambda}/(d_\lambda b_\lambda)$, where $w_{rs}=e^{-\beta}(\beta/6)^{r+s}/(r!s!)$, $m$ is multiplicity in the indicated fundamental and conjugate tensor powers and $d_\lambda b_\lambda=\sum w_{rs}m_{rs,\lambda}$. This reproduces the integrated count distribution and reads center charge $r-s\bmod3$.

## Why it works

Character orthogonality cancels the convolution multiplier $b_\lambda$ when inserting the effect. In SU(2) use $w_j=e^{-\beta}(\beta/2)^j/j!$ and generate multiplicities in $(\operatorname{tr}g)^j$ by $\chi_1\chi_k=\chi_{k+1}+\chi_{k-1}$ with $\chi_{-1}=0$ and $d_k=k+1$.

## Limits

No general positive sheet law follows. Inverting a character requires dividing trace-polynomial coefficients by small Taylor weights.

## Tried on

- Yang–Mills mass gap (2026-12-19): Worked for SU(2) parity. The trivial projector estimator $(b_0/w_0)1_{j=0}$ has conditional second moment $b_0/w_0=\int e^{\beta\operatorname{tr}g/2}dg$ at label zero, exponential rate one. Dephasing can preserve visible data while lowering purity.
