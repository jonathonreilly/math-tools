---
name: Large exact hyperplane sections by two private-coordinate sets
does: Extract a quadratic-sized exact hyperplane section of a dense cube subset and iterate it to a cover.
use_when: A Cartesian product of small patterns is useful but no large complete rectangle is available.
kind: construction
field: Extremal combinatorics
status: proved
checked: CHECKED by Codex via the expectation of bad subsets, binary separation and floor losses
source: https://arxiv.org/pdf/2612.40891 Lemmas 9–12, Theorems 6 and 3, §§2–4
found: 2026-12-26
---

## Statement

PROVED. For integers $n\ge145$, real $1\le L\le n/128$ and $T\subseteq\{0,1\}^n$ of size at least $2^{n-L}$ there is a real affine hyperplane whose intersection with the cube lies in $T$ and has at least $n^2/(1000L)$ points. For $n\ge3000$ every subset has an exact cover by at most $2000\cdot 2^n/n^2$ hyperplanes.

## Why it works

CHECKED. Split into $a=\lfloor n/2\rfloor,b=n-a$ and treat $T$ as edges. Put $r=\lfloor a/(16L)\rfloor$. Sample $3r$ right vertices independently with replacement. The expected size of their common left neighborhood less the number of its $r$-subsets having fewer than $2^{b/2}$ common neighbors is at least
$$2^{a-3Lr}-2^{ar-3rb/2}\ge 2^{a/2}.$$
Delete one vertex per bad subset. By Sauer–Shelah (CITED) and $H_2(1/10)<1/2$ for binary entropy, shatter $r\le a/10$ coordinates on the left. Keep a point for each singleton trace. Repeat on their common right neighbors for $\lfloor b/10\rfloor$ coordinates. The product has at least $(n-32L-1)(n-20)/(640L)\ge n^2/(1000L)$ points.

Give the other bits distinct binary weights totaling below $1/2$. Give each private coordinate weight one minus its point's other-bit sum. Equality to one forces just one private bit and then its unique completion. Combine the two equations by a multiplier avoiding the finite set of bad ratios. For a remainder of size $t$ use $L=\max(1,\log_2(2^n/t))$ until $t<2^n/n^2$. Integrating $1000L/n^2$ from zero to $2^n$ bounds the number of removals by $1000(1+1/(2\ln2))2^n/n^2$. Cover remaining singletons separately.

## Limits

ARGUED. This is existential. A hyperplane may require very disparate coefficients. No polynomial search guarantee or analogue on a continuous cube follows.

## Tried on

- Yang–Mills (2026-12-26) ARGUED · No use seen. A center-sign reduction would still need control of Gibbs weights, not just cardinality.
