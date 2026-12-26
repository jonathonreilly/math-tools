---
name: Greedy matching of reflected walks
does: Converts a guaranteed late reflection into a map with at most two preimages by exchanging conflicting cuts.
use_when: A planar path can be unfolded at many times but recording the chosen time loses a length factor.
kind: counting
field: Self-avoiding walks
status: proved
checked: Codex · Checked the greedy invariant, the exterior paths and the two applications. No computational enumeration.
source: https://hexagonmath.org/2612.07705v1 §§2–3, Lemmas 2.1 and 3.1 and Theorem 1.2, pp. 3–6
found: 2026-12-26
---

## Statement

**PROVED.** Fix ordinary or $45^\circ$ diagonal orthonormal axes of the square lattice, allowing signed permutations. In a family of length-$n$ nearest-neighbor self-avoiding walks starting at zero of positive horizontal width, assume each visits left, right, bottom sides of its own bounding rectangle at strictly increasing times and $\max x_i\ge x_0+b$, $b\ge0$. For each one can reflect a suffix about $x=x_i$ at $x_i\ge x_0+b$, after a left visit and before a bottom visit, preserving simplicity and giving at most two preimages per walk.

In particular for the uniform rooted walk with maximal Euclidean radius $R$ and endpoint distance $D$, $\Pr(R\ge16r)\le65^2\Pr(D\ge r)$ for $r>0$.

## Why it works

**CHECKED.** Put the rectangle in the first quadrant. Use cuts between the first left and last bottom visits giving simple quadrant reflections. Require an outgoing vertical edge (cut its midpoint) or equal vertical increments at a diagonal-axis cut. Split by vertical direction of the first right visit after that left visit. In each class process eligible prefix maxima chronologically, taking unused images whenever $x_i\ge x_0+b$. A fixed round has no conflicts since reflection at a specified time is an involution. Every unmatched walk retains all its later admissible suffix-maximum images of this direction, regardless of the height threshold on their horizontal coordinate. Indeed if $r_i s=r_j t$ with $i<j$ steals one, then $r_i t=r_j s$ by commuting the flips of horizontal increments. This latter image was still free for $s$ and $t$ agrees through $i$. The first right visit is both kinds of maximum.

The exchange must remain simple. Split the swapped path as $UVW$ at the cuts. Only $U,W$ can collide. At a last collision along $U$ they would close a simple polygon through both cuts. Reflect $U,W$ back and shift them slightly right and left respectively. The original simple paths and local monotonicity keep these escapes disjoint from the polygon after departure. One reaches beyond its right extent and the other the bottom boundary. Equal cut directions put one escape inside, contradicting Jordan separation.

## Limits

For the tail use 16 axis choices and two readings of time. A side at distance $\ge2r$ visited second or third among first side visits gives a cut with $b=r$ if $D<r$. Otherwise choose axes making both coordinates of a far point $>6r$. In the other axes at most one difference direction is distant, so arrange $Y-X<3r$ and all top visits have $X>3r$. Right and top occur first and last, with left between. Reverse if necessary, negate both axes and use $b=0$ to produce three distant sides. Each stage costs at most $1+64$. The planar escape argument does not extend automatically to spatial paths.

## Tried on

- Yang–Mills (2026-12-26) — **ARGUED, no direct use.** A reflected surface in four dimensions lacks the simple polygon separator. Test the exchange before counting images.
- Planar self-avoiding walk exponent $3/4$ — **ARGUED, open.** The comparison transports radial moment lower bounds to endpoints. Packing alone gives only the square root.
