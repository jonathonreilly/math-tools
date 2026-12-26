---
name: Ballistic odd labels from interlacing prefix sums
does: Build a reversible marked walk with unit increments and linear norm growth for any spreading norm with contractive merging.
use_when: A target norm is insensitive to inserting zeros and cannot increase under consecutive summation.
kind: counterexample
field: Banach space geometry
status: proved
checked: CHECKED here by the lifted interval construction, the two endpoint estimates and the probability constants
source: [Family 327, §§2–5, ordered walks, reduced words and norm lower bound](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Nontrivial-Markov-Type-Forces-Superreflexivity-September-23-2026/paper.pdf)
found: 2026-12-22
---

## Statement

PROVED. Let $N$ be a real norm on finitely supported sequences invariant under inserting zeros, with $N$ nonincreasing when adjacent entries are replaced by their sum. For each $n\ge1$ a finite stationary reversible marked chain as in [odd-edge-lift](odd-edge-lift.md) has antisymmetric labels of norm one in a finite coordinate span with
$\Pr\{N(\sum_{i=1}^n g(E_i))\ge n/24\}\ge3/20$.

## Why it works

Choose disjoint closed subintervals of $(0,1)$ of positive length for $u,v,u^{-1},v^{-1}$. Repeat their half-open versions $A_s=[\alpha_s,\beta_s)$ periodically. For positive $s$ use the increasing piecewise linear degree-one lift sending $(\alpha_{s^{-1}},\beta_{s^{-1}},\alpha_{s^{-1}}+1)$ to $(\beta_s-1,\alpha_s,\beta_s)$, extending by unit translation. Use inverses for negative letters. These $h_s$ move by less than two and send the complement of $A_{s^{-1}}$ onto $A_s$.

Take $L=8(n+1)$ and landmarks consisting of endpoints translated by $0,\ldots,L-1$ and $h_w(0)+j$ for all words of length at most $n$ including empty, $-2n\le j\le L+2n$. Use [order-charts](order-charts.md) on all restrictions of the four maps to pairs of landmarks with error $1/(10n)$. For a positive step take $\sum_{j=0}^{L-1}(e_{C(\alpha_s+j)}-e_{C(\beta_s+j)})$, for a negative one negate the label of the reversed edge. Divide at the end by $D_L=N((1,-1)^L)$, with the exponent denoting repetition.

CHECKED. Along correct steps moving points by $h_s^{-1}$ keeps the rank fixed. The prefix contribution is $\mathbf1_{A_s}-\mathbf1_{s\ {\rm negative}}$, so inverse letters cancel. For reduced length $\ell>0$, starting at integers misses every arc, while starting at an integer translate of $h_w(0)$ hits every arc, with $h_w$ composed in word order. Thus between $L/4$ and $3L/4$ the two interlaced rank sets have prefix levels $-n_-$ and $n_+$, the signed counts in the reduction. Merging successive blocks gives norm at least $\ell(D_{L/2}-D_1)$ after removing endpoints. A single cut gives at least $\ell D_1/2$. Their maximum is at least $\ell D_L/6$ by subadditivity. Expected reduced length is at least $n/2$ by one possible cancellation among four letters. Hence $\Pr(\ell\ge n/4)\ge1/4$. Subtract at most $1/10$ for mismatches.

## Limits

Chain and dimension depend on $n$. The rank trajectories for the second starting point use suffixes of the original word, so the landmarks must include all words. No independence between good steps and reduced length is required. I did not independently rebuild the James–Enflo input for the Banach-space application.

## Tried on

- Yang–Mills mass gap (2026-12-22) — ARGUED, untested as a falsifier. A proposed square-root bound for every odd edge sum in the supremum norm of partial sums would fail here. Check that the proposed norm admits contractive merging and the construction fits its state class. This makes no claim about Wilson dynamics.
