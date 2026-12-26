---
name: One pressure shift for uniqueness on all products
does: Choose a common generic pressure offset so minimizers on every Euclidean extension split as products.
use_when: A minimization construction must agree with every translated product end although the initial minimizer is nonunique.
kind: rigidity
field: Geometric measure theory
status: proved
checked: CHECKED by Codex by recalculating both gluing errors and counting jumps. BV existence and slicing are inputs.
source: [Ordering and product uniqueness](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Positive-scalar-curvature-and-uniform-codimension-two-width-September-23-2026/build/appendices/minimizers.tex#L520-L588)
found: 2026-12-22
---

## Statement

PROVED · Take a countable collection of connected complete smooth Riemannian bases $E$, with smooth positive weights $\omega$ and smooth pressures $p_0$. On each $E\times\mathbb R^d$, $d=0,1,\ldots$, use the product metric, pulled back data and polynomial weighted ball growth. Assume for every shift in an open interval there exists a locally finite perimeter set minimizing weighted perimeter minus the integral of $p_0+c$ against weighted volume under all compact changes. Then outside a common countable set of shifts the minimizing phase is unique modulo null sets on every such space and equals the base minimizer times $\mathbb R^d$.

## Why it works

For arbitrary minimizers $A,B$ at $c_1<c_2$, compare inside a radius-$R$ ball with $A\cap B$ and $A\cup B$ respectively, retaining their own exteriors. Submodularity cancels the interior perimeter increases. For $V(R)$ the weighted volume of $(A\setminus B)$ inside, pressure saves $(c_2-c_1)V(R)$ while the two seams cost at most $2V'(R)$ by coarea for almost every radius. Polynomial growth forbids positive $V$ anywhere. Thus **all** minimizers at different shifts are ordered.

For each of countably many separating nonnegative compact tests, the open intervals between minimum possible integral (infimum) and supremum at different shifts are disjoint. Charge each nonempty interval a rational. Take the countable union over tests and products. Uniqueness forces translation invariance, first on rational translations then in local $L^1$. BV slicing gives a base phase. A strict compact base improvement copied on a side-$2L$ cube saves order $L^d$ for gluing cost $O(L^{d-1})$.

## Limits

No conclusion at a prescribed exceptional shift. Uniform growth is unnecessary across the family, but the volume contradiction is essential on each product. The initial radial step of the paper is separate.

## Tried on

- Yang–Mills mass gap (2026-12-22) · ARGUED No direct inference. A single exceptional coupling may be exactly the one of interest. Wilson configurations also lack the required union/intersection order.
- Phase coexistence in random-field models (2026-12-22) · ARGUED. A diagnostic for zero-temperature selection under a tunable field when ordered lattice comparisons survive. This cannot decide coexistence at zero field.
