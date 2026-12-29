---
name: Congruence-covariant positive mean under two-sided spectral tightness
does: Balances positive forms using bounded resolvents even when the forms have no integrable uniform bound.
use_when: A cocycle and its inverse have uniformly small spectral tails and a single invariant form is needed.
kind: comparison
field: Operator algebras
status: proved
checked: Codex checked Schur complement signs, support cost, the relative spectral inequality and covariance.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Virtual-compact-specialness-of-hyperbolic-one-relator-groups-September-25-2026/paper.pdf §7.1–7.2, spectral projection comparison and affiliated positive mean
found: 2026-12-28
---

## Statement

**PROVED.** Work in a finite von Neumann algebra with faithful normal finite trace $\tau$. Positive units are positive densely defined affiliated operators of full support, inverse possibly unbounded. Let $X_n$ be such units, $n\in\mathbb Z$, with
$\sup_n\tau(1_{(K,\infty)}(X_n^{\pm1}))\to0$ for both signs as $K\to\infty$. Fix a positive shift-invariant mean on bounded sequences, extended to bounded operator sequences by pairing with the predual. Write it as $M$. There is a unique positive unit $P$ solving
\[
 M_n F(P,X_n)=I/2,\qquad
 F(P,X)=P^{1/2}(P+X)^{-1}P^{1/2}.
\]
Under $X_n\mapsto CX_n C^*$ for one affiliated invertible $C$, the answer becomes $CPC^*$. This includes isomorphisms between corners with compatible traces. Thus if $X_{n+1}=B\alpha(X_n)B^*$ for a trace-preserving normal automorphism and fixed invertible $B$, then $P=B\alpha(P)B^*$ and $P^{-1/2}B\alpha(P)^{1/2}$ is unitary.

## Why it works

**PROVED.** Clip inputs to $[R^{-1},R]$ and iterate $P\mapsto2M_n(P^{-1}+X_{n,R}^{-1})^{-1}$ down from $RI$. The interval is preserved, and the parallel sum $X-X(P+X)^{-1}X$ is uniformly trace-norm Lipschitz in $P$ there. The limit $P_R$ solves the clipped equation. This avoids exchanging a nonnormal mean with a monotone limit.

**CHECKED comparison.** For $p=1_{(t,\infty)}(T)$,
$\tau(pF(T,X))\ge\tau(pF(tI,X))$, reversed for $p=1_{(0,t)}(T)$. Split $T=A\oplus B$ along $p$. The left trace equals $\tau(A(A+K_B)^{-1})$ where
$K_B=X_{11}-X_{12}(B+X_{22})^{-1}X_{21}$. In the high case $K_B\le K_{tI}$ while $A\ge tp$. The trace increases in $A$ by subtracting the complementary $K$ term from $\tau(p)$ and decreases in $K$ by inverse order. Clip and pass in measure for unbounded inputs. Consequently the upper tail of $P_R$ at $t$ costs at most $2\sup_n\|I-F(tI,X_{n,R})\|_1$, with the analogous low tail bounded by $2\sup_n\|F(tI,X_{n,R})\|_1$. Both families of tails vanish uniformly.

Removing clipping changes each resolvent on a support of trace at most the clipped tail trace by the resolvent identity and polar decomposition. Write $E_P=M_nF(P,X_n)-I/2$. Thus $\|E_{P_R}\|_1\to0$. Congruence acts on $F$ by the **same** unitary $(CPC^*)^{-1/2}CP^{1/2}$ for all inputs. With $T=P^{-1/2}QP^{-1/2}$, $X'_n=P^{-1/2}X_nP^{-1/2}$, use the high comparison at $1+d$ and subtract the identity comparison. For $d>0$ and $0<a<b$,
\[
 \tau(1_{(1+d,\infty)}(T))\le
 \sup_n\tau(1_{\mathbb R\setminus[a,b]}(X'_n))
 +\frac{\|E_P\|_1+\|E_Q\|_1}
 {\min_{a\le x\le b}dx/((1+d+x)(1+x))}.
\]
Indeed $\tau(pq)\ge\tau(p)-\tau(1-q)$ for projections, without commutation. For $0<d<1$ replace the high cut by the low cut at $1-d$ and use $1-d+x$ in the denominator of the scalar function. First choose a tight interval, then small errors.

**CITED** measurable-operator calculus gives tightness of products via $\mu_{s+t}(AB)\le\mu_s(A)\mu_t(B)$ for generalized singular values. Hence the comparison makes both $P_R$ and $P_R^{-1}$ Cauchy in measure. Completeness and multiplication give inverse limits. Uniform convergence of the bounded resolvents in trace norm gives the equation. Zero errors give uniqueness.

## Limits

Two-sided tightness matters. For scalar $X_n=2^{|n|}$ every fixed finite $P$ has mean resolvent zero. Tightness alone does not give compactness. The mean is fixed throughout and uniqueness refers to that mean. I did not reprove the completeness theorem.

## Tried on

- **ARGUED · Yang–Mills (2026-12-28), indirect use.** Fit a common reference covariance to conditional boundary noise via the finite weighted equation. Reject a trace-tightness argument alone by a single large eigenvalue lost under normalized traces. The [Gaussian comparison](resolvent-affinity.md) uses the unnormalized sum of squared resolvent deviations.
- **PROVED · Semilinear support (2026-12-28), worked.** The corner version unitarizes the quotient by a column kernel in the [localization argument](periodic-cosets.md).
