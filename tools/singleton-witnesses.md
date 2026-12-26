---
name: Mixed differences and private witnesses
does: Bound a centered product with a deletion indicator by the probability of compatible bad events covering every singleton coordinate.
use_when: Local exclusions destroy the naive zero expectation of a variable appearing once in a trace.
kind: concentration
field: Analytic number theory
status: proved
checked: CHECKED by Codex by hand for the product-space reduction, simultaneous witness extraction and weighted singleton residual.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Ordinary-two-point-correlations-of-multiplicative-functions-September-24-2026/final.pdf Part I §§5–6, centering and common witnesses, Part II §16 primewise integration
found: 2026-12-22
---

## Statement

**PROVED** for independent prime residues. **CHECKED** finite form. Let $(Z_i)$ be independent discrete variables, $U$ a nonempty set of coordinates with specified values $a_i$ of probabilities $p_i>0$. Let $R\ge0$ be integrable and measurable in the other coordinates. Let $G=\prod_j(1-I_j)$ for finitely many bad-event indicators, each using at most $w\ge1$ coordinates of $U$ and possibly other coordinates. For $H\subseteq U$ overwrite coordinates in $H$ by $a_i$ in the same original draw to obtain $G_H$. Then
$$E\left[RG\prod_{i\in U}(\mathbf1_{Z_i=a_i}-p_i)\right]=
\left(\prod_{i\in U}p_i\right)E\left[R\sum_{H\subseteq U}(-1)^{|U|-|H|}G_H\right].$$
A nonzero alternating sum forces a **single** overwritten configuration satisfying at least $\lceil|U|/w\rceil$ bad events with a private coordinate of $U$ each. Hence the absolute expectation is bounded by $2^{|U|}\prod p_i$ times $E[R\mathbf1_{\text{such a configuration exists}}]$.

## Why it works

One-coordinate centering gives a difference of forced and original values. Expand the avoidance product solely to infer existence. Every intersection missing some coordinate cancels. One surviving intersection covers all coordinates and occurs in one configuration. Minimize its cover by deletion. Each remaining event has a coordinate no other remaining event mentions.

**PROVED** companion calculation for the weighted graph. When a singleton's residue $a$ is uniform mod $p$, let $\nu(a)$ count active departures including returns, with $\nu(a_0)=2$ at its specified residue. Write $0<\beta\le1,\theta=\beta^2$. The multiplier $(\mathbf1_{a=a_0}-\theta/p)\beta^{\nu(a)}$ has mean
$$\frac{\theta}{p^2}\left[1-\theta+\sum_{a\ne a_0,\nu(a)>0}(1-\beta^{\nu(a)})\right].$$
**CHECKED.** Subtract $p-1$ unit terms from the off-residue sum. The two endpoint weights exactly cancel the order $1/p$ term. In Part II $\beta=1/2$.

## Limits

The absolute value goes outside the signed average. A private coordinate need not give an invertible arithmetic constraint. In the weighted version, losing either endpoint or conditioning on the singleton can reinstate an order $1/p$ term. The paper's counts of exceptional walks were not independently verified.

## Tried on

- Yang–Mills (2026-12-22) · ARGUED, open and worth testing. Under a product reference measure on links, a nontrivial single representation integrates to zero. Replace the scalar difference by subtracting an independent Haar resample. In a doubled slab expansion keep a common configuration for the bad plaquettes. Reject if the remaining Boltzmann factors still use every supposedly private link, or if witness cost fails to beat count uniformly in the cutoff. A group-specific recoupling gain would still be needed. [CHECKED · Equal Haar marginals can still give identity commutators](../work/openai/b00/commutator-test.md).
- ARGUED (2026-12-22) · Untested. In higher Chowla correlations test whether the extra shifted factors force many private congruences with a nonzero coefficient.
