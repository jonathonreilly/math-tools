---
name: Conditional nets at an observed singular quantile
does: Turn exponential fixed-vector tests into simultaneous tests on candidates with small auxiliary readings.
use_when: The same random experiment determines an auxiliary matrix and leaves residual randomness for a second test.
kind: concentration
field: Random measurements
status: proved
checked: Codex · rederived the tail, projection and entropy costs with singular ties
source: https://hexagonmath.org/2612.09410v2 §9, net at an observed quantile
found: 2026-12-29
---

## Statement

PROVED · Finite form of the net step. Condition on finite information fixing a real $m\times d$ map $T$ and a set $C$ in the Euclidean radius-two ball. Let $\lambda>0$ be the $(l+1)$st smallest singular value counting all $d$ input directions, $0\le l<d$. Fix $0<r<1$, $1\le k\le m$. Suppose the remaining random score $Q$ is $L$-Lipschitz on $C$ and each fixed $x\in C$ has conditional probability at most $\epsilon$ of $Q(x)<b$. Except with conditional probability at most
$$\epsilon\binom mk(1+32/r)^{k+l},$$
all $x\in C$ with $\|Tx\|_1\le\lambda r\sqrt k/8$ satisfy $Q(x)\ge b-Lr$.

## Why it works

CHECKED · Keep the largest $k$ outputs. Each discarded entry is bounded by $\|Tx\|_1/k$, so their Euclidean norm is at most $\|Tx\|_1/\sqrt k$. Invert only on singular values at least $\lambda$. Add back the entire lower spectral space of dimension at most $l$. For each support the candidate lies within $r/8$ of a space of dimension at most $k+l$. Net its projected radius-two ball at $r/8$ and replace occupied centers with actual candidates. The resulting distances are at most $r/2$. Union bound inside each conditioning before averaging.

## Limits

No assertion at $\lambda=0$. The conditional law must really support the pointwise estimate. In §6 rejected eligible edges bias the leftover permutation by a factor $1/16$ per rejection. I did not verify the limiting spectral law used to bound the observed quantile.

## Tried on

- ARGUED · Yang–Mills (2026-12-29) Open for a finite truncation only. Test a conditional estimate on low-response boundary states after revealing some slabs. Compare the negative log failure rate with $\log\binom mk+(k+l)\log(1+32/r)$ as the cutoff changes. A vanishing quantile or a larger entropy cost kills this version. No conditional score estimate is known here.
