---
name: One Gaussian spatial sketch for all time blocks
does: Compress before temporal integration and still embed a fixed space of completed weak equations.
use_when: Temporal weights are scalar across spatial test rows and the same random map can be reused.
kind: concentration
field: Numerical analysis
status: proved
checked: CHECKED the commuting diagram and obtained a sharper sufficient constant via a single quadratic-form net.
source: https://arxiv.org/pdf/2612.39832v1 §§3.2–3.3 and Appendix D.1–D.4, Lemmas 1–2, (D.15)
found: 2026-12-26
---

## Statement

PROVED. Let $S$ be $k\times p$ with independent $N(0,1/k)$ entries, $T$ any $q\times n$ temporal weight matrix. Then
$$(T\otimes I_k)(I_n\otimes S)=(I_q\otimes S)(T\otimes I_p).$$
For any fixed $d$-dimensional subspace of $\mathbb R^{pq}$ independent of $S$, $d\ge1$, and $0<\epsilon,\delta<1$, $I_q\otimes S$ simultaneously preserves squared norms within factors $1\pm\epsilon$ with probability at least $1-\delta$ if
$$k\ge2304\epsilon^{-2}(2d\log 9+\log(4/\delta)).$$
This is a per-block row count. For least squares embed the span of the design and response together.

## Why it works

Stack the $q$ blocks of a unit vector as columns of $Y$. The image norm squared has law $k^{-1}\sum_{i,j}\lambda_j g_{ij}^2$, for independent standard Gaussians and eigenvalues of $Y^TY$ summing to one. CITED weighted chi-square tails yield failure at most $2e^{-k u^2/16}$ at tolerance $0<u<1$. No independence of temporal blocks is needed.

CHECKED alternative. Convexity bounds the centered moment generating function by that of $\chi_k^2/k-1$ by averaging over $j$. Chernoff gives the stated tail (use $u-\log(1+u)\ge u^2/4$). Take a $1/4$-net of at most $9^d$ unit vectors. For the restricted symmetric Gram error $B$, $\|B\|\le\max_{\rm net}|v^TBv|+\|B\|/2$ by two applications of Cauchy–Schwarz. Thus $64\epsilon^{-2}(d\log 9+\log(2/\delta))$ suffices by a union bound at $u=\epsilon/2$.

## Limits

Choosing directions after seeing $S$ invalidates the guarantee. Resampling per snapshot destroys the exact commutation. Sparse support recovery and PDE discovery in noise are tested separately. I did not check the simulation tables.

## Tried on

- Yang–Mills mass gap (2026-12-26) — ARGUED. Use for exploratory compression of a fixed list of flow observables only. A rank-one mode in the sketch kernel defeats an adaptive full-space claim when k is smaller than the spatial dimension. No trace-tail certificate.
