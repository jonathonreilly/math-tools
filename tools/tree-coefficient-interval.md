---
name: No missing coefficients in a two-weight tree minor
does: Certifies all intervening signs of a Laplacian minor from two extremal rooted trees.
use_when: A signed determinant can be put in directed Laplacian form with a single binary edge statistic.
kind: counting
field: Alternating links and enumerative combinatorics
status: proved
checked: Codex proved the directed exchange step using target-tree order and checked a degree-jump failure.
source: https://github.com/formal-math-library/quantum-topology/blob/4934c65b02a1a91fbdcd7ddc4a69bfd1e335ccbf/wiki/papers/crowell-murasugi-alternating-genus.html §4, DK 2.10 and §5, DK 3.9
found: 2026-12-28
---

## Statement

**PROVED** application in DK 2.10. **CHECKED** weighted version. For a finite directed multigraph without loops, fix root $r$ reachable from every vertex. Give edge $e$ weight $c_e(-t)^{b_e}$ with $c_e>0$ real, $b_e\in\{0,1\}$. Delete the root row and column of the outgoing Laplacian (diagonal sum of outgoing weights, negative adjacency off diagonal). In its determinant the exponents run through every integer from the smallest to the largest $\sum_{e\in T}b_e$ on spanning trees directed to $r$. The coefficient of degree $j$ has sign $(-1)^j$ there.

## Why it works

**CITED** directed matrix-tree expansion. At each degree all tree products have the same sign. **CHECKED** to turn one tree into another, process nonroot vertices in increasing distance from the root in the target tree. Replace just the outgoing edge by its target edge. Its new head already has its final path to the root, avoiding the changed vertex, so no cycle can form. Each step changes the degree by at most one. Connect the two extrema this way.

In the paper a coloring matrix supplies the two weights. For a connected alternating diagram the resulting breadth is crossings minus Seifert circles plus one. Comparing the determinant size of any spanning surface with the disc-and-band construction forces minimal genus.

## Limits

The matrix reduction and extremal degree formula are link-specific and were not rechecked. Arbitrary mixed signs allow cancellation. Even two parallel edges into the root with weights $1,t^2$ leave a hole. A filled interval alone does not imply log concavity.

## Tried on

- Yang–Mills (2026-12-28) — **ARGUED, failed as a sign cure.** A character expansion would first have to assign one sign to every configuration at each degree. Opposite recoupling signs at the same degree invalidate this route.
- Fox's trapezoidal conjecture for alternating knots (2026-12-28) — **ARGUED, open as a method.** To go beyond support one needs multiplicity bounds on exchanges. Test whether the first increasing level admits an injection into the next with the prescribed edge changes.
