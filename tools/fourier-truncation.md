---
name: Zero Fourier mode of a blocked difference
does: Compare two orders of blocking and eliminating a difference coordinate.
use_when: A coarse bond carries two nearby spins and keeping just the diagonal changes the flow.
kind: multiscale
field: Tensor renormalization
status: tested-only
checked: Dec 8 scan notes unresolved beta function discrepancy
source: [arXiv 2612.09847](https://arxiv.org/abs/2612.09847) §§3–6, [2026-12-08 L15–17](https://github.com/jonathonreilly/qubit-lattice-axiom-framework/blob/claude/ym4d-hard-route/.claude/science/physics-loops/ym4d-hard-route-20261030/library/prior/arxiv-scan-2026-12-08-luna.md#L15-L17)
found: 2026-12-08
---

## Statement

In coordinates $(m,d)$ for a spin pair, let $J$ include the disintegration density and extend $JA(m,\cdot)$ by zero to an integrable function on the tangent space. For the unnormalized Fourier transform the retained tensor at momentum zero is $P A(m)=\int J(m,d)A(m,d)\,dd$. For a blocking map $R$ and reduced map $R_0$, exact consistency requires $P R=R_0P$. Test the difference on the desired coefficients.

## Why it works

Opposite Fourier phases on adjacent legs contract the shared coordinate by Fourier inversion. Keeping zero momentum averages over the difference.

## Limits

Sampling at $d=0$ measures a different operation. Zero mode truncation itself need not preserve the coupled partition function.

## Tried on

- Yang–Mills mass gap (2026-12-08): Open. The paper only approximates commutation for nonabelian spins. Check the beta coefficient and gauge constraints after two steps.
