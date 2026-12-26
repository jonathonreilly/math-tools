---
name: Two boundary charges for a Dirichlet replacement
does: Remove excess closed-set length from the original minimizer using smooth auxiliary boundary data with arbitrarily short mismatch.
use_when: Weak competitors are available only for smooth exterior data and the original interface may be nonrectifiable.
kind: comparison
field: Free discontinuity problems
status: proved
checked: CHECKED by Codex by tracing which boundary sets each of the two comparisons must pay for.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Interior-regularity-of-planar-Mumford-Shah-minimizers-September-24-2026/Interior-regularity-of-planar-Mumford-Shah-minimizers-September-24-2026.pdf §2, Steps 1–5 in the rectifiability reduction (reductions.tex)
found: 2026-12-22
---

## Statement

PROVED. Let $\Omega\subset\mathbb R^2$ be bounded open, $g\in L^\infty$, $K$ relatively closed with finite length and $u\in L^2(\Omega)\cap W^{1,2}(\Omega\setminus K)$. Suppose the pair minimizes
$$
 \int_{\Omega\setminus K}(|\nabla u|^2+|u-g|^2)+\mathcal H^1(K)
$$
against changes supported in compact subsets of $\Omega$. Then $u\in SBV_{\rm loc}\cap L^\infty_{\rm loc}$, and $K$ agrees with the approximate jump set $J_u$ up to zero length. If $K$ is the support of its length measure, it is the relative closure of $J_u$.

CITED input. For a disk and compactly supported $C^1$ exterior data there is a bounded special bounded variation (SBV) minimizer charging its volume terms inside the disk and jumps on the **closed** disk. Closure of its jump set adds zero length there, including on the boundary.

## Why it works

Coarea for finite-length sets and polar integration give disks through any neighborhood with finite crack intersection on the circle and finite tangential energy. The equation $\Delta u=u-g$ gives $C^1$ traces off those points. The finitely many arcs have bounded traces by one-dimensional Sobolev embedding. Clip above both the trace and datum bounds in absolute value. Minimality forces the clipping to be inactive. On compact subsets cover $K$ by balls of vanishing maximum radius and bounded total radius. Setting $u$ to zero inside them costs bounded variation and vanishing area. The Cantor part cannot charge finite length, giving SBV.

On such a disk $D$ interpolate the circle trace and tangential derivatives across closed arcs $E$ of total length $\ell$ surrounding the exceptional points. Extend the new data smoothly to class $C^1$ and solve the weak problem. With $B_D(u)$ the bulk term, its minimum $J$ obeys
$$
 J\le B_D(u)+\mathcal H^1(J_u\cap D)+\ell
$$
by testing the original interior against the new exterior. Put the solution inside, splice the original exterior back and add the closed jump set in $\overline D$ and $E$ to $K\setminus D$. Traces agree elsewhere. Thus $B_D(u)+\mathcal H^1(K\cap D)\le J+\ell$. Send $\ell$ to zero and use a countable cover.

## Limits

The first error pays for the trace mismatch. The second inserts a closed exceptional set for Sobolev gluing. Large derivatives in the exterior interpolation cost nothing only because the bulk functional is interior. The cited boundary essential-closure result and the finite circle intersection are material assumptions of the argument.

## Tried on

- Yang–Mills (2026-12-22) — ARGUED, no direct use. A change of boundary data small in area need not be small in log partition function uniformly in the cutoff. Test one mismatched plaquette before adding seam estimates.
