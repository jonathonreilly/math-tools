---
name: Rank-one completion for a tunneling mode
does: Separate one exponentially small singular value and localize its prefactor to two ends.
use_when: The inverse of a directed recurrence is a triangular product of ratios with positive log drift.
kind: decay-and-gaps
field: Disordered quantum chains
status: proved
checked: Completion and tail bound by hand (Codex)
source: https://hexagonmath.org/2612.08057v1 §2.2–2.3, Lemma 4 and equations (8)–(14), pp. 4–6
found: 2026-12-26
---

## Statement

PROVED in a Gaussian chain. CHECKED deterministic core. Let $B$ be lower bidiagonal on $0,\ldots,m$, diagonal $\Gamma>0$, subdiagonal $-\Gamma e^{T_j-T_{j-1}}$ at row $j$, $T_0=0$. Suppose $T_j-T_i\ge c(j-i)-A$ for $j>i$, $c>0,A\ge0$. Take the positive root in
\[
 R_b^2=(\sum_{i=0}^b e^{-2T_i})(\sum_{i=0}^b e^{-2(T_m-T_{m-i})}).
\]
For increasing singular values $s_1,s_2,\ldots$, $m\ge1$,
\[
 |\Gamma/s_1-e^{T_m}R_m|\le(m+1)e^A,\quad
 s_2\ge\Gamma e^{-A}/(m+1),\quad
 0\le\log(R_m/R_b)\le e^{2A-2c(b+1)}/(1-e^{-2c})
\]
for integer $0\le b\le m$.

## Why it works

CHECKED. Entries of $\Gamma B^{-1}$ below and on the diagonal are $e^{T_i-T_j}$. Complete to this outer product everywhere. The added upper entries are at most $e^A$, so the Frobenius cost gives both singular bounds. Each omitted tail is bounded by the displayed geometric series and each retained sum is at least one.

PROVED application. For independent increments with positive drift and suitable exponential lower tails take $A=O(\log m)$ outside a small exceptional set and $b$ a large multiple of $\log m$. Replace the prefactor **before** conditioning on end increments so that the middle sum remains independent. A uniform local density limit then prices the narrow heat-capacity peak.

## Limits

Needs drift on all subintervals. Periodic closure changes the inverse. I did not rederive the fermionic representation or every local-limit error.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED. A diagnostic for a proposed one-channel reduction. Test whether a second singular value of the completed kernel remains comparable on the physical scale. No scalar directed recurrence for the periodic Wilson problem identified.
