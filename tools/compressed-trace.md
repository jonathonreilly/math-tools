---
name: Thermal trace bound from a compressed gap
does: Convert a relative gap after projection and a discarded periodic probability into a bound on the full excited trace.
use_when: Large exceptional sets in worst-case estimates are rare under a periodic measure and a short-time trace ratio is available.
kind: decay-and-gaps
field: Spectral theory and statistical mechanics
status: conditional
checked: Codex derived the operator and kernel arguments by hand. Lean 4.37.1 checked the finite spectral inequalities and scalar contact bounds. Neither paper states this synthesis.
source: Inspiration only, Hexagon 2612.05918v1 [Proposition 11.1, pp. 14–15](https://hexagonmath.org/pdf/2612.05918v1#page=15) and 2612.05921v1 [Appendix G, Lemma 3, pp. 33–34](https://hexagonmath.org/pdf/2612.05921v1#page=33)
found: 2026-12-22
---

## Statement

**CHECKED, conditional application.** This derivation combines the idea of keeping an expanding subset with charging a projection by its discarded spectral weight. No priority claim.

Let $A\ne0$ be a positive semidefinite trace-class operator on a separable Hilbert space, $P$ an orthogonal projection, $Q=I-P$, $m=n+1$ a positive integer. Count eigenvalues with multiplicities, padding by zeros. For $0\le q<r<1$ suppose
$$\lambda_2(PAP)\le q\|A\|.$$
It suffices to use $q\|PAP\|$ on the right. Set
$$B=\frac{(\mathrm{Tr}\,A)^2}{\mathrm{Tr}\,A^2},\quad
p=\frac{\mathrm{Tr}(QA^m)}{\mathrm{Tr}\,A^m},\quad
\delta=1-q/r,\qquad M_j=\frac{\mathrm{Tr}\,A^j}{\|A\|^j}-1.$$
No simple top eigenvalue is assumed. For $q>0$ the following test works for **any** target $\varepsilon>0$.
$$r^{m-1}(B-1)\le\varepsilon,\qquad
p\le\delta\,\frac{\varepsilon}{1+\varepsilon}
\quad\Longrightarrow\quad M_m\le\varepsilon.$$
In particular it suffices that $3000r^{m-1}(B-1)\le1$ and $3001p\le\delta$. When $q=0$, raise it slightly before applying this test, or use the first bound below.

**CHECKED alternative input for $q$.** Suppose $A$ has a continuous strictly positive real symmetric kernel on a compact space with full-support probability measure $dx$. Write $K=A/\|A\|$, $d(x)=K(x,x)$ and $S=\mathrm{Tr}\,K$. Assume $K(x,y)\le\sqrt{d(x)d(y)}$ and the diagonal trace formula $\mathrm{Tr}(1_E K)=\int_E d(x)\,dx$ for measurable $E$. Let $P$ multiply by $1_U$, $U$ measurable of positive measure. The probability measures
$$\mu(E)=\frac{\int_E d(x)\,dx}{S},\qquad
\nu(E,F)=\frac{\int_{E\times F}K(x,y)^2\,dx\,dy}{\mathrm{Tr}\,K^2}$$
are computable with $A$ itself. Suppose $B\le b$ and every disjoint measurable $E,F\subset U$ of $\mu$-mass at least $1/(4b)$ each has $\nu(E,F)\ge h$, $0<h\le1$. Then one can take $q=1-h/(8b)$. These are periodic one-block and two-block laws. The marginals of $\nu$ can differ from $\mu$.

## Why it works

Normalize $K=A/\|A\|$. Write $x_i$ for eigenvalues with unit eigenvectors $v_i$, starting at $x_0=1$. The positive nonzero spectra of $K^{1/2}PK^{1/2}$ and $PKP$ agree by factoring as $X^*X,XX^*$. Thus the first operator is at most $qI+(1-q)R$ for a projection $R$ of rank at most one. Set $c_i=\|Qv_i\|^2$, $z_i=\|Rv_i\|^2$. Then
$$x_i(1-c_i)\le q+(1-q)z_i,\qquad \sum_i z_i\le1.$$
The top inequality pays for **all** remaining overlaps since $(1-q)\sum_{i>0}z_i\le c_0$. This avoids selecting an approximate vacuum.

**First bound.** For $x_i\le r$, use $x_i^m\le r^{m-1}x_i$. For $x_i>r$, use $q\le(1-\delta)x_i$, multiply the diagonal inequality by $x_i^{m-1}$ and bound that factor by one on the overlap term. Summing over $i>0$ gives $\delta M_m\le\delta r^{m-1}M_1+\sum_{i\ge0}c_ix_i^m$. Pass from partial sums by nonnegativity. Now $\mathrm{Tr}\,K^2\le\mathrm{Tr}\,K$ implies $1+M_1\le B$. The last sum is exactly $p(1+M_m)$.

**Sharper test.** Put $w=1-\delta=q/r>0$. For $0\le x\le1$ the tangent inequality for the power $n=m-1$ gives
$$x^m\le r^n x+n x^n(x-r).$$
It also holds at $n=0$. Multiply by $w$ and use $w(x-r)=x-q-\delta x$. The diagonal bound controls $x_i^n(x_i-q)$ by $c_i x_i^m+(1-q)z_i$. Summing with the top overlap payment yields
$$w(M_m-r^n M_1)\le n\big[p(1+M_m)-\delta M_m\big].$$
All sums converge absolutely by the displayed bounds. If $M_m>\varepsilon$, the left side is strictly positive while the right side is nonpositive. This avoids splitting the error allowance in half.

**CHECKED example.** Let $K=\mathrm{diag}(1,1/4,1/10)$ and retain the span of $(200,0,1),(0,1,0)$. Although $P$ and $K$ do not commute, the two compressed eigenvalues are $(40000+1/10)/40001$ and $1/4$. For $m=7$, put $q=1/4$, $r=11/40$, so $\delta=1/11$. Here $B=(1+1/4+1/10)^2/(1+1/16+1/100)$ and
$$p=\frac{1+40000\cdot10^{-7}}{40001(1+4^{-7}+10^{-7})}.$$
Both sharp tests pass. Allocating half the tolerance to each term in the first bound via $6000r^6(B-1)\le1$ and $6002p\le\delta$ fails both tests at this $r$. Directly, $M_7=4^{-7}+10^{-7}<1/3000$. [Example.lean](../work/2026-12-22/b11/Example.lean) checks these rational comparisons.

**Deriving the alternative input.** If the compressed second eigenvalue $x$ of $K$ is below $9/16$ the claim follows from $q\ge7/8$. Otherwise choose a real second eigenfunction on $U$. Strict positivity forces a simple positive top eigenfunction by the Rayleigh quotient of the absolute value, so the second changes sign. Write it as $u f-v g$ with $u,v>0$ and disjoint nonnegative unit vectors $f,g$. Put $a=\langle f,Kf\rangle$, $a'=\langle g,Kg\rangle$, $c=\langle f,Kg\rangle$. Then
$$(a-x)u=cv,\quad (a'-x)v=cu,\quad a+a'+2c\le2.$$
Thus $a,a'\ge x$ and $x+2c\le1$ since $u/v+v/u\ge2$.

On $E=\{y\in U:f(y)\ge\sqrt{d(y)}/(4\sqrt S)\}$ the retained vector satisfies
$$\tfrac12\le\sqrt a-\tfrac14\le\|K^{1/2}1_E f\|
\le\sqrt{\int_E d(y)\,dy}.$$
The removed norm is at most $1/4$. The last step uses the kernel bound and Cauchy–Schwarz. Hence $\mu(E)\ge1/(4S)\ge1/(4b)$. The set $F$ for $g$ is disjoint and has the same lower bound. Positivity then gives
$$16S c\ge\int_{E\times F}\sqrt{d(y)d(z)}K(y,z)\,dy\,dz
\ge\int_{E\times F}K(y,z)^2\,dy\,dz\ge h,$$
since $\mathrm{Tr}\,K^2\ge1$. This proves the stated $q$. Also $K^m\le K$, so if only short-time data are available, $p\le b\mu(U^c)$ suffices as a conservative substitute.

## Limits

The gap is for the compression of the actual positive operator. A gap of an auxiliary sampler needs a comparison theorem. Even equilibrium rarity can mislead. CHECKED on two states with stationary law $\pi=(1-s,s)$, $0<s<1$, let $K=(1-e)I+e\mathbf1\pi^T$ on $\ell^2(\pi)$, $0<e<1$. Keep only state one. The compressed second eigenvalue vanishes. Yet $M_m=(1-e)^m$ and $p=[s+(1-s)(1-e)^m]/[1+(1-e)^m]$ tend to $1$ and $1/2$ respectively at fixed $m$ as $e,s\to0$. The long periodic law sees the rare second mode.

CHECKED obstruction. For nonatomic $\mu$ take $k=\lfloor4b\mu(U)\rfloor\ge2$ disjoint pieces of mass $1/(4b)$. Their $k(k-1)$ ordered off-diagonal rectangles force $h\le1/[k(k-1)]$. With $r=1-h/(16b)$ the numerical test therefore fails whenever
$$3000(b-1)\left(1-\frac{1}{16b\,k(k-1)}\right)^{m-1}>1$$
if using $b$ for $B$. For example with $b=2$ and $\mu(U)=1$ we have $k=8$. CHECKED by exact integer powers, $3000\cdot1791^n\le1792^n$ first holds at $n=14344$, hence this choice needs at least 14345 blocks even at the maximal allowed contact. This rules out that calibration alone. A direct estimate of $q$ can be much stronger.

Local Lean checks in this scan cover [the first finite sum](../work/2026-12-22/b11/Tail.lean), [the sharper finite sum and numerical threshold](../work/2026-12-22/b11/Sharp.lean) and [the scalar contact implications](../work/2026-12-22/b11/Contact.lean). Operator factorization, infinite sums, measurable sets, the general $\varepsilon$ argument and logarithms were checked by hand.

## Tried on

- **Yang–Mills (2026-12-22)** ARGUED, open. For a rectangular positive transfer $T$ use $A=T^t$, $D=mt$ in lattice units. For a gauge-invariant multiplication projection the cost $p$ is one slice event under the periodic $D$-step measure. The short ratio $B$ uses time lengths $t,2t$ on the **same** spatial box. Use all four shapes described in coverage. With the contact hypothesis and $r=1-h/(16b)$, it suffices to have $3000r^{m-1}(b-1)\le1$ and $3001p\le h/(16b)$ since $\delta=h/(16br)$. Run the packing test first. None of these uniform inputs has been established here for weak-coupling SU(2).
