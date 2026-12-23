---
name: Uniform mode subtraction by a row-sum defect
does: Extract a shape-dependent macroscopic term from a nonlocal energy with a uniform error.
use_when: Most matrix row sums approach a common tensor while boundary rows are irregular.
kind: comparison
field: Statistical mechanics
status: proved
checked: none
source: [arXiv 2612.10503](https://arxiv.org/abs/2612.10503) Prop 2.3, [2026-12-08 L21–23](https://github.com/jonathonreilly/qubit-lattice-axiom-framework/blob/claude/ym4d-hard-route/.claude/science/physics-loops/ym4d-hard-route-20261030/library/prior/arxiv-scan-2026-12-08-luna.md#L21-L23)
found: 2026-12-08
---

## Statement

For $V$ vectors $|s_i|\le d$, mean $m$, and symmetric block matrix $K$, write $H(s)=g s^T K s/2$, $g\ge0$. If $\sum_j K_{ij}=A+\Delta_i$, then $|H(s)-H(s-m)-gVm^TAm/2|\le(3gd^2/2)\sum_i\|\Delta_i\|_{\rm op}$. An additional translation-in-spin invariant difference energy cancels.

## Why it works

Expand the centered quadratic using $s_i$ in the cross term and subtract one copy of the constant mode. Bound the two defect terms separately.

## Limits

An $o(V)$ error requires mean norm control. A small signed average can conceal large boundary effects.

## Tried on

- Yang–Mills mass gap (2026-12-08): Open. The ellipsoid calculation supplies $A=4\pi N_D$ for the shifted dipole kernel. Test for an analogous linear mode before applying this to compact links.
