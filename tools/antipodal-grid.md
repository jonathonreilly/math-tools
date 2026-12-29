---
name: Antipodal grid obstruction to exact embeddings
does: Force a separate target coordinate for every intersection of two disjoint families using only distances.
use_when: A map need preserve distances on finitely many points but is free to be nonlinear.
kind: counterexample
field: Metric geometry
status: proved
checked: CHECKED by Codex, scalar sign, strict convexity, intersection count and a two-point saving
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Subpolynomial-dimension-reduction-in-Lp-September-23-2026/paper.pdf §8, quadratic obstruction to exact embeddings
found: 2026-12-26
---

## Statement

**PROVED** For real \(1<p<\infty,\ p\ne2,\ k\ge2\), in \(\ell_p^{k^2}\) use the indicator vectors \(r_i,c_j\) of rows and columns of a \(k\) by \(k\) grid. The set consisting of zero and both signs of all these vectors has \(4k+1\) points. Any distance-preserving map up to a common scale to real \(\ell_p^d\) requires \(d\ge k^2\).

**CHECKED by hand · Extension here.** Delete \(-r_k,-c_k\). The same bound holds for \(4k-1\) points. Thus for every \(n\ge7\) some \(n\)-point set requires \(d\ge\lfloor(n+1)/4\rfloor^2\), by padding with distinct points.

## Why it works

**CHECKED** Translate and rescale the image so it is an isometry fixing zero. Strict convexity forces exact antipodes for all surviving pairs. For real numbers \(a,b\),
\[
 |a+b|^p+|a-b|^p-2|a|^p-2|b|^p
\]
vanishes if \(ab=0\), and otherwise has the sign of \(p-2\). Apply convexity or concavity of the \(p/2\)-power to \((a\pm b)^2\), then compare \((a^2+b^2)^{p/2}\) strictly with \(|a|^p+|b|^p\). Summing coordinates entails no sign cancellation. Hence zero defect detects disjoint supports. For **each pair within a family** at least one negative remains. This suffices to read both the sum and difference norms from distances and enforce pairwise disjointness of the image rows, and separately of the columns.

For **each cross pair** the difference distance alone has \(p\)-power \(2k-2\), strictly less than \(2k\), the sum of the individual norm powers. Disjointness is impossible even for the pair with neither negative present. A coordinate can account for at most one row-column intersection, so \(k^2\) coordinates are required.

## Limits

**CHECKED** For \(p=2\) the scalar expression always vanishes. At \(p=1\) the antipodal argument lacks strict convexity. The cross-distance relative deficit is only \(1/k\) in \(p\)-power. This proof gives no comparable obstruction at fixed distortion greater than one.

## Tried on

- **ARGUED** Yang–Mills (2026-12-26) · No direct use. The desired estimate is approximate, and the natural Hilbert exponent is the exceptional exponent of the test.
- **ARGUED** Optimal exact \(L_p\) embedding dimension (2026-12-26) · Open for the best leading coefficient on the evidence here. Try replacing the two disjoint families by a larger incidence pattern, checking how many forced incidences one target coordinate can realize before counting them.
