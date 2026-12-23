---
name: Two-mode isolation by a half-lattice polynomial
does: Test monotonicity of a structure factor from reflection positivity.
use_when: One can weight translates inside one half of a periodic lattice.
kind: comparison
field: Mathematical physics
status: proved
checked: Scan author checked the geometric-correlation example
source: 2612.29534 [Yunchao Zhang and Nisarga Paul, (3), (6), (7) and End Matter](https://arxiv.org/pdf/2612.29534#page=7) [2026-12-21 L341–350](https://github.com/jonathonreilly/qubit-lattice-axiom-framework/blob/claude/ym4d-hard-route/.claude/science/physics-loops/ym4d-hard-route-20261030/library/prior/arxiv-scan-2026-12-21-astra63.md#L341-L350)
found: 2026-12-21
---

## Statement

For an even periodic length $L$ with translation invariance and bond reflection positivity, take a single-column observable of reflection parity $\eta=\pm1$ and reflection-symmetric correlations at fixed transverse momentum. Its structure factor satisfies $\eta(S(q)-S(q'))/(\cos q-\cos q')\ge0$ at grid points $0\le q<q'\le\pi$. The cited square antiferromagnet uses time reversal and $J_1>0,0\le J_2/J_1\le1/2$.

## Why it works

Use the monic polynomial with roots $e^{ik}$ at nonnegative grid frequencies through $\pi$ except $q,q'$. Degree $L/2-1$ fits the translated support. Opposite frequency factors remove all other modes. Grid orthogonality gives zero total weight and unit cosine-weighted sum. The source splits crossing weights into $J_1-2J_2$ and $J_2$ neighbor sums.

## Limits

Keep support and parity after blocking. A mixture of transforms $(1-x^2)/(1-2x\cos q+x^2)$ for $0<x<1$ passes even with rates accumulating at zero.

## Tried on

- Yang–Mills mass gap (2026-12-21): Open as a falsifier of subtraction or blocking using even spatial plaquettes. The correct sign alone does not yield a gap.
