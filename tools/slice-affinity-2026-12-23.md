---
name: Conditional Hellinger losses with a scalar curvature bound on SU(2)
does: Bound a fourth-trace defect by angular loss, a bounded contrast between mixture cells and a weighted scalar derivative.
use_when: A revealed link has a mixture of linear tilts and the whole marginal can have several separated peaks.
kind: decay-and-gaps
field: Transfer operators and probability
status: conditional
checked: CHECKED by hand, with the variance and curvature algebra and pressure constants in ../work/Checks.lean. No uniform Wilson sum proved.
source: https://arxiv.org/pdf/2612.37162v1 §5.1, pp. 43–44 for the projected variance idea. Extends LIBRARY slice-affinity.md. The mixture calculation below is my own.
found: 2026-12-28
---

## Statement

**CITED baseline, CHECKED derivation.** Let $K>0$ be a real symmetric Hilbert–Schmidt kernel on a finite product of standard Borel probability spaces with product reference $\lambda$. Give $(u,v)$ density $K(u,v)^2/Z$ relative to $\lambda^2$, where the square is pointwise and $Z=\mathrm{Tr}(K^2)$. Use operator powers inside traces. Draw $u,u'$ independently from the first marginal and reveal the coordinates of $v$ in a fixed order. Write $P_i,Q_i$ for the two prefix densities given $u,u'$ through reveal $i$, $A_i=\int\sqrt{P_iQ_i}$ and $A_0=1$. At a prefix $s$ of length $i-1$ let $p,q$ denote the next conditional densities and define
$$
D(p,q)=1-\int\sqrt{pq},\qquad
C_i=\int\sqrt{P_{i-1}(s)Q_{i-1}(s)}\,D(p,q)\,ds .
$$
With $n$ reveals, $B=\sum_i\mathbb E C_i$ and $R=\mathrm{Tr}(K^4)/Z^2$,
$$
R=\mathbb E A_n^2,\qquad
B\le 1-R=\sum_i\mathbb E[(A_{i-1}+A_i)C_i]\le 2B.
$$

**CHECKED extension by hand.** Suppose $p,q$ on the unit $S^3$ each have Haar density $\int e^{w\cdot g}\,\kappa(dw)$ with a positive finite measure of bounded support, normalized to integrate to one. The two mixing measures may differ. Choose any fixed axis at this prefix. Write $g=(x,ru)$, $r=\sqrt{1-x^2}$, $-1<x<1$, $u\in S^2$ and $w=(a,b)$, $t=|b|$. Let $P,Q$ be the scalar densities in $dx$ and $p_x,q_x$ the angular laws. With $J(z)=\sinh(z)/z$, $J(0)=1$,
$$
P(x)=\frac2\pi r\int e^{ax}J(rt)\,\kappa_p(dw)
$$
and likewise for $Q$. Put $m=(P+Q)/2$, $h=(P-Q)/(P+Q)$. Partition the **pooled** measure $(\kappa_p+\kappa_q)/2$ into cells of width at most one in each of $a,t$ (e.g. unit squares, no split by direction). Restrict the formula for $m$ to each cell, obtaining $m=\sum_j\pi_j m_j$ with $m_j$ probability densities. Take $\pi_j$ to be their masses **after** integrating the scalar formula, discarding zero masses. Write $\bar h_j=\int h m_j\,dx$. Then
$$
\begin{aligned}
D(p,q)&\le
\underbrace{\int\sqrt{PQ}\,D(p_x,q_x)\,dx}_{\text{angular}}
+\underbrace{\sum_j\pi_j\bar h_j^2}_{\text{between cells}}
+\underbrace{\int\frac{2r^4}{1+3x^2}|h'|^2m\,dx}_{\text{within cells}}.
\end{aligned}
$$
The first term plus **half** the second is also a lower bound. There is no factor counting cells or depending on the largest tilt. The derivative and the two residual costs can still depend on the cutoff. For calculation, $h'=(1-h^2)(\log(P/Q))'/2$.

## Why it works

**CHECKED.** Squaring the full row affinity cancels both row normalizations and leaves the four-cycle integral. Factor the prefix densities to get $C_i=A_{i-1}-A_i$ and telescope twice, using $1-A_n\le1-A_n^2\le2(1-A_n)$. For any densities the contrast $f=(p-q)/(p+q)$ under $\mu=(p+q)/2$ has mean zero and
$$
\tfrac12\mathbb E_\mu f^2\le D(p,q)=\mathbb E_\mu[1-\sqrt{1-f^2}]\le\mathbb E_\mu f^2 .
$$
Thus a Poincaré bound with constant $C$ for this test alone gives $D\le(C/4)\mathbb E_\mu[(1-f^2)^2|\nabla\log(p/q)|^2]$ for smooth positive densities on a compact manifold. On the sphere first factor the affinity into the exact angular term above plus $D(P,Q)$. Apply the contrast bound to $h$ and decompose its second moment over the cells. Only $\sum_j\pi_j\operatorname{Var}_{m_j}h$ still needs an upper bound.

**Curvature within a cell.** Spherical area gives the factor $2r/\pi$ and integrating the exponential over the uniform two-sphere gives $J$. Set $L(z)=(\log J)'(z)=\coth z-1/z$ with its continuous extension. For $\phi_t=\log J(rt)$,
$$
\phi'_t=-xtL(rt)/r,\qquad
\phi''_t=-t[L(rt)-x^2rt L'(rt)]/r^3\le0.
$$
Indeed $L'\ge0$ by $\sinh z\ge z$ for $z\ge0$. Multiply $L-zL'$ by $z\sinh^2 z$ to get $z\sinh z\cosh z+z^2-2\sinh^2 z$. Its quadratic coefficient vanishes and the coefficient of $z^{2k}$ for $k\ge2$ is $2^{2k-2}(2k-4)/(2k)!$. Also
$$
0\le\partial_t[tL(rt)]=\coth z-z/\sinh^2z\le1,\quad z=rt ,
$$
by $\sinh z\cosh z\ge z$ and $e^{-z}\sinh z\le z$. Thus the score $a+\phi_t'$ ranges over an interval of length at most $1+|x|/r$ on a cell.

Twice differentiating the log integral adds its posterior mean of $\phi_t''$ and the posterior variance of the score, with weights proportional to $e^{ax}J(rt)\,\kappa(dw)$ restricted to the cell. A variable $Y$ in $[0,d]$ satisfies $\mathbb E Y^2\le d\mathbb E Y$, hence $\operatorname{Var}Y\le d^2/4$. Apply this to the score scaled by $r$ and shifted to start at zero. Since $(r+|x|)^2\le2$,
$$
V_j''=(-\log m_j)''\ge\frac{1+x^2}{r^4}-\frac{(r+|x|)^2}{4r^2}
\ge\frac{1+3x^2}{2r^4}.
$$

For completeness put $v(x)=m_j(x)^{-1}\int_{-1}^x(h-\bar h_j)m_j\,dy$. It vanishes linearly at both ends since $m_j$ is $r$ times a smooth strictly positive factor and $h$ is smooth up to the ends. Integrating $(v'-V_j'v)^2m_j$ by parts gives
$$
\operatorname{Var}_{m_j}h=\int[(v')^2+V_j''v^2]m_j\,dx=-\int h'v m_j\,dx.
$$
Cauchy–Schwarz gives $\operatorname{Var}_{m_j}h\le\int |h'|^2m_j/V_j''$. Sum with the probability weights. A larger cell works whenever its actual posterior variance gives the same curvature bound.

**Optional angular estimate.** Couple the two posterior mixing laws at the same $x$ in any way, using each law's own weights $e^{ax}J(rt)$. For paired transverse fields $b,b'$ the angular affinity is $J(r|b+b'|/2)/\sqrt{J(r|b|)J(r|b'|)}$. Its coupling average lower bounds the true angular affinity by pointwise Cauchy–Schwarz. Keep the exact term if the latent representation obscures cancellation.

## Limits

**CHECKED failure tests.** Opposite pure tilts $\pm c$ in a transverse coordinate $y$ give $P=Q$ but affinity $1/\int e^{cy}d\lambda\to0$ for spherical Haar measure $\lambda$. Dropping the angles fails. For normalized axial tilts $\mu_\pm\propto e^{\pm cx}$ take $p,q$ to be mixtures with weights $(1\pm\delta)/2$ interchanged, $0<\delta<1$. Here $m\propto r\cosh(cx)$ has curvature $1-c^2$ at zero, $h=\delta\tanh(cx)$, and the last term is at most $2\delta^2c^2/\int e^{cx}d\lambda\to0$. The angular term vanishes, yet $D\to1-\sqrt{1-\delta^2}$ by concentration at the two poles. The between-cell cost cannot be omitted. For a circle the projected Haar density is proportional to $1/r$, reversing the base curvature. The distinction is geometric and alone implies no mass gap.

CHECKED numerically as a cross-check. [Direct angular integration](../work/curvature.py) used the first two derivatives of the exponential integrand before the angular integral, with 4,096 Simpson panels. The scaled inequality held on all 312 grid cases for four-point mixtures on unit-square corners. Pooling opposite axial fields of magnitude three without splitting gave curvature $-8$ at zero ([output](../work/curvature.log)). These floating-point checks have no certified error enclosure.

[Lean algebra](../work/Checks.lean) checks the moment bound, curvature implication with the analytic inequalities supplied, and four-axis threshold arithmetic. The differentiation, integration, disintegration, transfer representation and limiting claims are hand arguments.

## Tried on

- Yang–Mills mass gap (2026-12-28) — CHECKED finite reduction. In a four-dimensional periodic Wilson box of sides at least three, fixing every other link leaves six incident plaquettes, each linear in the unit quaternion or its conjugate inside the real trace. This gives a tilt with $|w|\le6\beta$. Integrating unobserved links against the remaining positive weight gives precisely the mixtures above, including for an opposite-slice row and a prefix. Reveal paths obtained by deleting one edge per vertex-disjoint simple cycle on the slice. These form a forest. Its links have product Haar law in every row, since independent gauge changes at the slice vertices act transitively on forest assignments and leave the opposite slice untouched. Close those cycles one at a time. In tree coordinates each path has identity links, so a common rotation on that path conjugates its closing holonomy without disturbing any other revealed component. Thus both conditional angles are uniform at fixed scalar part, and the angular cost is exactly zero for this prefix. Choose the axis by tree transport in the original frame. Once paths share vertices this proof of independent conjugation can fail. ARGUED, open. Sum the nonnegative angular and between-cell lower bounds first. If they alone exceed $1/3002$ in prefix-weighted expectation on a rectangle, that sufficient budget fails. No control of the sum through refinement yet.
- Mixing of reversible spin chains (2026-12-28) — ARGUED. Use a positive symmetric time kernel on vector spins. Check for a persistent sign of the field before trying to upgrade local derivative estimates to a global time bound.
