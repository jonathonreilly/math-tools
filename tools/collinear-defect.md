---
name: Eliminating a nonnegative defect by collinear capacity
does: Upgrade harmonicity only across separating planes to vanishing almost everywhere.
use_when: One insertion is harmonic outside the box of the others and pair collisions have a removable bound.
kind: rigidity
field: Euclidean fields
status: proved
checked: CHECKED by Codex (verifying the thin-cylinder potential and the order of the Harnack moves).
source: https://hexagonmath.org/2612.07484v1 §5, harmonicity lemma, line lemma and Wick induction
found: 2026-12-27
---

## Statement

PROVED (geometric step). Let $D\ge0$ be locally integrable and permutation symmetric on $(\mathbb R^d)^n$, $d\ge3,n\ge2$. Assume distributional harmonicity in each variable whenever a coordinate hyperplane strictly separates that point from the others. For other points in a common compact set with mutual distances at least $\delta>0$, require $D\le C_{\delta,K}(1+|x_1|)^{2-d}$ a.e., uniformly even near any single collision. Then $D=0$ a.e.

## Why it works

PROVED. In the source reflection positivity bounds a mixed moment with a Laplacian insertion by a square root involving the reflected two-point function. For a Newtonian limit the latter pairing vanishes across a plane. Lower bounds by each individual Wick pairing times the lower moment let one omit whichever pairing could be singular.

CHECKED. Average all but the first point on small balls of radius $\epsilon$ around distinct points on a coordinate line. Outside a cylinder of radius $\sqrt d\,\epsilon$ enclosing those balls the average is harmonic, uniformly bounded and decays. The integral of $|x-y|^{2-d}$ along the axis segment is bounded away from the line and at least of order $\epsilon^{3-d}$ near the cylinder boundary for $d>3$, or $\log(1/\epsilon)$ for $d=3$. Comparison on a slightly larger cylinder gives vanishing away from the line.

Order disjoint target balls by first-coordinate projections. Put the ordered source centers strictly to their left on a line missing the first ball. Move centers 2 through $n$ in order. The current small ball and its target are outside a **fixed** box enclosing the others, using a fixed upper radius on unmoved balls. The exterior is connected. Mean value and Harnack carry the small average to the target with constants independent of $\epsilon$. The final average no longer depends on $\epsilon$. Such products cover almost every configuration up to permutation.

## Limits

A signed defect cannot use this Harnack argument. A pole at a collision destroys the uniform bound. The spin correlation hypotheses and existence of the stated critical states were not audited.

## Tried on

- Yang–Mills (2026-12-27). ARGUED, failed as a general mechanism. A free massless field already has zero Wick defect. For composite fields test for collision singularities and for a nonzero separated Laplacian before attempting the reduction.
