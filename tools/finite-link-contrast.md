---
name: A finite harmonic test for conditional Hellinger loss
does: Approximate a bounded likelihood contrast from a finite list of spherical moments with uniform additive error.
use_when: Conditional laws are mixtures of spherical tilts and their densities can be exponentially small at different points.
kind: comparison
field: Harmonic analysis and statistical mechanics
status: claimed
checked: Codex derived the projection and angular cell estimates by hand. Lean verifies the rational error and cost implications. No conditional moments were assumed small.
source: https://hexagonmath.org/2612.06583v3 §5 for uniform padding and https://hexagonmath.org/2612.06694v1 §§3,6 for observation affinity and Fourier testing. New derivation using LIBRARY slice-affinity.md.
found: 2026-12-26
---

## Statement

CHECKED by hand. Let $p,q$ be probability densities on Haar $S^3$, each an arbitrary probability mixture of $e^{h\cdot u}/\int e^{h\cdot v}dv$ for real $|h|\le R$. Put $m=(p+q)/2$, $r=(p-q)/2$. For integer $l\ge0$ let $\Pi_l$ be the orthogonal projection onto spherical harmonics through degree $l$. Define
$$
 \epsilon=(1+(l+1)^{3/2})e^{2R}2^{-l-1},\qquad
 J_l=\int\frac{(\Pi_l r)^2}{\Pi_l m+\epsilon}\,du .
$$
From at most $\sum_{j=1}^{l+1} j^2$ real moments per law one gets
$$
 \frac12(J_l-4\epsilon)\ \le\ 1-\int\sqrt{pq}\ \le\ J_l+4\epsilon .
$$
The degree needed for total additive error at most $\eta$ over $N$ unit-weight tests is $O(1+R+\log(N/\eta))$ for $0<\eta<1$. One can choose the first integer $l$ with $4N\epsilon\le\eta$.

## Why it works

**CHECKED.** The degree-$l$ Taylor polynomial of the exponential, divided by the exact normalizer, misses a tilt by at most $e^{2R}2^{-l-1}$ uniformly. Double each argument in the tail for this bound and use Jensen for the denominator. Average over the prior. The projection reproduces restricted polynomials and has sup-to-sup norm at most the square root of the dimension by Cauchy–Schwarz and the constant projection diagonal. The dimension follows from counting homogeneous polynomials in four variables modulo multiples of the squared radius. Hence $m,r$ have sup errors at most $\epsilon$.

The pointwise pairs $(r,m)$ and $(\Pi_l r,\Pi_l m+\epsilon)$ both lie in $|u|\le v$, $v>0$, since $|\Pi_l r|\le m+\epsilon$ alone would be insufficient, but $\Pi_l p,\Pi_l q\ge-\epsilon$ separately. On this convex cone the partial derivatives of $u^2/v$ have absolute values at most two and one. The integrated error is at most $2\epsilon+2\epsilon$. Finally $m-\sqrt{m^2-r^2}=r^2/(m+\sqrt{m^2-r^2})$. No minimum-density loss is needed.

**CHECKED · Exact variant.** For a closer comparison compute $D_l=\int [v-\sqrt{v^2-u^2}]$ at the same projected pair. This is the affinity loss for the two positive approximants of mass $1+\epsilon$ in the unnormalized convention. The square root of this loss is the distance of the square roots divided by $\sqrt2$. Thus $|\sqrt{D_l}-\sqrt{1-\int\sqrt{pq}}|\le2\sqrt\epsilon$ by the triangle inequality and $\int|p-(\Pi_l p+\epsilon)|\le2\epsilon$, likewise for $q$. This version avoids a factor of two.

**CHECKED · Finite formula with no nonlinear quadrature.** Use the same moments, increasing $l$ until also $\epsilon\le e^{-2R}/9$. Put
$$
 d=(p+q)/2+\sqrt{pq},\qquad
 \widehat d=(\Pi_l p+\Pi_l q)/2+\sqrt{(\Pi_l p)(\Pi_l q)}.
$$
Partition the ordinary polar angles $\alpha,\theta\in[0,\pi]$, $\phi\in[0,2\pi]$ into equal subintervals in each coordinate so every width times $R$ is at most $1/27$. One interval suffices at $R=0$. Write $c_C$ for the point at the midpoint angles of cell $C$. Compute
$$
 F_l=\sum_C \frac{1}{\widehat d(c_C)}
                   \int_C (\Pi_l r)^2 \,du .
$$
Then for $H=1-\int\sqrt{pq}$,
$$
 \frac{64}{81}F_l-3\epsilon\ \le\ H\ \le\ \frac54 F_l+3\epsilon .
$$
The cell count is $O((1+R)^3)$. No new moments are used. The stronger degree requirement still gives $l=O(1+R+\log(N/\eta))$.

Indeed each tilt lies above $e^{-2R}$ and its ratio between two points at chordal distance $s$ lies between $e^{-Rs}$ and $e^{Rs}$. Mixtures preserve these inequalities. So does $d$ by monotonicity and homogeneity. Each angular derivative of the unit position has norm at most one. In one cell $Rs\le1/9$, hence the ratio is bounded above by $9/8$ and below by $8/9$. At its centre each projection has relative error at most $1/9$, giving the same relative accuracy for $d$. Combining these estimates for $u\in C$ gives
$$
 (64/81)d(u)\le\widehat d(c_C)\le (5/4)d(u).
$$
Also $|(\Pi_l r)^2-r^2|\le\epsilon(2|r|+\epsilon)\le3\epsilon d$. Divide by $d$ and use $H=\int r^2/d$. These are the scalar implications checked over rationals in [Cells.lean](../work/2026-12-25/b26/Cells.lean). The real inequalities follow by the same ordered-field calculation. For closer factors choose angular width times $R$ at most $\gamma/3$ and $\epsilon\le\gamma e^{-2R}$ for $0<\gamma<1$. The two factors become $(1-\gamma)^2$ and $(1+\gamma)/(1-\gamma)$.

For the numerator use $u=(\cos\alpha,\sin\alpha\cos\theta,\sin\alpha\sin\theta\cos\phi,\sin\alpha\sin\theta\sin\phi)$ and $du=\sin^2\alpha\sin\theta\,d\alpha\,d\theta\,d\phi/(2\pi^2)$. The square times the Jacobian is a finite trigonometric polynomial. For each integer frequency $k$ integrate over $[a,b]$ by $b-a$ at zero and $(e^{ikb}-e^{ika})/(ik)$ otherwise. The exponential endpoints are roots of unity. Thus the numerator needs only finite sums given the polynomial coefficients. As a normalization check take $p=1+t u_0,\ q=1-t u_0$ for small $t$. These arise from mixing at positive fixed radius with angular densities $1\pm s x_0$, since under the uniform prior the conditional mean of $x$ at $u$ is a positive constant times $u$. At any $l\ge1$ the projections are exact. Both the true loss and the cell formula start at $t^2/8$ since the second moment of $u_0$ is $1/4$.

## Limits

The cell formula removes the nonlinear integration in one link. A numerical proof still needs certified moment inputs and outward rounding. Small unweighted moments alone need not give a small sum over a large boundary. The two priors may depend on a long common prefix. Truncating the list of prefixes or replacing it by unconditional one-link laws has no justification.

## Tried on

- Yang–Mills mass gap (2026-12-26) — CHECKED reduction. In a finite four-dimensional $SU(2)$ Wilson torus with periods at least three, condition on a starting slice and an arbitrary revealed subset of the opposite spatial links. Given every other link, the next link has a linear tilt of length at most $R=6\beta$ from the six incident faces. Averaging back gives exactly the required mixture. Compare two starts at each shared prefix. With $N$ output links take $4N\epsilon\le10^{-5}$. This costs degree $O(\log D)$ on the logarithmic coupling trajectory. The [axial prefix](axial-prefix.md) covers the first observations. Alternatively use $F_l$ with both degree requirements. Its weighted sum on the unrevealed links at most $1/4000$ gives the same sufficient budget, since $(5/4)/4000=1/3200$ and $3N\epsilon\le10^{-5}$. The remaining weighted sum is open. Test one newly closed square first using its transported real part as a bounded observable. A conditional expectation difference $\Delta$ forces local loss at least $\Delta^2/8$ by factoring $p-q$ into the sum and difference of square roots. The prefix weight must still be applied.
- Identification of spherical mixtures (2026-12-26) — ARGUED. Test equality of the observed distributions before fitting their hidden fields. At unequal radii even the full observation law need not identify the original prior, as in [the two-exit construction](stopped-sphere-channel.md).
