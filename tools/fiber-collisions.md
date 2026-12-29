---
name: Finite witnesses for collisions in covering towers
does: Bounds the number of nontrivial lifts by a finite count even when the map has infinite fibers.
use_when: An iteration refines equality of images and unchanged fibers would give a forbidden section.
kind: local-to-global
field: Piecewise linear topology
status: proved
checked: Codex checked the clopen argument, finite PL sampling and a sharper partition count.
source: https://github.com/formal-math-library/quantum-topology/blob/4934c65b02a1a91fbdcd7ddc4a69bfd1e335ccbf/wiki/papers/dehn-lemma-loop-sphere.html §4, DQ 2.28–2.33
found: 2026-12-28
---

## Statement

**PROVED** double-cover step in [DQ 2.32](https://github.com/formal-math-library/quantum-topology/blob/4934c65b02a1a91fbdcd7ddc4a69bfd1e335ccbf/wiki/papers/dehn-lemma-loop-sphere-background.html). **CHECKED** covering version. Let $D$ be compact, $Y$ Hausdorff and $f:D\to Y$ continuous. Suppose a finite $Z\subset D$ has $Z^2$ meeting every connected component of $R_f=\{(x,y):f(x)=f(y)\}$. Given a covering $p:\widetilde Y\to Y$ with no continuous section over $f(D)$, and a continuous lift $g$ of $f$, the same $Z$ works for $g$ and
$$R_g\cap Z^2\subsetneq R_f\cap Z^2.$$
Iterate with these hypotheses on each new image. There are at most $|Z|-|f(Z)|$ such lifts.

## Why it works

In a local trivialization, equality of sheets is locally constant on the relation. Thus $R_g$ is a union of entire components of $R_f$. If no sampled coincidence separates, all fibers are preserved. Then $g$ factors through $f(D)$ continuously because a compact-to-Hausdorff surjection is quotient. This gives the forbidden section. Each strict split increases the number of blocks of the partition on $Z$, giving the stated bound without counting ordered pairs.

For a finite triangulated domain and a map affine on each simplex into a vector space, intersect each product of two simplices with the equality equations. Take both coordinates of one point from every nonempty convex intersection. They form a suitable $Z$.

## Limits

No global section on the ambient space is too weak. Restriction to a small image can trivialize the cover. The paper first shrinks to a neighborhood where triviality of the mod-two cocycle on the image forces triviality throughout. **CITED** that PL construction, the terminal disc theorem and disc descent were not verified here. A finite sample without the component property need not see a split.

## Tried on

- Yang–Mills (2026-12-28) — **ARGUED, failed for a direct refinement argument.** An SU(2) lattice refinement forgets continuous variables, so the sheet test is not locally constant. Even discretizing the labels would require a sample bounded across cutoffs.
