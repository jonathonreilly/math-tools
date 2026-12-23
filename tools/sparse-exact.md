---
name: Signed replacement of a few tensor factors
does: Approximate a full exact product using only terms with at most h exact factors.
use_when: Exact local refreshes are expensive but the cheap refresh has a small operator error.
kind: comparison
field: Circuit complexity and operator approximation
status: proved
checked: Codex by hand for expansion and projection extension, Lean 4.33.1 for the alternating coefficient
source: https://github.com/anthropics/crypto-notes/blob/a9d52cd52f439085d5bcb306a8c318cd258878e9/notes/000145-arbitrary-gates-superlinear-bound/tex/sums.tex#L47-L60 (Signed sums, few exceptions. Application in predictor.tex lines 75–96)
found: 2026-12-22
---

## Statement

PROVED. Take $N$ finite-dimensional Hilbert spaces and operators on each with $\|B_i\|\le1$, $\|A_i-B_i\|\le\lambda\le1$. For $0\le h\le N$, sum the products using $A_i$ on $J$ and $B_i$ elsewhere with weights
$$\mu(J)=\sum_{I\supseteq J,\ |I|\le h}(-1)^{|I|-|J|}.$$
The difference from $\bigotimes_i A_i$ in operator norm is at most $\sum_{k>h}\binom Nk\lambda^k\le2^N\lambda^h$. The sum of absolute weights is at most $\sum_{k\le h}2^k\binom Nk$.

CHECKED extension. If $A_i=P_i$ are orthogonal projections and $B_i=P_i+R_i$ with $P_iR_i=R_iP_i=0$, the error is at most
$$\max_{h<d\le N}\binom{d-1}h\lambda^d\le(\lambda/(1-\lambda))^{h+1}$$
for $\lambda<1$, with empty maximum zero.

## Why it works

CHECKED. Expand $A=B+(A-B)$ by coordinates and stop after $h$ differences. Re-expansion gives the weights. In the projection case split orthogonally according to the $d$ coordinates in the kernels. Only terms taking differences there survive. For $d>0$ the coefficient of the residual product is $\sum_{k\le h}(-1)^k\binom dk$, zero through $d=h$, then $(-1)^h\binom{d-1}h$ by Pascal cancellation. Take the maximum over blocks and sum the negative binomial series for the last inequality.

CHECKED in [Lean](../work/anthropic/b07/LocalChecks.lean). With Pascal rows extended by zero, define $a_0=1$ and $a_{h+1}=\binom d{h+1}-a_h$. The kernel checks $a_h=\binom{d-1}h$ for $d\ge1$ and vanishing for $h\ge d$. The identification with $(-1)^h$ times the truncated alternating sum, the operator argument and the series estimate are by hand.

## Limits

The extension is my deduction. The last estimate decays for $\lambda<1/2$. The signed combination need not preserve positivity. Compression errors can be amplified by the absolute weights. The paper sandwiches a sparse mixer between unknown routing weights to recover their squared mean. I did not check the full routing recursion.

## Tried on

- Yang–Mills (2026-12-22) — ARGUED, open for the S1a trace. Use simultaneous refreshes of links sharing no plaquette, conditional on the exterior. For a cheap conditional kernel preserving each true one-link law, test a uniform residual below $1/2$. CHECKED obstruction to a trace shortcut — $B=P+\lambda(I-P)$ on an $m$-point site has residual trace $(m-1)\lambda$. Already $h=0$ loses control as $m$ grows. Require a trace-class sandwich bounded after normalization, and a separate nonabelian gain.
- High-dimensional quadrature (2026-12-22) — ARGUED, untested for tractability of tensor integration with sparse exact updates.
