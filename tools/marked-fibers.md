---
name: Deleting marked points in large polynomial fibers
does: Controls common witnesses after pooling colors by deleting one incident edge for each bad marked witness.
use_when: A union bound over bases and values is expensive but exceptional incidences may be deleted.
kind: construction
field: Random algebraic hypergraphs
status: proved
checked: CHECKED interpolation, component rank and the first-moment deletion estimate by hand.
source: https://hexagonmath.org/2612.05742v1 §3, surjectivity and marking lemmas
found: 2026-12-22
---

## Statement

PROVED. On $n$ points in $\mathbb F_q^3$, $3376\le t\le n$, $3n^{1/3}\le q\le8n^{1/3}$ prime, one can retain at least $(n^5/200)h/q$ five-sets with no copy of the following configuration. Start with a triangle, enlarge each edge by two fresh private vertices, then append each of $t$ distinct common apices to all three four-sets. Here $h$ is the largest integer with $15^3 h^3<t$.

## Why it works

PROVED. For all degree-at-most-15 polynomials $g$ choose independent uniform scalars $c_g$. Color $e$ by $\sum_g c_g\prod_{v\in e}g(v)$. Fix an injected base. Its three polynomials in the apex variable are independent uniform. Indeed split any desired polynomial $g=u+(g-u)$, prescribing on the target four-set a common value of $u$ outside zero and the four values of $g$. On each other edge's private pair set $u$ to zero at one point and to $g$ at the other. Degree eight suffices by point interpolation. Each summand now gives a nonzero scalar multiple of itself supported on just the target coordinate.

CHECKED. Mark one apex $a$ first. Expose $P_i(Y)-P_i(a)$ successively. On a positive-dimensional component some coordinate is nonconstant, so its first fifteen powers minus their values at $a$ are independent. Containment has conditional probability at most $q^{-15}$. CITED affine Bézout bounds the component count by $15^3$ throughout. A fiber larger than $15^3$ thus costs at most $10125q^{-15}$. Among at most $n^{10}$ marks the expected losses are at most $10125n^5/27^5<n^5/1000$. Delete one incident edge per bad mark, then retain the $h$ most frequent colors. Every remaining base sees at most $h^3$ triples, each with at most $15^3$ apices.

## Limits

ARGUED. The private pairs are essential to the stated surjectivity proof. This sampling space is enormous. No efficiency claim or replay of the paper's formalization.

## Tried on

- Yang–Mills (2026-12-22). ARGUED. No direct use. Deleting rare configurations needs a relative partition-function bound across both tori.
- Hypergraph Turán problems (2026-12-22). ARGUED, open. Check for enough private vertices to isolate each coordinate before trying the same coloring.
