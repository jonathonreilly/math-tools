---
name: Splitting submodular tangents along a face
does: Separate coordinate groups of a limiting profile even when the observations lie on a lower-dimensional face.
use_when: The compared scales obey linear ties and the entropy profile can have a crease there.
kind: multiscale
field: Geometric measure theory and entropy
status: proved
checked: Codex checked the dyadic scaling of the mixed measures, the finite differences and a crease example.
source: [Manuscript](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Elliptic-capacity-propagation-and-Fourier-restriction-to-the-sphere-September-24-2026/Elliptic-capacity-propagation-and-Fourier-restriction-to-the-sphere-September-24-2026.pdf) §3, peeling at an affine sheet [TeX lines 631–750](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Elliptic-capacity-propagation-and-Fourier-restriction-to-the-sphere-September-24-2026/build/sections/02-entropy.tex#L631-L750)
found: 2026-12-22
---

## Statement

PROVED. Let $F$ be Lipschitz, coordinatewise nondecreasing and submodular on a full-dimensional convex locally polyhedral domain. Submodularity here includes nonpositive rectangular mixed differences for every admissible pair of distinct coordinate directions with positive increments. Take a relatively open patch $\Sigma$ of an affine subspace in a face. Work inside one stratum of fixed active constraints. Partition the coordinates into ordered groups. For each group except the last require a vector tangent to the sheet, zero on this group and strictly positive on every later coordinate, unrestricted on earlier ones.

At almost every $x$ for intrinsic sheet measure, **every** locally uniform limit of $(F(x+hu)-F(x))/h$ along a dyadic subsequence $h\downarrow0$ on the tangent cone is a sum of functions of the individual groups. If sheet displacement in each group is a fixed vector times a scalar linear form and the nonzero group forms are pairwise nonproportional, each summand is affine along its sheet displacement. A singleton moving nontrivially then has a constant partial derivative in the tangent interior.

## Why it works

PROVED. Mollify inside the domain. Put $\mu_{ij}=-\partial_{ij}F\ge0$ for $i\ne j$. For $i$ in a group and the specified vector $v$, integrate $-\partial_{iv}F$ on a translated sheet patch against a nonnegative smooth cutoff. Integration by parts along $v$ bounds this integral by the Lipschitz constant times the integral of the absolute cutoff derivative. Control earlier terms by symmetry and induction on slightly larger patches. Every later coefficient in $\sum_{j\ne i} v_j\mu_{ij}$ is strictly positive, bounding each cross term.

CHECKED. Average also over a compact set of offsets strictly inside the cone. The rescaled mixed derivative is $h\mu_{ij}(x+hu)$ for a smooth profile. The averaged mass is $O(h)$, summable on dyadic scales. Mollify at radius smaller than the offset margin times $h$ and enlarge the test compact to pass to measures. Positivity and countable exhaustion give zero mixed derivatives in every limit at almost every sheet center. On a convex interior the gradient in each group is constant along the other fibers, so one integrates on its convex projection and extends by continuity.

CITED intrinsic Rademacher differentiation makes the sum linear on the tangent sheet. To isolate one nonzero form, difference in directions killing each other form in turn while varying the chosen form. Add differences to kill the affine right side. The one-variable summand has a vanishing higher distributional derivative, hence is a polynomial. Global Lipschitz growth leaves degree at most one.

## Limits

CHECKED. For $F(x,y)=\max(x,y)$ on the diagonal the tangent retains the crease. The two coordinate forms are identical and no separating direction exists. Group proportional forms first. When all distinct forms are positive on a common vector, exposing successive extreme rays of their cone supplies the directions, provided the coordinate multiples in each moving group are positive. I did not check the source's regularization of entropy profiles.

## Tried on

- Yang–Mills (2026-12-22) — ARGUED, untested. Consider entropies of nested measurements at two tied depths. First check submodularity on the same probability law and a separating direction. The log partition function itself has no such sign supplied here. A first tangent also loses a bounded pressure remainder.
- Higher-dimensional projection and Kakeya questions — ARGUED, untested. Group the speeds that remain proportional on the entire binding face before seeking scalar projections.
