---
name: Telescoping a continuum of random labels
does: Converts fixed-label asymptotics and a pairwise comparison into a density bound without assuming integrable errors or independent marks.
use_when: Many witnesses have distinct random labels, but estimates hold almost surely only at each deterministic label.
kind: counting
field: Random geometry and Busemann functions
status: proved
checked: CHECKED here by a bounded reverse Fatou argument and taking bin refinement before the toll limit.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/No-bigeodesics-in-planar-first-passage-percolation-September-24-2026/main.pdf — §5, label budget, §7, union perturbation argument, and §8, final filtering
found: 2026-12-22
---

## Statement

**PROVED** (§§5,8, abstract form). On sites $jl$, $j\in\mathbb Z$, $l>0$, take a stationary marking with probability $q$ and pairwise distinct marked labels in an interval of width $W$. Fix nested finite deterministic interval partitions separating all labels, with marked labels avoiding boundaries a.s. Fix $b>0$ and finite $S$. In each bin $I$ delete marks with another same-bin mark at distance $\le S$. Suppose for each bin there are random values $A_j^I=-|I|jl+o(jl)$ a.s. as $j\to+\infty$ with
$A_i^I-A_j^I\ge b$ for consecutive surviving marks $i<j$ in that bin. Then $bq\le lW$. Equal binwise marginal probabilities after each filtering suffice instead of stationarity.

## Why it works

**CHECKED.** Over $0,\ldots,N$ the maximum absolute error is $o(Nl)$ by splitting off a finite prefix. Telescope over the random first and last survivors to get $bm_N\le b+|I|Nl+o(Nl)$ for count $m_N$. Take reverse Fatou on $m_N/(Nl)\le2/l$, never on the errors. Sum over bins. Each site has finitely many neighbors in the fixed radius. Distinctness makes every marked site eventually survive, giving the bound by bounded convergence. Only then increase $b$, even if $S=S(b)$ is enormous.

**PROVED** the planar application takes the sum of two Busemann increments at opposite bin endpoints. Perturbations share random replacements, so on their union neither selected geodesic becomes cheaper to bypass. A common label would give common calibration at both ends. A detour using a raised edge near the other mark would have excess tending to zero. Undoing that raise in the first metric gives a strict improvement.

## Limits

The step from coinciding labels to a common Busemann pair needs the separate exceptional-label and fork arguments in §§4–6, not verified here. Identical labels can cause permanent deletions. A partition-dependent separation tending to infinity need not work.

## Tried on

- **ARGUED · Yang–Mills (2026-12-22), untested.** No direct fit. A linearly ordered parameter such as a twist angle does not by itself give distinct marks or a telescoping toll. Test first whether a single defect forces a one-sided difference of endpoint free energies uniformly over the other marked sites.
