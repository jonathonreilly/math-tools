---
name: Separating bounded and concentrated slow modes
does: does: Split the limiting gap of reversible kernels exactly into a bounded-test rate and a small-support rate.
use_when: use_when: Exceptional sets shrink under refinement and only bounded observables have controlled limits.
kind: decay-and-gaps
field: Reversible Markov chains
status: conditional
checked: CHECKED by Codex by truncation and two examples, with finite clipping steps in Lean
source: Original deduction in this batch, inspired by https://arxiv.org/pdf/2612.41399 · §6.5, pp. 32–34 (choice of a truncation level), see ../transfer-test.md
found: 2026-12-26
---

## Statement

**CHECKED** by hand. The paper proves a log Sobolev result. This variance statement is a separate deduction.

On probability spaces $(X_n,\mu_n)$ let $K_n$ be reversible Markov kernels, positive semidefinite on $L^2$, with nonconstant real functions. Write $E(f)=\langle f,(I-K_n)f\rangle$ and suppress $n$ on expectations and norms. Let $\lambda_n$ be the infimum of $E$ on centered real unit vectors. Define, with empty infima infinite,
$$b=\inf_{M\ge1}\liminf_n\inf_{\mu f=0,\ \|f\|_2=1,\ |f|\le M}E(f),\qquad
s=\lim_{p\downarrow0}\liminf_n\inf_{\|f\|_2=1,\ \mu(f\ne0)\le p}E(f).$$
Then $\liminf_n\lambda_n=\min(b,s)$. This includes collapsing atomic spaces where one class disappears.

## Why it works

**CHECKED.** The upper bound by $b$ is immediate. Centering a vector supported on mass $p<1$ leaves variance at least $1-p$ and costs no energy. This gives the upper bound by $s$ on passing to the limit.

For $0<r<\min(b,s)$, fix $M_0$ large enough that eventually $E(t)\ge r\|t\|_2^2$ on supports of mass at most $1/M_0^2$. Given a centered unit $f$, clip it at $\pm M$ to give $g$ and put $t=f-g$. Chebyshev gives the support bound whenever $M\ge M_0$. Both summands are nondecreasing functions of $f$. In the representation
$$E(f)=\tfrac12\int(f(x)-f(y))^2\,d\mu(x)K_n(x,dy)$$
the cross term is nonnegative, so $E(f)\ge E(g)+E(t)$.

Among $M_j=2^jM_0$ for $0\le j<k$, some $M$ has $\langle g,t\rangle\le2/k$. Indeed $\sum_j M_j(|f|-M_j)_+\le2f^2$ pointwise. Furthermore $(\mu g)^2=(\mu t)^2\le M_0^{-2}$. Consequently
$$\operatorname{Var}(g)+\|t\|_2^2\ge1-4/k-M_0^{-2}.$$
For fixed $k,M_0,\delta>0$, eventually $E(g)\ge r(\operatorname{Var}(g)-\delta)$ uniformly. When the variance exceeds $\delta$ the centered normalized clip is bounded by $2^kM_0/\sqrt\delta$. Smaller variance needs no estimate. This proves the lower bound by first taking the liminf, then making the three losses small. The zero-rate case is immediate.

**CHECKED** finite part in [Lean](../work/2026-12-25/b17/Transfer.lean). Theorems goodClip and edge cover lists of scaled magnitudes and signed integer edge values. For rational weights repeat entries according to their multiplicities and clear value denominators. The integral and limit arguments above are by hand.

## Limits

A rate for each fixed test function does not supply $b$. The order of limits matters even for two blocks. Let $K=(1-\epsilon)P+\epsilon\Pi$ where $P$ averages within each block and $\Pi$ averages globally. Give each block diffuse internal measure. Write $p$ for the first mass, $\epsilon=1/n$.

- If $p=1/n$, the centered block indicator has rate $\epsilon$. On centered unit tests bounded by $M$, $\|Pf\|^2\le pM^2/(1-p)$. Thus $b=1,s=0$.
- If $p=1/2$, the sign distinguishing the blocks gives $b=0$. On a unit vector supported on mass $a$, $\|Pf\|^2\le2a$ by Cauchy–Schwarz in the blocks, so $s=1$.

## Tried on

- **ARGUED · Yang–Mills (2026-12-26), open.** For a gap on a reconstructed phase, $b>0$ alone suffices on a total family with uniformly integrable squared approximants and converging time correlations. The first example kills an inference to a uniform lattice gap. The transfer test translates $b>0$ into a cut condition and tests a free photon.
