---
name: Removing vertex gains in a hollow matrix
does: Transform a multiplicative sensor law into additive nuisance terms and eliminate them without observing the diagonal.
use_when: Rows and columns represent the same vertices and the underlying graph is regular.
kind: comparison
field: Geometric learning
status: proved
checked: Codex verified cancellation and derived a sufficient deterministic ranking margin.
source: https://hexagonmath.org/2612.06674v1 §3.1 ring reconstruction and §3.2 empirical trials
found: 2026-12-26
---

## Statement

PROVED for cancellation. For a simple graph $A$ on $d\ge4$ vertices, gains $0<b_i<1$ and exact off-diagonal readings $W_{ij}=-(1+A_{ij})\log(1-b_i b_j)$, put $Z_{ij}=\log(1-e^{-W_{ij}})$ off diagonal, and zero on it. For symmetric hollow $Z$, write $r_i=\sum_j Z_{ij}$ and $R=\sum_i r_i$. The hollow matrix with off-diagonal entries
$$L(Z)_{ij}=Z_{ij}-(r_i+r_j)/(d-2)+R/((d-1)(d-2))$$
equals $L$ applied to the hollow edge signal $A_{ij}\log(2-b_i b_j)$.

## Why it works

CHECKED. A gain $x_i+x_j$ off diagonal contributes $(d-2)x_i+\sum x_j$ to its row. It cancels exactly. For a $k$-regular graph with edge signals in $[m,M]$ and additive errors in transformed entries bounded by $\epsilon$, a sufficient condition for the largest $dk/2$ scores to recover all edges is
$$m>2k(M-m)/(d-2)+2\epsilon+4(d-1)\epsilon/(d-2).$$
Indeed subtract any nonedge score from an edge score. The grand total disappears, clean row sums range from $km$ to $kM$, and each noisy row sum moves by at most $(d-1)\epsilon$. This margin is a hand deduction here.

## Limits

Noise before the log can be amplified without bound near zero. Clipping changes the exact identity where active. The paper tests cycle recovery numerically. Even exact cycle recovery does not infer an unknown valence from a matrix whose dimension already gives it.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED, no direct use. Removing endpoint factors from log kernels is possible for U(1) too and does not constrain the residual interaction.
