---
name: Overlap moments of Gaussian matchings
does: Compute the covariance of squared permanents or hafnians from shared index sets.
use_when: A sum of many dependent matching weights must concentrate on average.
kind: concentration
field: Probability and quantum sampling
status: proved
checked: CHECKED by Codex by counting crossed vertices and checking the one-edge fourth moment.
source: https://arxiv.org/pdf/2612.40968v1 — Appendix D.2–6, (D10), (D26)
found: 2026-12-26
---

## Statement

PROVED. Take independent real standard Gaussian entries in a square array of order $n$. Write $P_{RC}$ for the permanent of an $m$ by $m$ subarray. For two such choices with $j$ common rows and $k$ common columns,
$$
\operatorname{Cov}(P_{RC}^2,P_{R'C'}^2)=
\sum_{s=1}^{\min(j,k)}(s+1)(j)_s(k)_s((m-s)!)^2.
$$
Here $(x)_s$ is falling factorial. Instead put independent real standard Gaussians on unordered edges of a complete graph on $2n$ vertices. Let $H_S$ sum the products over perfect matchings on $S$. For two $2m$-sets with $j$ common vertices,
$$
\operatorname{Cov}(H_S^2,H_{S'}^2)=
\sum_{s=1}^{\lfloor j/2\rfloor}(j)_{2s}((2m-2s-1)!!)^2,
\qquad (-1)!!=1.
$$
For $1\le m\le n$, the means of the squares are $m!$ and $(2m-1)!!$ respectively.

## Why it works

Label Wick pairings by the pairing of copy indices. The within-square type supplies the disconnected term when used everywhere. The other two types occupy only shared vertices. Choose $s$ shared rows and columns and the first bijection between them. Split its edges into sizes $b,s-b$. The next bijection must preserve these classes to keep the last two bijective. This gives $b!(s-b)!$ choices, cancelling the split denominator. Summing over $b$ gives $s+1$.

CHECKED. On $2s$ shared vertices the analogous split contributes $\sum_b \binom{s}{b}(2b-1)!!(2s-2b-1)!!=2^s s!$ by squaring $(1-2z)^{-1/2}$ as an exponential generating function. Multiplying by $\binom{j}{2s}(2s-1)!!$ gives $(j)_{2s}$. Both formulas give $3-1=2$ on one shared edge. For a uniform random second $m$-set the expectation of $(j)_s$ is $(m)_s^2/(n)_s$ by counting ordered samples.

## Limits

A fourfold occurrence carries all three pairings. A changed fourth moment changes the formula. A small variance after averaging says little about one fixed minor. The complexity conjectures and sampling reduction were not verified.

## Tried on

- Yang–Mills mass gap (2026-12-26) — ARGUED, failed as a direct estimate. Test a fourfold plaquette contraction before using Gaussian pairings. Even a single Haar SU(2) trace has second and fourth moments 1 and 2 by the singlet multiplicities in tensor powers 2 and 4. A standard real Gaussian gives 1 and 3.
- Permanent anti-concentration (2026-12-26) — Open. This controls averages over minors. A lower-tail bound for one square permanent would need further information.
