---
name: Closing omitted shooting equations by conserved quantities
does: Prove all endpoint coordinates agree from a square shooting system and an interval minor.
use_when: First integrals make some equations redundant but the missing coordinates could follow a different branch.
kind: computation-to-proof
field: Validated dynamical systems
status: proved
checked: CHECKED the averaged Jacobian implication and the need for an interval hull by hand.
source: https://arxiv.org/pdf/2612.37210v1 Methods M3, p. 18 and §S5
found: 2026-12-28
---

## Statement

PROVED (abstracted from the four-integral case). Suppose two endpoints $x,y\in\mathbb R^m$ satisfy $B(y)=B(x)$ for $B$ a $C^1$ map to $\mathbb R^r$ on a neighborhood of their convex hull. They already agree outside a set $I$ of $r$ coordinates. If an interval matrix enclosing $D_I B$ along the segment consists only of invertible matrices, then $x=y$.

For a square residual $F$ of retained shooting and slice equations on a box $X=b+[-r',r']$ with positive radii, an explicit square $C$ and entrywise enclosure
$$|CF(b)|+\sup_X|I-CDF|\,r'<r'$$
suffice for one unique root in the box, assuming $F$ is $C^1$ there. Apply the endpoint test at that root.

## Why it works

CHECKED. The enclosure gives a strict contraction of $z\mapsto z-CF(z)$ into the box in the weighted maximum norm. It also forces $C$ invertible. The difference of integrals is the segment average of $D_I B$ times $(y-x)_I$. An interval box is convex, so it contains the average. In the spatial three-body problem energy and three angular momenta replace four closing equations.

## Limits

Pointwise nonsingularity does not certify the average. The map $(s,t)\mapsto e^s(\cos t,\sin t)$ has everywhere invertible derivative yet repeats after a turn. I did not replay orbit enclosures or the parameter-cell certificates.

## Tried on

- Yang–Mills mass gap (2026-12-28) — ARGUED. Could remove exact gauge redundancies in a finite certificate only with a uniform slice minor. A stabilizer at a symmetric field is a quick failure test. No full pressure argument seen.
