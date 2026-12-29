---
name: Detecting excess dimension on a vanishing slice
does: Rules out expected codimension by turning off the first grade or restricting pair supports to a star.
use_when: Many nominal equations are generated recursively or require two disjoint active supports.
kind: counterexample
field: Algebraic geometry
status: proved
checked: CHECKED by Codex by direct recurrence, a coordinate-subspace count and cancellation of binomial factors.
source: https://doi.org/10.5281/zenodo.25652332 §§3.3–3.4, Lemmas 3.21–3.22, and §4, Proposition 4.9 and Theorem 4.11
found: 2026-12-26
---

## Statement

**PROVED.** Over an algebraically closed field of characteristic zero set $4\le d\le v$ and $X_i=\Lambda^i K^d\otimes\Lambda^i K^v$ with the product wedging in both factors. Write $n_i=\binom di\binom vi$. For $D\in X_2$, the $n_4$ coordinates of $D^2=0$ cut out a set of dimension at least $(d-1)\binom v2$. This exceeds $n_2-n_4$ exactly when
$$d(d-3)(v-2)(v-3)>144.$$

With $S\in X_1$ also variable, set $c_0=1,c_1=S,(j+2)c_{j+2}=S c_{j+1}-2D c_j$. The zero locus of all $c_i$, $3\le i\le d$, has dimension at least $n_2-n_4$. Hence it exceeds expected dimension whenever $\sum_{i=3}^d n_i>dv+n_4$.

## Why it works

**CHECKED.** Fix a basis index in the first space and keep only pairs containing it. Every product repeats that index. Subtract this star dimension from $n_2$ to get $\binom{d-1}2\binom v2$. Dividing $n_4$ by that difference gives the threshold. For the recursive system, pay $dv$ equations to impose $S=0$. Then $c_3=0$, $c_4=D^2/2$, and all subsequent coefficients vanish when $D^2=0$. **CITED.** Height on this nonempty slice gives the dimension bound, which can be strengthened by the star count.

## Limits

**ARGUED.** Equality of counts is inconclusive. These are lower bounds on reduced dimensions. They give neither multiplicity nor the largest component in general. I did not check the full classification.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED. No use for a pressure upper bound. Such a slice can have Haar measure zero irrespective of its dimension.
