---
name: Freund–Vera sign test with exact fallback
does: Separate well-posed feasibility decisions from weak infeasibility.
use_when: A numerical semidefinite solver returns near-zero residuals.
kind: computation-to-proof
field: Semidefinite optimization
status: proved
checked: Dec 18 scan derived the zero-margin example, no solver or Lean replay
source: 2612.27844 [Tianyun Tang and Lek-Heng Lim, sections 1–2, especially (4)](https://arxiv.org/pdf/2612.27844#page=2) [2026-12-18 L291–301](https://github.com/jonathonreilly/qubit-lattice-axiom-framework/blob/claude/ym4d-hard-route/.claude/science/physics-loops/ym4d-hard-route-20261030/library/prior/arxiv-scan-2026-12-18-astra63.md#L291-L301)
found: 2026-12-18
---

## Statement

For rational $\mathcal A:\mathrm{Sym}_n\to\mathbb R^m$, $b\ne0$, set $f=\max_{\|x\|_\infty=1}\min(\lambda_{\min}(\mathcal A^*x),-b^Tx)$. If $f>0$ then $\mathcal A(X)=b,X\succeq0$ is impossible. If $f<0$ it is feasible.

## Why it works

A positive witness contradicts pairing. Infeasibility permits at least weak separation from the image cone. Enclose the sign over all $2m$ cube faces, switching to exact algebra if needed.

## Limits

At zero impose $X_{11}=0,X_{12}=1$. PSD fails but $(X_{11},X_{12},X_{22})=(\epsilon,1,1/\epsilon)$ approaches feasibility. Perturbed complexity estimates do not settle this input.

## Tried on

- Yang–Mills mass gap (2026-12-18): Open. Remove forced null directions first. Preserve exact Wilson moments, prove the truncation and kernel-check any finite witness.
