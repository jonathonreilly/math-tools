---
name: Incompatible graph identifications for a bundle metric
does: Exclude even degenerate plurisubharmonic quadratics using finite-order gluing with a product of infinite order.
use_when: Local line identifications agree on intersections but global invariance would force a finite measure on a projective line.
kind: counterexample
field: Complex differential geometry and dynamics
status: proved
checked: Codex checked the matrix data, node compatibility, measure mass and invariant-support contradiction.
source: https://github.com/openai/math/blob/25d68c071b/preprints/ample-rank-two-bundles-on-the-quadric-surface-without-griffiths-positive-metrics-September-24-2026/paper.pdf §§2, 5–6
found: 2026-12-26
---

## Statement

**PROVED.** On $S=\mathbb P^1\times\mathbb P^1$ take $L_i=p_i^*\mathcal O(24)$. Put
\[
 a=e^{i\pi/3},\quad s=\tfrac12-\tfrac{i(1+2\sqrt2)}{2\sqrt3},\quad
 A=\operatorname{diag}(a,a^{-1}),\quad
 B=\begin{pmatrix}s&1\\ \sqrt2/3&1-s\end{pmatrix}.
\]
On the reduced union $D$ of graphs of $M=1,A,B$, identify $L_1^{-1}$ with $L_2^{-1}$ by $\alpha=M^{\otimes24}$ on tautological lines. Let $G\subset L_1\oplus L_2$ consist of pairs with $u_2=(\alpha^\vee)^{-1}u_1$ along $D$. This rank-two vector bundle has **no** nonzero finite nonnegative plurisubharmonic function on $G^\vee$ that is a Hermitian quadratic on every fibre.

## Why it works

**CHECKED.** Both determinants are one. The traces of $A,B,A^{-1}B$ are $1,1,-\sqrt2$, giving orders $6,6,8$. Thus each pair of graphs crosses simply at two eigenlines and their lifts agree there after power 24. Neither coordinate axis is a $B$ eigenline, excluding triple points. Locally the matching condition reads $u_2-hu_1\in(d)$ for a unit $h$ and divisor equation $d$. The basis $(1,h),(0,d)$ gives two surjections to $L_i$, dual to inclusions spanning off $D$.

**PROVED.** Restrict a putative quadratic to those lines. Along the other compact ruling it is constant by subharmonicity. The identity graph identifies the two descended forms, the other graphs force invariance under $A,B$. Vanishing would force the original form zero off $D$ by positivity and everywhere by submean. In a local frame write the descended form as $u(z)|w|^2$. Radially smooth $u$ and add $\epsilon$. Positivity of the joint Levi determinant at $w=1$ gives $u_\epsilon(u_\epsilon)_{z\bar z}\ge |(u_\epsilon)_z|^2$. Decreasing limits and submean from a positive point give locally integrable $\log u$ including zeros. Hence $i\partial\bar\partial\log u$ is a positive invariant measure.

**CHECKED.** Subtracting $24\log(1+|z|^2)$ leaves a global integrable potential. The reference mass is $4\pi\cdot24\int_0^\infty r(1+r^2)^{-2}dr=48\pi$. But $\operatorname{tr}(AB)=1+\sqrt2>2$. In dilation coordinates its equal-mass half-open annuli force all finite invariant mass onto at most two fixed points. Projective order three makes both generators fix each support point, impossible.

## Limits

The two relative finite orders alone would allow compact examples. The expanding product and absence of a common eigenline are essential. With the [trace limit](power-trace-limit.md) this excludes Griffiths positivity for all sufficiently high twists of the specified form, with no explicit starting degree. I did not independently audit the global analytic regularity theory.

## Tried on

- Yang–Mills (2026-12-26) — **CHECKED, failed for holonomies.** Every SU(2) pair preserves the same projective measure induced by the unit sphere. Products have eigenvalues of equal modulus. Noncommutation alone cannot reproduce this contradiction.
