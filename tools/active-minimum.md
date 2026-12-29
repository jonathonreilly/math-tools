---
name: Acceleration bound on a moving minimum
does: Control the right speed of a lower envelope using bounds only on currently minimizing trajectories.
use_when: The identity of the active constraint can switch infinitely often between prescribed events.
kind: bound
field: Classical mechanics and nonsmooth analysis
status: proved
checked: CHECKED the concavity subtraction and tie argument by hand.
source: https://doi.org/10.5281/zenodo.25651343 supplement S1, p. 6, Lemmas 3.1–3.2
found: 2026-12-26
---

## Statement

PROVED. For finitely many real \(C^1\) trajectories with locally absolutely continuous velocities put \(l=\min_i y_i\), \(w=\min_{y_i=l}y_i'\). Suppose \(k\ge0\) is locally integrable and \(y_i''\le k\) almost everywhere on each active set. Then \(w=l'_+\) is right continuous, \(w(t-)\ge w(t)\) in the interior and \(w(b)-w(a)\le\int_a^b k\).

## Why it works

CHECKED. Subtract a common \(U\) with \(U''=\sum_i|y_i''|\). The minimum of the resulting concave functions is concave, so the singular part of \(dw\) is nonpositive. On the contact set \(w=y_i'\) almost everywhere by differentiability of the envelope. At density points where both derivatives exist they agree, giving the absolutely continuous bound. For a separate instantaneous event the left slope is the largest incoming active speed. A nonincreasing mass-weighted active average at one lowest location supplies an outgoing speed no larger than it.

## Limits

At added events require positional continuity and the stated comparison of incoming and outgoing velocities. A bound on a fixed index alone is insufficient. Infinite families need further compactness.

## Tried on

- Yang–Mills (2026-12-26). ARGUED. No direct use seen. The free energy includes all modes, even those never active in a pointwise minimum.
