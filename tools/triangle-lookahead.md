---
name: Charging missing triangle classes by distance
does: Reject a partial distance pattern by counting the distinct new triangles needed to reach a target order.
use_when: An extension problem has few global types but many local witnesses for each type.
kind: counting
field: Discrete geometry
status: proved
checked: CHECKED the ordered-pair capacities and the incidence divisor by hand.
source: https://doi.org/10.5281/zenodo.25651410 complete proof pp. 4–5, Lemma 9
found: 2026-12-26
---

## Statement

PROVED. A partial planar configuration \(Q\) with \(u\) counted triangle congruence classes is to extend to at least \(m\) distinct points with at most \(t\) classes and at most \(K\) collinear points. Either count all triangles or only nondegenerate ones. For each distinct side length \(a\) in \(Q\) let \(d_a,e_a\) count ordered pairs \((b,c)\) for which the unordered side multiset \(a,b,c\) occurs in a nondegenerate, respectively degenerate, triangle of \(Q\). Set \(r_a=2d_a+K-2\) if degeneracies are ignored, otherwise \(2d_a+\min(e_a,K-2)\). Necessarily
\[
 \sum_a \left\lceil (m-2-r_a)_+/4\right\rceil\le3(t-u).
\]

## Why it works

CHECKED. Choose one edge of each length. At most two points realize prescribed ordered distances to its ends, and at most one in a degenerate triple. A new class accommodates at most four points on that edge allowing both orders. Each new class serves at most three different lengths. Round up before summing.

## Limits

Use a valid collinearity cap for the final configuration. The condition does not decide simultaneous realizability. The computer enumeration and certificate collection were not checked.

## Tried on

- Yang–Mills (2026-12-26). ARGUED. No use seen. A Wilson configuration has no bounded number of side-length types.
- Erdős distinct distances problem (2026-12-26). ARGUED, untested as a finite filter. If the candidate distance palette still permits all triples, the incidence budget will be too large.
