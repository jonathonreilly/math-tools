---
name: Bilinear norm from a dimension-order sphere moment
does: Replace the maximum norm of a complex bilinear map by a finite coefficient sum within a fixed factor.
use_when: A frequency packet has a small input dimension and cancellation must survive taking a supremum.
kind: bound
field: Harmonic analysis
status: proved
checked: Codex checked the maximizing monomial and the binomial loss for arbitrary Hilbert output.
source: https://hexagonmath.org/2612.09441v1 §4 Recovering a finite norm from a moment, lines 620–656
found: 2026-12-29
---

## Statement

**PROVED.** Let \(B:\mathbb C^m\times\mathbb C^n\to H\) be complex bilinear into a complex Hilbert space, m,n positive. Write M for its maximum on the two Euclidean unit spheres. With \(d=m+n\) and independent uniform sphere points X,Y,
\[
 2^{-3/2}M\le F=(\mathbb E\|B(X,Y)\|^{2d})^{1/(2d)}\le M.
\]
In the expansion retain only balanced monomials \(X^u\bar X^uY^v\bar Y^v\). Weight them by \(\prod u_i!\prod v_j!/[(m)_d(n)_d]\), with rising factorials, to get \(F^{2d}\).

## Why it works

**CHECKED.** Independent phase rotations kill the other terms. The weights follow by dividing Gaussian monomial moments by the radial moments. Project the output onto the maximizing direction and rotate the maximizing inputs to first coordinates. The d-th power of this scalar polynomial has coefficient of modulus \(M^d\) at \(X_1^dY_1^d\). Orthogonality gives a lower bound on the moment of \(M^{2d}\) divided by \(\binom{m+d-1}d\binom{n+d-1}d\le2^{3d-2}\).

## Limits

The factor is uniform but the degree grows. For rank-one maps in increasing dimension any fixed moment misses the norm. The application summing packets requires separate overlap bounds.

## Tried on

- Yang–Mills (2026-12-29) — ARGUED · Open. On nested finite spaces of centred full-field words with Gram-orthonormal bases use \(B(x,y)=x^T A y\) for the compressed positive time shift A. A uniform \(F<2^{-3/2}\) with slack implies contraction on the dense union. First check whether the moment can be bounded at order twice the dimension without a dimension-dependent estimate. The map with only one nonzero diagonal entry kills fixed-order substitutes. No such Wilson bound was obtained.
