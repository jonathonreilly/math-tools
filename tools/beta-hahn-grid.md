---
name: Beta averaging as a controlled Hahn surrogate for Jacobi sampling
does: Replace continuous polynomial averages and fine equispaced samples by Hahn columns with an explicit operator error.
use_when: A beta weight may be singular at either endpoint and all low degrees must be approximated simultaneously.
kind: comparison
field: Orthogonal polynomial transforms
status: proved
checked: Codex rederived the multipliers by conditioning in both directions and checked the error combination.
source: https://arxiv.org/pdf/2612.37284 §§4.1–4.2, Lemma 4.1 to Proposition 4.4, (28)–(35), and Appendix C.3, PDF pp. 33–36, 76–77
found: 2026-12-29
---

## Statement

PROVED using a CITED beta–binomial identity. Let $Y\sim{\rm Beta}(a+1,b+1)$ with density $w$, $a,b>-1$, and $X|Y\sim{\rm Bin}(L,Y)$, $q_j=\Pr(X=j)$. Let $p_n,Q_n$ be orthonormal polynomials of degrees $n$ for the two laws respectively, positive at zero. For $1\le N\le L+1$, $L\ge1$, take columns $0\le n<N$ of $U_{jn}=\sqrt{q_j}Q_n(j)$. Then
\[
 K_{jn}=\sqrt{q_j}\mathbb E[p_n(Y)\mid X=j]=U_{jn}\sigma_n,\qquad
 \sigma_n^2=\prod_{r=0}^{n-1}\frac{L-r}{L+a+b+2+r},\quad
 \|K-U\|_{\rm op}\le (N-1)(N+a+b)/L .
\]

For $A\ge\max(1/2,a,b)$, $0<\delta\le\min(1/2,1+a,1+b)$, set $S=(N+2A+4)^2/\delta$. Suppose $M=L+1$ is a power of two with $\sqrt M\ge216S/\epsilon$, $0<\epsilon<1/10$. For $0<x\le1/2$ take the unique offset $s(x)\in(0,1/2)$ satisfying $M^{-1}\sum_{j=0}^{M-1}((j+s(x))/M)^{x-1}=1/x$. Interpolate linearly to $s(1)=1/2$ and keep it constant thereafter. Let $d=L+s(a+1)+s(b+1)$, $t_j=(j+s(a+1))/d$, $D_{jj}=\sqrt{w(t_j)/(dq_j)}$. Then
\[
 \|(\sqrt{w(t_j)/d}\,p_n(t_j))_{jn}-DU\|_{\rm op}\le24S/\sqrt M .
\]

## Why it works

CHECKED. Both conditional expectation maps preserve polynomial degree and are adjoints, so each maps the orthogonal degree line to its counterpart. On monic polynomials the forward and reverse leading factors are $1/(L+a+b+2)^{\overline n}$ by beta conditioning and $L^{\underline n}$ by binomial moments. Their product gives $\sigma_n^2$. Signs match by leading signs. Bound $1-\sigma_n$ by the sum of factor deficits for $\sigma_n^2$. For the grid, combine $\|D\|<1.57$ and a $20S/\sqrt M$ sampling error. The latter follows by conditional Jensen on $f(t_X)-f(Y)$ for a unit polynomial, then Taylor expansion with conditional binomial moments and the paper's derivative bound $\|f^{(k)}\|_w\le(3S)^k\|f\|_w$. Calibrating the first-cell power avoids losing the endpoint mass.

## Limits

The diagonal correction need not be unitary. Pointwise quadrature and the averaged map are different targets. I checked the multiplier proof and final norm estimates, not every endpoint gamma inequality or circuit error.

## Tried on

- Yang–Mills (2026-12-29) · ARGUED. Worked as a local identity. With $a=b=1/2$ these squared multipliers are exactly the central convolution multipliers of normalized powers of $(1+\operatorname{tr}g/2)/2$ on SU(2). See [the one-cut test](bernstein-seam.md). A fixed degree cap fails when relevant spins grow with the cutoff.
