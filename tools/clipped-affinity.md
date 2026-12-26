---
name: Clipping conditional Hellinger costs along a filtration
does: Compare the discrepancy of two joint laws to a bounded sum of conditional discrepancies averaged under just one law.
use_when: The log likelihood has rare large values, the joint sample is accessible and the coordinates can be exposed in a useful order.
kind: local-to-global
field: Probability and transfer operators
status: conditional
checked: CHECKED here by hand for finite sequences, in Lean for the potential identities and scalar bounds. The cutoff application remains conditional.
source: Derived here after testing [Family 271, §5, strip curvature](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/The-spherical-magnetization-law-for-the-three-dimensional-quantum-Heisenberg-ferromagnet-October-5-2026/spherical-magnetization.pdf). [Failed variance test](../coverage/openai.md). The paper does not state this lemma.
found: 2026-12-22
---

## Statement

CHECKED here. Take two laws with strictly positive densities $p,q$ relative to a common product of probability measures on a finite sequence of standard Borel spaces. Write $p_j,q_j$ for the **conditional** densities of coordinate $j$ given the same prefix of length $j-1$. Define
\[
 h_j=\int(\sqrt{p_j}-\sqrt{q_j})^2,\quad
 W=E_p\min\left(1,\sum_j h_j\right),\qquad
 H=\int(\sqrt p-\sqrt q)^2 .
\]
Each $h_j$ integrates only the next coordinate. There is no factor of $1/2$ in these distances. Then
\[
 \boxed{\quad 8W\le 21H,\qquad 8H\le63W .\quad}
\]
The sum is capped on each sample path **before** taking the mean. The number and sizes of the blocks are unrestricted. The constants are bounds, with no claim of optimality or priority.

## Why it works

CHECKED by hand. At a prefix let $\ell$ be the square root of its marginal density ratio $q/p$, $d=(1-\ell)^2$, $t$ the accumulated sum capped at one. Initially $(\ell,d,t)=(1,0,0)$. For the next increment $h$, put $k=\min(h,1-t)$. Conditional expectations under $p$ satisfy
\[
 E\ell'=\ell(1-h/2),\quad E(\ell')^2=\ell^2,\quad
 Ed'=d+\ell h,\quad t'=t+k .
\]
These follow by multiplying $\ell$ by $\sqrt{q_j/p_j}$. In particular $H=E_p d_{\rm end}$. The exact telescope $H=\sum E_p[\ell h]$ still involves the prefix ratios. Two potentials remove them.

1. $V=(12+9t)d-8t$ starts at zero. Its expected increment is
\[
 k(3\ell-1)^2+12\ell(h-k)+9(t+k)\ell h\ge0 .
\]
At the end $V\le21d-8t$, proving the first inequality.
2. Before saturation put $U=(60-20t)d-105t$. At $t=1$ switch to $U=24(d+2\ell)-189$. It starts at zero. The old value minus the expected new one is
\[
 \begin{cases}
 h[5(2\ell-5)^2+20(t+h)\ell], & t+h<1,\\
 4(2\ell-5)^2+(1-t)(20d+105), & t<1\le t+h,\\
 0,&t=1 .
 \end{cases}
\]
After saturation $d+2\ell=1+\ell^2$ is a martingale. Always $U\ge24d-189t$. Taking expectations gives $24H\le189W$.

[Lean certificates](../work/openai/b10/Clipping.lean) verify all three transitions, the lower potential, the endpoint polynomial identities, and the final arithmetic. The density disintegration, expectation rules and summation are hand arguments.

## Limits

CHECKED. Suppose the first coordinate is a common flag of probability $\epsilon\in(0,1)$. Off the flag all subsequent laws agree. On the flag take $n$ independent Bernoulli trials with different parameters in $(0,1)$ under the two laws, each costing $h>0$. Then $H=2\epsilon[1-(1-h/2)^n]$ and $W=\epsilon\min(1,nh)$. The uncapped average $\epsilon nh$ can grow without bound. Clipping that average afterwards also loses the small factor $\epsilon$.

Even a one-law expectation needs both conditional predictions at each sampled history. Independent one-coordinate marginals cannot replace conditionals. Reordering changes $W$ within the stated comparisons. Absolute continuity on all prefixes matters.

## Tried on

- Yang–Mills mass gap (2026-12-22) — ARGUED, open. Expose the first cut in one block, then a spanning tree of the second cut, then its remaining links. Test the clipped sum of conditional mean differences below. It can rule out the target at a particular size without any choice of trial vector field. Uniform upper control is missing.

### From cut dependence to the full trace

CHECKED here. For a positive symmetric Hilbert–Schmidt kernel $R$ with $\int R^2=1$, take $p(x,y)=R(x,y)^2$ pointwise, $r$ its common marginal, $q(x,y)=r(x)r(y)$, and $B=\operatorname{Tr}R^4$ with an operator power. Let $A=\int\sqrt{pq}$. The unit vector $\sqrt r$ has Rayleigh quotient $A$. If $\lambda$ is the operator norm, compactness and the pointwise nonnegative kernel give a nonnegative unit top eigenvector $u$ by taking absolute values in an extremal Rayleigh quotient. Thus
\[
 B\ge A^4,\qquad B\le\lambda^2,\qquad
 \sqrt{r(x)}=\|R(x,\cdot)\|_2\ge\lambda u(x),\qquad A\ge\lambda^3 .
\]
The last inequality follows by replacing both copies of $\sqrt r$ by their pointwise lower bounds in the nonnegative integral. Consequently
\[
 1-B\le 4(1-A)=2H,\qquad
 H\le2(1-\lambda^3)\le3(1-\lambda^2)\le3(1-B).
\]
In particular $\frac8{63}W\le 1-B\le\frac{63}4W$. This includes all modes and multiplicities.

Take the four normalized half-slab kernels from the [rectangular decomposition](../coverage/openai.md) at even $D$. With $w_i=2^{3-i}$ define $S=\sum_i w_i W_i$, $D_*=\sum_i w_i(1-B_i)$, $\Delta=16\log Z(D)-\log Z(2D)=-\sum_i w_i\log B_i$. Then
\[
 \boxed{\ S\le4/6363\ \Longrightarrow\ \Delta\le1/100
       \ \Longrightarrow\ S\le63/800\ } .
\]
Indeed $D_*\le(63/4)S\le1/101$ in the first case and $\Delta\le D_* /(1-D_*)$. Conversely $S\le(63/8)D_*\le(63/8)\Delta$. These two thresholds leave an undecided interval. The scalar implications are in the [kernel check](../work/openai/b10/Clipping.lean).

### A link test under the Wilson law

CHECKED here at finite size. The first block $x$ costs zero because its marginal agrees. Given $x$, gauge transformations of vertices of row $y$ act independently of $x$. On any forest of $y$ links they act transitively, with unique invariant probability equal to product Haar. Expose a spanning tree first. Its cost is exactly zero under both laws. For the rest, $p_j$ predicts a link given $x$ and the preceding $y$ links, while $q_j$ predicts it from the preceding $y$ links alone. Both can be read from the same two-cut law by conditioning on different information.

For any prefix-dependent observable $g_j$ of the next link with Euclidean norm at most one, set
\[
 l_j=\tfrac14\|E_{p_j}g_j-E_{q_j}g_j\|^2\le h_j .
\]
Factor the density difference into a sum and difference of square roots and use Cauchy–Schwarz. A unit quaternion itself is allowed. To isolate a noncommuting contribution, use the [three-loop determinant](midpoint-flux.md#a-wilson-test-using-three-loops) at the last unrevealed link of a triple. The other links must already be available. Use one test per step or a joint observable of norm at most one. If replacing $h_j$ by $l_j$ gives a weighted clipped total above $63/800$, the Wilson inequality fails **on those boxes**. A small result gives no upper bound.

For an upper test, write the single-link Wilson conditional density given **all** the other links as
\[
 \rho_a(z)=e^{a\cdot z}/F(a),\qquad
 F(a)=\int_{S^3}e^{a\cdot z}\,dz
\]
with normalized Haar measure. Here $z$ is the unit quaternion of the link and $a$ includes the coupling and all oriented staples. Each plaquette containing this link is linear in $z$ since it traverses the link once. The two prefix laws are mixtures of these densities, with mixing laws the posterior distributions of the surrounding staples given the respective prefixes, integrating out the current link. These posteriors include its normalizer $F$.

For any coupling $\pi$ of the two mixing laws, use
\[
 h_j\le u_j= E_\pi\!\left[2-\frac{2 F((a+b)/2)}{\sqrt{F(a)F(b)}}\right].
\]
Pointwise Cauchy–Schwarz bounds the mixture affinity below by the mean component affinity. **Use the exact expression first.** For a simpler sufficient bound put $\tau=\operatorname{dist}(0,[a,b])$. The integrand is at most
\[
 \min\left(2,\frac{\|a-b\|^2}{4\max(4,\tau)}\right).
\]
To verify this, the derivative of $\sqrt{\rho_a}$ in direction $w$ has squared $L^2$ norm $w^\mathsf{T}(\nabla^2\log F)w/4$. By rotational symmetry write $F=F(r)$ with $r=|a|$. The identity $\Delta_a F=F$ gives $F''+3F'/r=F$. Set $g=(\log F)'/r$. Then $rg'=1-4g-r^2g^2$. The series at zero gives $g=1/4-r^2/96+O(r^4)$. At any positive zero of $g'$, $g''=-2g^2<0$, precluding a first such zero from below. Thus the radial and tangential eigenvalues $g+rg',g$ are at most $g\le\min(1/4,1/r)$ since $(\log F)'\le1$. Integrate the square-root derivative along the segment and square. This curvature calculation is by hand.

Replacing $h_j$ by $u_j$ gives a sufficient test at $4/6363$. A large value for a particular coupling only rejects that upper estimate. ARGUED. The open input is a coupling of the posterior staple laws that keeps the whole clipped cost small on a fixed physical box as the mesh shrinks. The filtration bound by itself is group independent. The determinant test vanishes on commuting holonomies and cannot certify the other channels.
