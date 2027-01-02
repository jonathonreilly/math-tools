---
name: Selecting a separator before optimizing the field
does: Obtain a single shell controlling every test in a class from a joint likelihood bound and summable cross moments.
use_when: A supremum over perturbations will be taken after choosing a scale.
kind: multiscale
field: Probability and statistical mechanics
status: proved
checked: CHECKED the weighted estimate and the exponential constants by hand. Critical Ising estimates are cited.
source: https://hexagonmath.org/2612.09449v1 Hübner, Appendix A.3–A.4, pp. 10–11, (16)–(18)
found: 2026-12-29
---

## Statement

PROVED for Ising shells, in the following abstract form. On one probability space let $\nu=f\mu$ with $\int f^2\,d\mu\le B$ (in particular $0\le f\le B$ suffices). Each of $n$ shells has a nonempty class $\mathcal X_i$ of real square-integrable tests. For every selection assume
$$
 \mathbb E_\mu X_iX_j\le C\,2^{-|i-j|}\quad(1\le i,j\le n)
$$
including the diagonal. Then some $i$ satisfies $\sup_{\mathcal X_i}\mathbb E_\nu X\le\sqrt{3BC/n}$. CHECKED strengthening, with $b_i=(\sup_{\mathcal X_i}\mathbb E_\nu X)_+$,
$$
 \sum_i b_i^2\le3BC.
$$
If all tests are centered under $\mu$, replace $B$ by $B-1$ in both inequalities.

## Why it works

CHECKED. For any nonnegative $a_i$, use $2a_i a_j\le a_i^2+a_j^2$ and the maximum row sum $3$ to bound $\|\sum_i a_i X_i\|_2^2\le3C\sum_i a_i^2$. Pair with $f$ or, for centered tests, $f-1$. Take simultaneous near-suprema on the positive coordinates and choose $a_i=b_i$. Thus any proposed bad direction on each of too many shells gives a contradiction even when directions depend on the shell.

PROVED in the paper. For two separated plus assignments $A,D$ use the density of all intervening shells under $\nu=\mu(\cdot\mid A,D)$. Conditional independence splits its numerator into two conditional probabilities. Screening at the innermost shell, an outer fixed-ratio comparison and positive association bound that joint density. CITED critical pair and boundary estimates in A.1 supply the scale bounds for radii $8^ir$. Use nonnegative linear combinations of spins, normalized by $\mathbb E_\mu|X|=1$. Spin symmetry and stochastic domination give $\mathbb E_\nu X_+\ge1/2$. For $n\ge192BC$ the selected shell has $\mathbb E_\nu X\le\epsilon=\sqrt{3BC/n}\le1/8$, hence $\mathbb E_\nu X_-\ge1/4$. For $t\ge0$,
$$
 \mathbb E_\nu e^{-tX}\ge1-t\epsilon+t^2/32\ge1-8\epsilon^2.
$$
Use $e^{-y}\ge1-y+(y_-)^2/2$. Taking negative logs costs at most $16\epsilon^2$. The [separator entropy comparison](separator-entropy.md) gives a log pin ratio at most $48BC/n$.

## Limits

Bounds on separate shell densities need not control the joint density. A persistent common mode invalidates summability. At $n$ geometric scales the required physical separation can be exponential in $n$. The abstract statement is one-sided unless both signs of a test are present.

## Tried on

- Yang–Mills (2026-12-29) — ARGUED, open. For a fixed conditional Wilson comparison try classes of normalized gauge-invariant relative rotations on nested shells. Measure the joint density and the largest row sum before evaluating any optimized field. A mode visible with the same sign and order-one strength on every shell or a density cost growing as fast as the shell count kills this gain. Ising monotonicity and a nonabelian gain would each need separate justification.
