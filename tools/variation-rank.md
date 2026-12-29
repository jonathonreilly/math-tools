---
name: Order obstruction from commuting variations and their brackets
does: Bound the dimension of an orbit of infinitesimal variations by the least algebraic differential order.
use_when: Candidate symmetries preserve coefficients and commute with the independent-variable derivative.
kind: rigidity
field: Differential algebra
status: proved
checked: Codex checked the separant argument and why brackets also qualify.
source: https://hexagonmath.org/2612.06783v4 §6 alien Wronskian theorem part a and §2 abstract criterion
found: 2026-12-26
---

## Statement

PROVED. In a differential field $(L,\partial)$ of characteristic zero with constants $C$ and differential subfield $K$, let $Y$ satisfy a nonzero polynomial differential equation of order at most $n$ over $K$. For any collection of derivations of $L$ killing $K$ and commuting with $\partial$, include all their iterated Lie brackets. The $C$-linear span of their values on $Y$ has dimension at most the minimal such order $m\le n$.

## Why it works

CHECKED. Minimize the order and then the degree in the last jet of a relation $P$. Its last partial evaluates nontrivially, by minimality and characteristic zero. Every variation $v$ satisfies the same linear equation $\sum_{j=0}^m P_j(J_mY)\partial^j v=0$ by the chain rule. Brackets still annihilate $K$ and commute with $\partial$. An invertible Wronskian of $m+1$ solutions would annihilate a nonzero coefficient vector. The differential-field Wronskian criterion follows inductively by dividing by one nonzero function and differentiating the other ratios.

## Limits

Variations need not commute with one another. Distinct labels count only if the resulting functions are independent over the full constant field. A jump automorphism minus the identity need not be a derivation. The analytic construction of any proposed alien derivatives is separate. A small orbit is no converse.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED, no application to positivity of the spectral threshold. Independence of responses could disprove an assumed finite-order closure but supplies no trace bound.
