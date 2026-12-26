---
name: Recovering marked points from the normalized graph of a discriminant
does: Reconstruct a positive-genus curve and its marked set from a variety with a generically rational fibration.
use_when: The base map is lost under isomorphism and the exceptional fibers only appear after normalization.
kind: rigidity
field: Algebraic geometry and Higgs bundles
status: proved
checked: CHECKED by Codex via factorization along rational fibers and the tangent rank at a marked residue.
source: https://arxiv.org/pdf/2612.40945v1 §4 Lemmas 4.1–4.2 and Proposition 4.3, §5, pp. 9–12
found: 2026-12-26
---

## Statement

PROVED in the framed Higgs setting. CHECKED reusable form over $\mathbb C$. Let $Y$ be an irreducible variety with a dominant rational map $\gamma:Y\dashrightarrow X$ to a smooth projective curve of genus at least one. Suppose $Y$ is birational over $X$ to $X\times\mathbb A^m$. Let a normal integral variety $I$ map finitely and birationally onto the closure of the graph in $Y\times X$. Suppose the scheme fibers $I_x$ are singular exactly at a finite set $D$. Then any isomorphism of two varieties $Y$ carrying such data induces an isomorphism of the curves identifying the reduced marked sets. No compatibility with the given rational maps is required. Here “two varieties” allows distinct data $(Y,X,I,D)$ and $(Y',X',I',D')$.

## Why it works

CHECKED. In product coordinates a rational map to another such curve is constant on each general affine fiber. Join two general points by a line, extend its map to the projective line by properness and apply Riemann–Hurwitz. Restricting to a general constant section gives the factorization. Apply this to an isomorphism and its inverse. Dominance makes the induced curve maps inverse, and smooth projective curves extend birational maps to isomorphisms. The product isomorphism carries graph closures to one another, hence also their normalizations. Singularity of each scheme fiber is preserved.

PROVED application. For stable framed Higgs bundles of rank at least two and arbitrary degree, genus at least two, nonempty reduced marking, take the closure of the critical values of the affinization. The incident singular point of the spectral curve gives the map, with torus factors harmless birationally. Away from the marking three jet conditions eliminate three coordinates. At a marked point, translate the residue matrix by the candidate eigenvalue. Two remaining equations are the last two characteristic coefficients. The determinant has zero differential at the zero matrix, so their codimension-two locus is singular there.

## Limits

The normal model must retain the map to the base. Normalizing the image alone can lose the fiber information. Rational curves as bases defeat the factorization. I did not audit the calculation of all regular functions or the critical-value identification.

## Tried on

- Yang–Mills (2026-12-26). ARGUED, no use seen. No intrinsic algebraic discriminant with this fibration has been identified for the real positive Wilson partition function.
