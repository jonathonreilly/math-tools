---
name: Negative overlap under a linear Gaussian tilt
does: Control the mean negative part of the replica inner product uniformly in dimension and prior.
use_when: Two draws share a normalized random Gibbs law and cancellation costs only the negative part.
kind: bound
field: Probability and spin glasses
status: proved
checked: CHECKED by scan author by rederiving the square-root and entropy bounds and the lag doubling argument by hand.
source: https://arxiv.org/pdf/2612.40486v1 Lemma 2 p. 3 and §§IV–VI pp. 5–12, especially (59)–(61), (83)–(103)
found: 2026-12-26
---

## Statement

PROVED. Take a nonempty finite set, weights $\nu_i>0$, vectors $u_i\in\mathbb R^D$ of norm at most one and $h\sim N(0,V I_D)$ with $V\ge e^e$. Given $h$, sample $i,j$ independently with probabilities $G_h(i)\propto \nu_i e^{h\cdot u_i}$. With $x_-=\max(0,-x)$ and $\epsilon=\log\log V/\log V$,
\[
 E (u_i\cdot u_j)_- \le \min(1,8\epsilon^{1/8}/\sqrt3).
\]
No dependence on the size of the support. The same statement applies conditionally on independent random input data.

## Why it works

PROVED. Reveal Gaussian variance $t$ and average over the remaining field. Write $p_t=E_zG_{w+z}$ and $p_t(i)K_{ij}=E_zG_{w+z}(i)G_{w+z}(j)$ for $w,z$ independent of variances $t,V-t$. This makes $K$ reversible with spectrum in $[0,1]$ by the conditional square formula. The score $b_t=\nabla\log p_t=(I-K)u$ has increasing energy $M(t)=E_{w,p_t}\|b_t\|^2\le1$. Its increment from $a$ to $t$ is the mean square score change by conditional expectation.

For lag $\ell\ge1$ write $F_\ell(f,g)$ for the average negative inner product at the ends of a stationary $K$ path, including $w$. Set $\Delta_\ell=F_\ell(b_t,b_t)$. Freezing both scores at $a$ costs at most $2\sqrt{M(t)-M(a)}$. Put $r=t-a,s=V-t$ and $L(b)=\exp(y\cdot b-r\|b\|^2/2)$ for the fresh increment $y$. For frozen scores $b,c$, the ratio $L(b+c)/(L(b)L(c))=e^{-rb\cdot c}$. Change pair measure to $p_a^{\otimes2}$ in the log maximum of numerator and denominator.

CHECKED. The square root of the averaged maximum is at most $\sum p_a L(b)+(\sum p_a p_a L(b+c))^{1/2}$. Its conditional expectation is at most 2 even with the same $y$. This costs $2\log 2$. The subtracted log denominator has expectation $rM(a)$ by Gaussian integration by parts. The expected entropy cost is bounded by $H(t)+H(V)-2H(a)$ by convexity on the rows of $K^\ell$, where $H(v)=E\sum p_v\log p_v$. The backward heat equation gives $2H'=M$. Thus
\[
 \Delta_\ell\le 2\sqrt{\delta}+\delta+(s/2+2\log 2)/r,\qquad \delta=M(t)-M(a).
\]
Use consecutive residual variances $V^{1-j\epsilon/2}$ through $j=\lfloor1/\epsilon\rfloor$, choosing the smallest increment, to get $\sup_\ell\Delta_\ell\le4\sqrt\epsilon$ (trivial when this exceeds one).

PROVED. Telescope $u=Ku+b_t$ on both ends for $m=\lfloor k/2\rfloor$ steps. Jensen shifts powers to the lag. The smoothed term costs $1/[2(m+1)]$ by spectral calculus. Each of $2m$ mixed terms costs at most $\sum_{i=\ell}^{n-1}\Delta_i+\sqrt{\Delta_{2n}+(n+1)^{-2}}$, $n=\lfloor k^2\rfloor$. CHECKED. At the terminal lag condition on one endpoint, retain the negative-sign indicator and square the conditional vector mean. Two independent reverse paths then give the positive part at lag $2n$. Its signed part is bounded by $\max_{\lambda\in[0,1]}\lambda^{2n}(1-\lambda)^2$. This gives $2/k+6k^3\sqrt\epsilon$ for $k\ge1$. Take $k=\epsilon^{-1/8}/\sqrt3$ or use the trivial bound.

## Limits

The convergence is extremely slow. The field is averaged after Gibbs normalization. A marginal reweighted by its partition function needs a new estimate. The existing partner-sign entry controls a signed log moment. Here the negative part is taken before averaging. No formal replay of the analysis.

## Tried on

- Yang–Mills (2026-12-26), ARGUED, failed for direct Gaussian decoupling. A shared auxiliary field producing $e^{V\|u+v\|^2/2}$ has marginal proportional to the Gaussian times $Z(h)^2$ after summing the two spins. Even $u=\pm1$ with equal weights gives a nonconstant $\cosh^2 h$ factor. Seek genuine independent disorder before using the estimate.
- Short-range Edwards–Anderson ordering in three dimensions, ARGUED, open. Test whether a coarse interaction supplies a full-rank Gaussian component on the required pairs. Bare distant bonds have zero variance.
