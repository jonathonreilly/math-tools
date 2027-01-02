---
name: Poisson approximation with pinned path windows
does: Approximate all target-centered windows jointly by independent stationary marks with an explicit total variation cost.
use_when: Rare separated visits are needed together with their local history under pinning and avoidance.
kind: comparison
field: Probability
status: proved
checked: CHECKED by hand the bridge bound, the combination of constants and the zero-free-time case.
source: https://arxiv.org/pdf/2612.36796v1 Theorem 1.2 pp. 3–4, equations (23)–(29) pp. 8–9, §§5–6
found: 2026-12-29
---

## Statement

PROVED. Let a stationary two-sided finite-state irreducible chain have matrix $Q$, law $\pi$ at a site and coefficients $\psi(\delta),\chi$ as in [bridge avoidance](bridge-avoidance.md), with $\psi(\delta)=\max_{i,j}|Q^\delta_{ij}/\pi_j-1|$ and $\chi$ the maximal two-step midpoint probability divided by its stationary mass over possible endpoints and midpoint. Fix finite integer interval $\Theta$, a finite set $P$ of times pinned to specified states, every maximal run of $P$ meeting $\Theta$, and disjoint forbidden and target sets $F,T$. Condition on the pins and avoidance of $F$ on $\Theta\setminus P$, an event of positive probability.

For each $x\in T$ list in time order the full radius-$\rho$ windows centered at its hits in $\Theta\setminus P$, for integer $\rho\ge1$, including portions outside the horizon. Replace the counts by independent Poisson variables of means $|\Theta\setminus P|\pi_x$ and, given them, take independent windows from the original stationary law conditioned only on center $x$. For every integer $\delta\ge1$ the total variation error (supremum convention) is at most
$$106(M+|\Theta|\pi(T))\,[\psi(\delta)+(\delta+\rho)\chi\pi(F\cup T)],$$
where $M$ counts maximal runs of $\Theta\setminus P$.

## Why it works

PROVED. Buffer the pins and discard near-edge hits. Cutting at pinned sites separates runs. Use relative visitation estimates and a CITED Chen–Stein bound on indicators before attaching marks. Given all hits, the intervening path avoids the target elsewhere. Discard close pairs within $2\rho+\delta$ and reveal separated windows in order, paying for local avoidance and remote mixing per hit.

CHECKED. The mixing coefficients of the two hit terms add to $80+10=90$, local coefficients to $98+8=106$. The pin terms cost 5 and $4+2=6$. If smallness fails and $M>0$ the bound is at least one. If there are no free times both lists are empty.

## Limits

ARGUED. Strong short returns or fine-state concentration can make the estimate vacuous. I did not verify the full Chen–Stein constant chain or supplementary examples.

## Tried on

- Yang–Mills (2026-12-29) — ARGUED failed as a direct input. For a finite ground-state Markov transform with nonnegative spectrum, $\operatorname{Tr}Q^\delta-1\le\psi(\delta)$ by the diagonal test. The required mixing already controls the hard observable. The local bridge argument survives separately.
