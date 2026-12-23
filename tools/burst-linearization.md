---
name: Linearizing rare bursts in fractional moments
does: Replace overlapping attempted excursions by a first-order likelihood with a quadratic remainder in an Lp norm.
use_when: Single-excursion likelihoods lack a second moment but disjoint accepted intervals factor under the null.
kind: comparison
field: Hidden Markov models
status: proved
checked: CHECKED the disjoint-window majorant and Hellinger conversion, not the limit experiments
source: https://hexagonmath.org/2612.05837v1 §6 Prop. 15, step 2, (6.4)–(6.5) pp. 18–19
found: 2026-12-22
---

## Statement

PROVED in the block reduction. Under the null take independent observations of law $f_0$, write $r=df_1/df_0$, and fix $0<q<1$, $1<p<2$, $E_0(qr)^p<1$. On $s$ consecutive possible starting sites attempt independently with probability $a$. Accept if the preceding site was inactive, starting inactive. Each acceptance replaces observations by independent $f_1$ draws for a geometric duration with survival probability $q$ per extra site, capped at $D\ge1$, then forces one inactive site. Observe through the end of all possible bursts. Write $L$ for the joint density relative to the null and $Z_i^D$ for the density of one capped burst starting at $i$. For $as\le1/2$,
$$\left\|L-\left(1+a\sum_i(Z_i^D-1)\right)\right\|_{L^p(f_0^{\otimes})}\le C(as)^2,$$
uniformly in $D,s$, with $C$ depending on $p,q$ and the likelihood moment. For $N$ independent copies the squared Hellinger error (integrated square-root difference squared) is $O(N(as)^{2p})$.

## Why it works

The uncapped density is $\sum_{\ell\ge1}(1-q)q^{\ell-1}\prod_{j<\ell,\ j\ge0}r_{i+j}$ with finite $L^p$ norm by geometric summation. Its conditional mean on the first $D$ sites gives the capped density. The zero-start term is $(1-a)^s$, and a single prescribed start costs between $a(1-a)^{s-1}$ and $a$ times its density. For $k\ge2$ prescribed starts discard absence probabilities and restrict each duration to finish before the next. The resulting **partial** sums use disjoint coordinates. Their product norm costs at most $C_1^k$. Sum $\binom sk(aC_1)^k$. Finally the approximation has mean one and is at least $1/2$, so the squared root difference is bounded by a constant times the absolute error to power $p$. Tensorize.

## Limits

Independence is needed only after restricting durations for this product estimate, but a common random environment could still destroy it. The bound is for the isolated group. Separating strips between groups is a different argument.

## Tried on

- Yang–Mills (2026-12-22). ARGUED. Untested. For dilute marked slabs first prove a uniform fractional moment and conditional factorization after summing boundary data. A fixed shared boundary that leaves large correlations kills the disjoint-product estimate. No independent Wilson burst representation is known here.
