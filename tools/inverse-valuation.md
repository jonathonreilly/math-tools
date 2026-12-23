---
name: Complementary cyclic valuations
does: Bound one discrepancy by pairing opposite character residues.
use_when: A cyclic action is free in codimension one and a one-sided discrepancy interval is excluded.
kind: algebraic
field: Algebraic geometry
status: claimed
checked: Scan author checked the smooth five-coordinate example only
source: Hexagon 2612.04600v1 [Shutao Bi, §1, Theorem 1.2](https://hexagonmath.org/pdf/2612.04600v1#page=3) [2026-12-20 L392–399](https://github.com/jonathonreilly/qubit-lattice-axiom-framework/blob/claude/ym4d-hard-route/.claude/science/physics-loops/ym4d-hard-route-20261030/library/prior/arxiv-scan-2026-12-20-astra63.md#L392-L399)
found: 2026-12-20
---

## Statement

The preprint states that on a Gorenstein klt variety in dimensions two through five, for an order-$r$ automorphism generating an action free in codimension one and a fixed-locus component, there are two positive integral multiples of divisorial valuations centered there. Their values on weight-$j$ eigenfunctions are congruent to $j,-j$ modulo $r$ and their log discrepancies sum to at most $r$ times the component codimension.

## Why it works

In smooth diagonal coordinates take positive residues for each nontrivial normal character and its inverse. Each pair sums to $r$. A monomial valuation minimizes the exponent dot product, preserving the common residue on eigenpolynomials. For $(1,-1,1,-1,1)$, $r\ge3$, costs are $2r+1,3r-1$.

## Limits

The singular extension is unverified here. Excluding $(2,2+s]$ for the smaller normalized cost $2+1/r$ would force $r<1/s$ in the example.

## Tried on

- Yang–Mills mass gap (2026-12-20): Failed for the SU(2) center. Its nontrivial character is self-inverse and parity leaves arbitrarily large representations.
