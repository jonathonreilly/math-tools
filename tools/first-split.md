---
name: First separation bound for singular values
does: Bound the sum of the first N squared singular values by a logarithm at the borderline of Hilbert–Schmidt integrability.
use_when: Separated halves have bounded Hilbert–Schmidt cost and cutting in half shrinks diagonal operator norms.
kind: multiscale
field: Dispersive estimates
status: proved
checked: Codex checked the crossing constant, square summation and optimized remainder.
source: https://hexagonmath.org/2612.07573v1 §2, first lemma and corollary, and §4 for sharpness
found: 2026-12-28
---

## Statement

PROVED — Let $W\ge0$ be measurable on $\mathbb R_t\times\mathbb R_x$, $w(t)=\int W(t,x)^2dx\in L^2_t$. Suppose a measurable kernel obeys
$$|K(t,x;s,y)|\le D W(t,x)|t-s|^{-1/2}W(s,y)$$
almost everywhere, $D\ge0$. The induced $L^2$ operator $A$ is compact. For integer $N\ge1$ and $m\ge0$,
$$\sum_{n=1}^N s_n(A)^2\le 2 D^2\|w\|_2^2(\pi m+C^2 N2^{-m}),$$
where $C$ is the one-dimensional bilateral Hardy–Littlewood–Sobolev constant for the kernel $|t-s|^{-1/2}$ and exponents $4/3,4/3$. Take $m=\lceil\log_2(1+N)\rceil$.

## Why it works

CITED — HLS after spatial Cauchy–Schwarz bounds the compression to any time interval $J$ by $CD\|w1_J\|_2$. Cut recursively at medians of $w^2dt$. The direct sum of the depth-$m$ diagonal blocks has norm at most $CD\|w\|_2 2^{-m/2}$.

CHECKED — Across a cut $c$ the squared kernel costs the bilinear form with denominator $(c-t)+(s-c)$. Schur's weight $u^{-1/2}$ gives constant $\int_0^\infty v^{-1/2}/(1+v)\,dv=\pi$. Both orientations together cost at most $\pi D^2\|w1_J\|_2^2$. Each pair separates at most once, so the off-diagonal square integrals add even across depths. Removing the diagonal leaves a Hilbert–Schmidt approximant, proving compactness. Singular values change by at most the discarded operator norm, giving the stated bound.

## Limits

This controls a prefix, without a uniform trace estimate at exponent two. For $2<q\le3$, summation by parts against decreasing weights $s_n^{q-2}$ compares the squares with a multiple of $1/n$ and gives $\|A\|_{S^q}\lesssim D\|w\|_2(q-2)^{-1/2}$. Atoms can obstruct equal cuts. I did not replay Lean.

## Tried on

- Yang–Mills (2026-12-28) — ARGUED. Open test for a time-slab remainder after removing the vacuum. Use a fixed power $q>2$ for a multiplicity sum, conditional on a uniform small prefactor and control of the diagonal lattice cells. Kill the proposal if a single cell has order-one norm under arbitrarily fine subdivision or the column weight grows with the cutoff. Positivity alone and this dimension-free estimate cannot separate U(1).
