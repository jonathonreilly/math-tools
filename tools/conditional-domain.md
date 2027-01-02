---
name: Loss of the generator domain under backward conditioning
does: Build bounded domain-valued terminal data for which even a bounded-variation backward drift is impossible.
use_when: A skew generator rotates rapidly in high modes, and its isometric flow cannot smooth a conditional mixture.
kind: counterexample
field: Stochastic evolution equations
status: proved
checked: CHECKED here, common-path divergence, skew resolvent and projected variation
source: https://arxiv.org/pdf/2612.36456 §§2–3, Lemmas 3 and 7–8, Thms 1–2, pp. 2–9
found: 2026-12-27
---

## Statement

PROVED. On real Hilbert space $\ell^2(\mathbb N_{\ge1},\mathbb C)$ with real-part inner product take $(Ay)_n=in y_n$ on $\sum n^2|y_n|^2<\infty$. Let $M=A$ or $A+N_B$ where $N_B$ is the outward normal cone of the closed unit ball. Both are maximal monotone. For standard real Brownian motion with its usual augmented filtration, $T>0$, disjoint intervals $I_n\subset[0,1]$ of lengths $n^{-3/2}/\zeta(3/2)$, put $\xi=\sum e_n1_{\{\beta_T\in I_n\}}$. There are no progressive processes with
$$Y_t=Y_0+H_t+\int_0^t Z_s\,d\beta_s,\quad Y_T=\xi,\qquad
\int_a^b\langle Y_r-x,dH_r-z\,dr\rangle\ge0\quad ((x,z)\in M)$$
on all subintervals almost surely, $Y,H$ continuous, $\mathbb E\sup|Y|<\infty$, $H_0=0$, $H$ of bounded variation and $\int_0^T|Z|^2<\infty$ almost surely.

## Why it works

CHECKED. The skew resolvent divides by $1+in$, so it lands in the domain. With reflection divide by $1+\lambda+in$, increasing $\lambda\ge0$ until the output first lies in the ball. These range tests give maximality. The conditional probabilities $p_n(t)$ are Gaussian integrals. On each continuous path at every $t<T$ the conditional density has positive minimum on $[0,1]$, hence $\sum n^2p_n(t)^2$ dominates a positive multiple of the harmonic series.

PROVED. Truncating at $N$ gives $Y^N_n(t)=e^{-in(T-t)}p_n(t)$ for $n\le N$, zero otherwise, inside the ball before $T$. Comparing via the convex smoothed norm $\sqrt{\epsilon+\|Y-Y^N\|^2}$ gives $\mathbb E\|Y_t-Y_t^N\|\le\mathbb E\|\xi-\xi^N\|$. Thus every coordinate is forced. CHECKED. Uniqueness of the semimartingale decomposition gives variation at least $\int_0^s(\sum_{n\le N} n^2p_n(t)^2)^{1/2}dt$ for any $0<s<T$. Monotone convergence contradicts bounded variation.

## Limits

Each terminal sample is in the domain. Its graph norm lacks a uniform integrability bound. This does not rule out a mild solution without the drift condition. I did not check all comparisons to earlier definitions.

## Tried on

- Yang–Mills (2026-12-27) — ARGUED, a warning only. Check uniform graph-norm integrability before mixing phase-dependent vectors. A smoothing Euclidean evolution differs from this isometric example.
