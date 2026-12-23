---
name: Purity from a random sign at opposite slices
does: Bound a doubled-period trace defect by one averaged sign covariance and a shorter trace.
use_when: A positive square root of a transfer kernel is available and worst boundary conditioning costs too much.
kind: decay-and-gaps
field: Transfer operators and quantum information
status: conditional
checked: Codex derived this variant by hand. Lean 4.37.1 checked the expectation inequality and numerical thresholds under stated moment assumptions
source: https://hexagonmath.org/2612.05888v1 §2.2 for the directional idea, https://hexagonmath.org/2612.05871v1 §5.1 for conditioning. New application in coverage.md and work/Checks.lean
found: 2026-12-22
---

## Statement

CHECKED derivation inspired by the two papers. This statement is my application. Let $A$ be a real symmetric nonnegative kernel on a standard probability space $(X,\mu)$, Hilbert–Schmidt, $M=A^2$ by operator composition, $\|M\|_{HS}=1$. Use $M(x,x)=\int A(x,z)^2\,d\mu(z)$, assume $r(x)=\int M(x,y)^2d\mu(y)>0$ a.e., and write $r$ also for the probability $r\,d\mu$. Let $p$ have density $M(x,y)^2$ against $\mu^2$. Define
\[
 L=\mathrm{Tr}\,M,\quad P=\mathrm{Tr}\,M^4,\quad
 F_x=A(x,\cdot)/\sqrt{M(x,x)},\quad R(x,y)=\langle F_x,F_y\rangle .
\]
With $Q=E_p R-E_{r\otimes r}R$ and an isonormal real Gaussian process $G$ on $L^2(\mu)$ set
\[
 C=E_G\,\mathrm{Cov}_{p}(\mathrm{sign}\,G(F_X),\mathrm{sign}\,G(F_Y)).
\]
Use the same Gaussian sample on both sides, independent of the pair, and integrate the covariance conditional on the sample. Then
\[
 0\le Q\le\pi C/2,\qquad (1-P)^2\le 8LQ\le4\pi L C .
\]
The Hilbert-valued version $Q$ is sharper. For the Gaussian definition on an infinite-dimensional space use a countable orthonormal expansion with independent standard normals, converging in mean square under the marginal and Gaussian laws. Related library tools are `binary-sphere` for random signs and `label-purity`, `label-recovery` for midpoint reconstruction.

CHECKED second option. For $\widetilde F_x=A(x,\cdot)/\sqrt{r(x)}$, define $\widetilde Q$ by the same difference of inner-product means as $Q$, using these longer vectors. Then $1-P\le 2\widetilde Q$. Their mean squared norm is $L$.

CHECKED trimmed option. Pick any measurable set $H$ of retained rows with $r(H^c)=\tau$. Replace $\widetilde F$ by $\mathbf1_H\widetilde F$ and call the resulting difference $Q_H$. Then
\[
  1-P\le2(Q_H+4\tau).
\]
For example, on $H=\{\|\widetilde F_x\|^2\le t\}$ the retained squared norms are bounded by $t$ and $\tau\le L/t$. A sharper estimate of the actual tail can avoid a large $L$.

## Why it works

CHECKED. Under $p$ the endpoints are conditionally iid given two guards $u,v$ with joint four-variable density $A(x,u)A(y,u)A(x,v)A(y,v)$. Thus $Q$ is the mean squared change of the conditional mean of $F_X$ from its mean. The same positivity holds for every tensor power of $F$. A planar Gaussian angle calculation gives sign correlation $(2/\pi)\arcsin R$. Each higher odd power has a positive series coefficient, giving the comparison by absolute convergence.

Use $E$ for independent $r$ endpoints. Write $k=M(x,y)/\sqrt{r(x)r(y)}$, $w(x)=M(x,x)/r(x)$, $g=\sqrt{w(x)w(y)}$, $s=1/g$. Then $k\ge0$, $E k^2=1$, $E g^2=L^2$, $R=ks$, and $E[(k^2-1)s]\ge0$ by the guards applied to $w^{-1/2}\le1$. The last bound on the function follows from $M^2\le M$ on the diagonal, or $\|A\|_{\rm op}\le1$ applied to each row of $A$. Hence
\[
 E[(k^2-1)(k-1)s]\le Q,\qquad E[(k+1)g]\le2L .
\]
For all real $a,b$, the expression
\[
 a^2(k^2-1)(k-1)s+b^2(k+1)g-2ab(k-1)^2
 =s\{[a(k-1)+bg]^2+k[a(k-1)-bg]^2\}
\]
is nonnegative. With $d=E(k-1)^2$, use $a=2L,b=d$ to get $d^2\le2LQ$. Finally $c(x,y)=E_{z\sim r}k(x,z)k(y,z)$ has $E c^2=P$ by the four-cycle integral and $E c\ge(E k)^2$. Thus $1-P\le1-(E k)^4\le2d$.

CHECKED. In the second option the inner product is $k$ itself. Since $E(k^2-1)=0$,
\[
 \widetilde Q=E[(k^2-1)k]=E[(k-1)^2(k+1)]\ge d .
\]
This expectation is finite by Cauchy–Schwarz under $p$ using the two marginal second moments. Equivalently, $\widetilde Q$ is the variance of the conditional mean of $\widetilde F$ given the guards.

For trimming let $m=\mathbf1_H(x)\mathbf1_H(y)$. The guards give $E[(k^2-1)m]\ge0$. Hence $E[(k-1)^2m]\le Q_H$. On the omitted part use $(k-1)^2\le k^2+1$. Under each of $p,r\otimes r$ the probability of losing either endpoint is at most $2\tau$. This proves the third option. **trimmedRows** in the same Lean file checks the combination given these covariance and tail premises.

CHECKED in [Lean](../work/2026-12-22/b10/Checks.lean). **returnDirection** and **weightedRows** take normalized positive linear expectations and moment identities as hypotheses. The former also uses $P\le1$. The formal functionals act on all functions, directly applicable to finite spaces. The displayed integral proofs for general spaces, the kernel construction and the Gaussian comparison are hand arguments. In the continuous strictly positive case on a compact metric space one can also discretize the base measure by finite partitions of vanishing mesh, renormalize each finite kernel and pass to the limit by uniform continuity and a positive lower bound at each fixed cutoff.

## Limits

CHECKED negative control. Take $m\ge2$ independent uniform bits in $\{-1,1\}$ and $\epsilon=m^{-1/2}$. Use the tensor product of kernels $(1+\epsilon xy)/\sqrt{1+\epsilon^2}$ for $M$. A symmetric positive square root has one-bit kernel $(1+\sqrt\epsilon xy)/(1+\epsilon^2)^{1/4}$, strictly positive entrywise. Here $r=1$, $L=((1+\epsilon)/\sqrt{1+\epsilon^2})^m$ diverges, and the two one-bit eigenvalues give
\[
 P=\left(\frac{1+\epsilon^4}{(1+\epsilon^2)^2}\right)^m\to e^{-2}.
\]
Yet $R=M/L$. Since $(2/\pi)\arcsin R\le R$ on $[0,1]$,
\[
 0\le C\le E_p R=
 \left(\frac{1+3\epsilon^2}{(1+\epsilon^2)(1+\epsilon)}\right)^m\to0 .
\]
Thus a vanishing averaged covariance alone cannot certify purity. Here $LQ=E M^3-E M\to e^{3/2}-e^{-1/2}$ with entrywise powers under $E$.

CHECKED converse failure for the second option. On $m+1$ atoms take diagonal $M$ with eigenvalues $\sqrt{p_i}$, where $p_0=1-1/m$ and $p_i=1/m^2$ otherwise. Use the nonnegative diagonal square root. Then $L\to2$, $P=\sum p_i^2\to1$ and $Q=1-P$, yet $\widetilde Q=\sum_i(\sqrt{p_i}-p_i^{3/2})\to1$. The longer vectors amplify rare rows. Keeping just row zero gives $\tau=1/m$ and $Q_H=\sqrt{p_0}(1-p_0)$, so the trimmed test recovers convergence.

## Tried on

- Yang–Mills (2026-12-22). ARGUED · Open. At periods divisible by four use the quarter transfer for $A$. For each of the four rectangular doublings either $18024008\,LQ\le1$ or $3002\,\widetilde Q\le1$ suffices, by the exact weights $8,4,2,1$. Test the trace bound at the half side and the tail of the squared row lengths before choosing. The comparison is group-blind and the Wilson variance bound is missing.
