---
name: Removing spurious poles by contour moments
does: Joint holomorphy away from a moving point eliminates any pole of order at most two whose location cannot be holomorphic.
use_when: Two orderings cover everything except artificial intersections of moving coordinate lines.
kind: rigidity
field: Complex analysis of current correlations
status: proved
checked: Codex, both residue determinants in Lean (poleMoments), collision-center qualification by hand
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/The-Gaussian-free-field-limit-of-the-balanced-six-vertex-model-with-variance-multiplier-1-over-arcsin-c-over-2-September-23-2026/The-Gaussian-free-field-limit-of-the-balanced-six-vertex-model-with-variance-multiplier-1-over-arcsin-c-over-2-September-23-2026.pdf §6 · https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/The-Gaussian-free-field-limit-of-the-balanced-six-vertex-model-with-variance-multiplier-1-over-arcsin-c-over-2-September-23-2026/build/sections/06-chiral-gaussianity.tex#L778
found: 2026-12-22
---

## Statement

**PROVED.** Let \(U\subset\mathbb C^m\) be open, \(p:U\to D\) continuous into a disk and holomorphic on no nonempty open subset. Let \(F(z,w)\) be jointly holomorphic in \(D\times U\) off \(z=p(w)\), with at most a double pole in each \(z\)-slice there. It extends jointly across the graph.

For a hierarchy of symmetric holomorphic \(F_k\) with generic distinct spectators, suppose all other singularities in the first coordinate are true pair collisions of at most quadratic order, \(F_k\) decays at infinity, and at each true collision \(d=z_1-z_j\), \(d^2F_k\) extends jointly with value \(-\kappa F_{k-2}(\widehat{1,j})\) independent of the collision center. With \(F_0=1,F_1=0\), these hypotheses force Wick pairings with kernel \(-\kappa/(z_i-z_j)^2\).

## Why it works

**CHECKED.** Take a fixed small contour around the moving point for nearby \(w\). Its moments \(m_l=\oint z^l F\,dz/(2\pi i)\) are holomorphic in \(w\). For principal coefficients \(A,B\) of orders two and one they equal \(Bp^l+lAp^{l-1}\) (first moment index zero gives \(B\)). Then
\[
 m_0m_2-m_1^2=-A^2,\qquad m_0m_3-m_1m_2=-2pA^2 .
\]
If the first determinant is nonzero it stays so nearby and their ratio divided by two makes \(p\) holomorphic. Thus \(A=0\). Likewise \(B\ne0\) gives \(p=m_1/m_0\). The fixed contour Cauchy integral gives the joint extension. In the paper \(p=\Re z_j+i\Im z_h,\ j\ne h\).

At a true collision use center \((z_1+z_j)/2\) and difference \(d\). Symmetry enforces evenness. After subtracting the center-independent constant the numerator is divisible by \(d^2\). Subtract all double poles and apply Liouville to the remainder, then iterate.

## Limits

A moving double-pole coefficient depending on the center can leave a simple residue with the other point fixed. A genuine holomorphic pole location can persist. The source obtains its center-independent coefficient by a two-scale operator limit, which I did not verify. Order bounds alone do not imply Gaussianity.

## Tried on

- **ARGUED · Yang–Mills (2026-12-22), no direct use.** Euclidean ordering boundaries need a jointly holomorphic continuation with isolated slice poles. A cut from continuous spectral mass violates that hypothesis.
- **ARGUED · Conformal invariance of lattice currents (2026-12-22), untested.** If two axial limits for another model agree on their overlap, try eliminating crossed-coordinate punctures before studying true collision coefficients.
