---
name: Rotating zero-sum separators on the moment curve
does: Produce sharp three-colour obstructions to convex hull intersection after adversarial deletions.
use_when: The colour word is periodic and separation amounts to prescribing signs of bounded-degree polynomials.
kind: construction
field: Discrete geometry
status: proved
checked: CHECKED the phase order, tolerance insertion and complementary crossing count.
source: https://arxiv.org/pdf/2612.40327v1 Theorem 1, (1)–(3), §§2–3.1, pp. 2–6
found: 2026-12-26
---

## Statement

**PROVED.** For $d\ge1,t\ge0$ integers, take distinct ordered points in $\mathbb R^d$ with all increasing $(d+1)$-tuples of the same nonzero orientation. Colour them cyclically $1,2,3$. The least number guaranteeing common intersection of the three surviving convex hulls after deletion of any at most $t$ points is
\[
3t+2\lfloor 3d/2\rfloor+3.
\]
For the lower construction more generally, if $r$ real polynomials of degree at most $d$ sum identically to zero and $F_j(u_i)>0$ at each point of colour $j$ in increasing parameter order, the cyclically coloured moment curve $(u,\ldots,u^d)$ has no common intersection. Any location where all but one polynomial are positive allows insertion of $rt$ points at the cost of $t$ deletions.

## Why it works

**CHECKED.** Read the coefficients as affine separators. A common point would make their sum positive. For three colours set $\omega=e^{2\pi i/3}$, $F_j=-\Re[\omega^j(-u+i)^d]$, $u=-\cot\theta$. Multiplying by $\sin^d\theta$ gives $-\cos(d\theta+2\pi j/3)$. Near $2\pi k/(3d)$, $0\le k\le\lfloor3d/2\rfloor$, the two positive colours cycle through $12,31,23$. Place a close pair in that order near each angle, from inside $(0,\pi)$ at endpoints. Insert a full number of colour cycles in one such neighborhood and delete the forbidden colour there. This preserves subsequent labels.

For the opposite bound discard every triple block touched by deletions. **CITED** strict simultaneous separation in the absence of a common point and the at-most-$d$ crossings property of each hyperplane on an order-type homogeneous path. Each two-edge piece containing three colours must go from a negative side to positive and from positive to a negative side, counting by plane. Edge-disjoint pieces would cost more than $3d$ crossings.

## Limits

Three equally spaced directions are special. Four antipodally paired directions cannot have three strictly positive projections. I did not check the later higher-dimensional constructions.

## Tried on

- **ARGUED — Yang–Mills (2026-12-26).** No ordered orientation condition on Wilson configurations is apparent.
- **ARGUED — tolerance thresholds for alternating Tverberg partitions (2026-12-26).** For larger colour counts first test whether a proposed polynomial path visits the required positive sign patterns before spending degree on tolerance.
