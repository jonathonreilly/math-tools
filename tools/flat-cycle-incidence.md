---
name: Specializing a prescribed image of a cycle class
does: Extend a flat linear condition satisfied by algebraic cycles on a sufficiently large locus to every fiber.
use_when: Witness cycles vary with no chosen family and the subspace of interest can jump at special points.
kind: local-to-global
field: Complex algebraic geometry
status: proved
checked: CHECKED by Codex on the incidence, countability, coefficient retention and Baire steps, comparing two proofs of flatness.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Algebraic-Kuga-Satake-correspondences-and-Hodge-conjectures-on-a-K3-quadratic-locus-September-30-2026/paper.pdf §8.1 and https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/A-Conditional-Reduction-for-Algebraic-Kuga-Satake-Correspondences-September-10-2026/paper.pdf §5.1–5.2
found: 2026-12-26
---

## Statement

PROVED. Let $p:X\to B$ be smooth proper holomorphic, of pure relative dimension $n$, with a closed embedding over a connected coordinate ball $B$ in $B\times\mathbb P^N$. Fix $0\le r\le n$, rational local systems and a morphism $L:R^{2r}p_*\mathbb Q\to V$ with flat target section $\tau$ of $V$. The locus where some rational codimension-$r$ algebraic cycle $Z_b$ on $X_b$ satisfies $L_b[Z_b]=\tau_b$ is a countable union of closed analytic sets. If it contains a nonempty open subset, or escapes every countable union of proper closed analytic subsets, it is all of $B$. One proper parameter space of successful cycles then covers $B$ with fixed rational coefficients and Hilbert polynomials.

## Why it works

PROVED. For each Hilbert polynomial of degree $n-r$, impose subscheme containment in $X_b$ on the projective Hilbert scheme by restricting high-degree generators of the ambient ideal. Form all finite fiber products with fixed rational coefficient lists, including the empty list. Flat universal subschemes supply the top cycles with generic lengths.

CITED Hilbert boundedness, the leading Chern character formula and Remmert's theorem. To see constancy over singular parameters, resolve the universal sheaf on the smooth relative ambient space by vector bundles. Flatness of successive kernels over the base and regularity of the fibers give a locally free syzygy after at most $n$ steps. The leading character restricts to the top cycle class, hence is locally constant in the marked system. The conditional paper instead resolves the algebraic parameter components first and uses successive flat Cartier cuts in codimension two.

CHECKED. On each connected component the entire equality is constant, including the coefficients. Components are open by local connectedness, countable by second countability and closed, so properness survives restriction. Their images are closed analytic. If all were proper they would be nowhere dense. Baire excludes this on any open ball. For K3 surfaces take $L$ to be the action on a **fixed** perpendicular to the polarization lattice. Only after specialization restrict to the smaller transcendental space. This avoids treating a jumping space as flat.

## Limits

A dense countable set may lie in a countable union of points. Hodge type alone supplies no successful parameter. Surjectivity gives neither a section nor an effective degree bound. I did not reprove the cited analytic or intersection theory.

## Tried on

- Variational Hodge conjecture (2026-12-26). ARGUED useful once actual cycles exist on a nonmeagre locus. A single special Hodge fiber fails the premise.
- Yang–Mills (2026-12-26). ARGUED no direct use. A cutoff sequence is countable, and a scalar inequality has no identified proper analytic space of flat witnesses.
