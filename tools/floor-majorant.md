---
name: Balanced periodic floor majorants
does: Replaces a weighted prime sum by a signed sum of log factorials whose leading logarithmic terms cancel.
use_when: Estimating each Chebyshev function separately loses too much in the linear coefficient.
kind: bound
field: Analytic number theory
status: proved
checked: CHECKED by Codex, periodicity, prime-power extension and floor error by hand
source: https://arxiv.org/pdf/2612.33466v1#page=8 (§4, pp. 8–10, equation (9))
found: 2026-12-22
---

## Statement

PROVED, CHECKED generalized notation. Let $N\ge P\ge1$ be integers, $a_d$ real for $d\mid P$, $\sum a_d/d=0$. Put $L(j)=\sum_{d\mid P}a_d\lfloor j/d\rfloor$. Assume $L\ge0$ for $0\le j<P$ and a loss $w(j)\ge0$ satisfies $w(j)\le L(j)$ for $1\le j<P$ and $w(j)\le A$ thereafter, $A\ge0$. With $\psi(x)=\sum_{p^k\le x,\ k\ge1}\log p$,
$$\sum_{p\le N}w(\lfloor N/p\rfloor)\log p
\le\sum_{d\mid P}a_d\log(\lfloor N/d\rfloor!)+A\psi(N/P)
\le-N\sum_{d\mid P}\frac{a_d\log d}{d}+(1+\log N)\sum_d|a_d|+A\psi(N/P).$$

## Why it works

CHECKED. Balance makes $L(j+P)=L(j)$, so extend to prime powers **before** expanding signed coefficients. For each $d$, counting prime powers in a factorial gives the inner sum of $\log p\lfloor N/(dp^k)\rfloor$. On $x\in[1,N]$, compare $\sum_{i\le x}\log i$ to the integrals from one to $\lfloor x\rfloor$ and $\lfloor x\rfloor+1$, or use the upper integral to $\lfloor x\rfloor$ plus $\log\lfloor x\rfloor$. The error from $x\log x-x$ is at most $1+\log N$. Balance cancels both common terms.

## Limits

Optimize the displayed slope subject to the finite inequalities, then check the weights exactly. A large coefficient norm postpones any gain. I did not replay the paper's packed certificates or the CITED spectral height inequality.

## Tried on

- Yang–Mills (2026-12-22) — ARGUED, no direct use. Matching the extensive pressure is analogous to balance, but prime-power counting supplies the additional identity here. No such positive divisor expansion is known from the Wilson input.
