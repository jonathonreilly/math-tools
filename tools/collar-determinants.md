---
name: Collar factorization and common Hankel poles
does: Bound the common poles of many shifted sequences using Hilbert–Schmidt estimates on successive cuts.
use_when: A common transition acts between changing spaces and a fixed transfer operator is unavailable.
kind: decay-and-gaps
field: Planar random-cluster connectivities
status: proved
checked: CHECKED by Codex — checked the exterior power estimate, radius direction and common-pole argument.
source: https://hexagonmath.org/2612.05720v1 — §2, Connectivity at a cut and determinant estimate, §3, Meromorphy on a radial grid
found: 2026-12-22
---

## Statement

PROVED using a CITED Hadamard theorem. Take a complex vector space of bounded sequences $c=(c_n)_{n\ge0}$, a common $B>0$ and every integer $s\ge1$. Suppose
$$\limsup_{n\to\infty}|\det[c_{n+i+j}]_{0\le i,j<s}|^{1/n}\le (B/\sqrt{s})^s.$$
Their generating functions continue meromorphically to the finite plane. In $|z|<\sqrt{s}/B$ the union of poles, counted at the largest multiplicity per location, has size at most $s-1$.

A sufficient mechanism is a representation of each such matrix as $[\langle f_i,T_1\cdots T_{n-1}g_j\rangle]$ with endpoint norm product subexponential in $n$ for fixed $s,c$, $\|T_j\|_{HS}\le B$. A common bound on densities between cut measures of bounded mass supplies this norm. In the paper count possible records **per collar configuration**, weighting by its probability, instead of counting every boundary spin.

## Why it works

CHECKED. Each $s$th exterior norm is at most $(B/\sqrt{s})^s$ by geometric versus quadratic mean of the top singular values. Multiply and apply the endpoint wedge bounds. With determinant roots $H_s$ and $H_0=1$, Hadamard's pole radii $R_j=H_j/H_{j+1}$ give $\prod_{j<s}R_j=1/H_s$. Monotonicity gives the stated lower bound on $R_{s-1}$, with infinite radius at first vanishing denominator. A generic combination of any finite family retains every highest Laurent coefficient. A violation by the union has a finite witness.

## Limits

The scalar theorem is CITED, and I did not reconstruct all FK collar tails or continuous-frequency separation. The bound at large $s$ does not separate the first two poles. Radius here measures logarithmic dilation, which by itself gives no physical-time mass.

## Tried on

- Yang–Mills (2026-12-22) · ARGUED. Open. On four rectangular Wilson geometries try a common Hilbert–Schmidt tail estimate over a fixed physical interval and isolate the few leading modes separately. A second eigenvalue tending to one with bounded Hilbert–Schmidt norm immediately kills a tail-only proof. See the [trace calculation](../coverage.md#the-four-doublings).
