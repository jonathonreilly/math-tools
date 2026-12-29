---
name: Removing count selection from a covariance test
does: Find a subarchive where monotone latent responses still force nonnegative association among the measured coordinates.
use_when: Only records with a permitted total number of events survive and the coordinates being compared contribute to that count.
kind: comparison
field: Probability and statistical inference
status: proved
checked: Codex checked the two-sided restriction and derived a test on a common three-coordinate panel.
source: https://hexagonmath.org/2612.06700v1 §3 Theorem 1D parts 2–3 and Theorem 1A
found: 2026-12-26
---

## Statement

PROVED for pairs, CHECKED for a panel. Suppose finitely many bits are independent given a real variable $D$ and have nondecreasing conditional means $r_i(D)$. Optionally weight each record by $\prod_i q_i^{X_i}$ with fixed $0<q_i\le1$. The archive then keeps exactly records whose count lies in $[a,b]$. For a panel $J$ of $k$ distinct coordinates keep only rows where the count **outside** $J$ lies in $[a,b-k]$. Assume positive probability. In this subarchive every within-panel pair covariance $c_{ij}$ is nonnegative. For distinct $i,j,l$ in this same panel, with $v_l=\operatorname{Var}(X_l)$,
$$
 v_l c_{ij}\ \ge\ c_{il}c_{jl}.
$$
The three-coordinate test is a deduction here.

## Why it works

The outside event guarantees admission whatever the panel reports. Thus one can implement it on the archive, and the only selection left after the product tilt is independent of the panel conditional on $D$. The tilted means are $q_i r_i/(1-(1-q_i)r_i)$, still nondecreasing. The covariance is that of the two conditional means. Half the expected product of their increments between independent latent draws gives the sign. Conditioning further on either value of $X_l$ still only reweights $D$ for the remaining pair. Total covariance gives the second bound since regression on a nonconstant bit is affine. For a constant bit both sides vanish.

## Limits

CHECKED. Three independent fair bits archived at total at least two give pair covariance $1/2-(3/4)^2=-1/16$. In this example the corrected pair event is empty. A different pair-specific subarchive for each entry invalidates the triple test. It tests a model class and does not recover unselected covariances.

CHECKED. Take independent fair bits $X_1,X_3$ and copy either one with equal independent chance into $X_2$. The adjacent covariances are $1/8$, the endpoint covariance zero. Even a completely positive completion at diagonal $1/4$ exists. Sum $uu^t/8$ over $u=e_1+e_2,e_2+e_3,e_1,e_3$. Yet the triple test fails. See [tilted-mixture-cone](tilted-mixture-cone.md).

## Tried on

- Yang–Mills (2026-12-26) — ARGUED, no direct use. To test a claimed ordered one-parameter mixture of independent loop signs, take three disjoint loops under a common selection and check the triple inequality. A gauge field on a separating surface is generally not a scalar ordered parameter.
