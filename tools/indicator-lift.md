---
name: Optimal binary layers under a mixed variation budget
does: Converts a continuum indicator lifting problem into convergent finite linear programs with attainment.
use_when: A fractional density must be realized by sets while controlling products of signed differences.
kind: construction
field: Analysis and optimization
status: proved
checked: Codex — checked rounding and the zero variance argument for binary limits
source: https://hexagonmath.org/2612.08342v1 §11, layer formulas and optimal indicator lift theorem (no old passive variables)
found: 2026-12-26
---

## Statement

PROVED, special case. Put \(I=[0,1]\), \(k\ge1\), and let \(0\le b\le1\) be measurable on \(I^k\) with positive integral and finite mixed variation. For \(f\) on this cube use the boundary-inclusive measure \(\Gamma_f\) given by
\(\int\phi\,d\Gamma_f=\int f\,\partial_1\cdots\partial_k\phi\)
for smooth tests on the closed cube. Set \(T(f)=\|\Gamma_f\|_{\rm TV}\) or infinity if absent, and
\[
 J_z(f)=\sup_{\|\psi_1\|_\infty,\ldots,\|\psi_k\|_\infty\le1}
 \left|\int_{I^k}\prod_{i=1}^k[(v_i-z_i)\psi_i(v_i)]\,d\Gamma_f(v)\right|
\]
with Borel factors and pointwise supremum norms. For \(0\le B<\infty\), minimize \(\sup_{z\in\mathrm{supp}(b\,dv)}\int_0^1 J_z(f_t)\,dt\) over jointly measurable binary layers with \(\int f_t\,dt=b\) a.e. and \(\int T(f_t)\,dt\le B\). Write \(L=\infty\) if infeasible.

On the mesh \(\delta=2^{-j}\), use probabilities on all binary cell patterns \(E\). Match each cell mean of \(b\) in expectation, impose \(\mathbb E T(E)\le B\), minimize the maximum of \(\mathbb E J_z(E)\) over vertices of positive-mass cells. Use signed corner differences for the measure and enumerate signs at each axis node. Then \(L_j\le L+2k\delta B\), \(L_j\to L\), and finite \(L\) is attained.

## Why it works

CHECKED. Sample **one point per interval per axis** independently and reuse it throughout the grid. Each corner measure is pushed forward by rounding a coordinate to \(\delta\) times the number of samples below it. This follows by testing upper orthants. Total variation cannot grow. Telescoping the product costs \(k\delta T\), moving the anchor costs as much again. Separate convexity bounds intervening anchors.

PROVED. Pass to a weak limit of laws of all dyadic cell means \(q_C\). Consistency reconstructs bounded layers by martingale convergence. Polynomial tests give lower semicontinuity. CHECKED. For binary layers \(2\sum_C|C|q_C(1-q_C)\) equals the cell approximation error in \(L^1\), at most \(k\delta T\) by integrating the boundary strips of anchored boxes against the corner measure. Pass this continuous finite sum to the limit, then refine. Zero limiting variance forces binary values. A single uniform parameter realizes the law.

## Limits

ARGUED. Exponentially many patterns in cell count. The finite estimate is one-sided. I did not check disintegration with extra passive variables.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED, untested. One could optimize a common randomization of block acceptance probabilities. Reject if mixed variation grows with boundary size or rounding breaks gauge invariance. No uniform estimate follows here.
