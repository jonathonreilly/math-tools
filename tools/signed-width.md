---
name: Signed closure and incident gap charges for polygon width
does: Reduce near-optimal width to a finite sign filter and a derivative bound on independent angular deficits.
use_when: The difference polygon nearly saturates a disk bound and radial errors overwhelm a uniform derivative allowance.
kind: rigidity
field: Convex geometry
status: proved
checked: Codex checked the slack estimate, sign pairing and integrated charge rule by hand. Enumerations were not replayed.
source: https://doi.org/10.5281/zenodo.25646530 §§2–5, pp. 1–4 and https://doi.org/10.5281/zenodo.25646785 §§2–5, pp. 1–4
found: 2026-12-26
---

## Statement

PROVED. For a convex polygon \(P\) with at most \(n\) vertices, diameter at most one and minimum width \(w>0\), put \(g=2\arccos w,\ \alpha=g/2\). Suppose \((n-1)g<\pi\). The vertices \(z_j=r_je^{i\phi_j}\) of \(P-P\) can be listed with \(z_{j+n}=-z_j\). For \(0\le j<n\) set
\[
 p_j=g-(\phi_{j+1}-\phi_j),\quad d_j=\alpha-\arccos(w/r_j),\quad S=ng-\pi.
\]
Then \(p_j\ge d_j+d_{j+1}\ge0,\ \sum p_j=S,\ 1-r_j\le d_j\tan\alpha\). Some signs \(c_j=\pm1\) satisfy \(\sum a_jz_j=0\) for \(a_0=-c_{n-1}-c_0,\ a_j=c_{j-1}-c_j\) otherwise. For \(u_j=e^{ij\pi/n}\),
\[
 |\sum c_j(u_{j+1}-u_j)|\le(2+\pi/2+\tan\alpha)S.
\]

## Why it works

CHECKED. The difference body lies between disks of radii \(w,1\). An edge normal gives the two endpoint angle bounds, forcing all \(n\) unoriented directions. Merge the edge lists of \(P,-P\), pick the original signs and sum by parts. The angular errors relative to regular positions have range at most \(S\) by summing consecutive deficits. Recenter to pay at most \(\pi S/2\) in chord rotation and \(2S\) in gap changes. Radial cost is at most \(2\tan\alpha\sum d_j\).

For even \(n\), pair signs at \(j,n-1-j\). After removing the common chord factor, real and imaginary coefficients are their difference and sum against cosine and sine. Exactly one is nonzero. Enumerate signed ternary cosine sums and join reflected complementary supports. Linearizing angles with \(\phi_0=0\) gives errors \(j\sum p_i/n-\sum_{i<j}p_i\). Bound the quadratic remainder by \(S^2\sum|a_j|/2\) plus the radial budget. A linear projection with minimum above this error on the deficit simplex excludes the code by checking only vertices.

For a surviving code project closure onto a chosen radius. If at unit radii the projection is \(H\) at zero deficits and its partial derivatives along the segment to the true deficits are at least \(b_j\), assign every potentially lowering radial term to a distinct incident gap. Its price is at most \(2\tan\alpha\,p_j\). Thus \(0\ge H+\sum(b_j-2\tan\alpha\,1_{\rm assigned})p_j\). Reverse the projection if needed.

## Limits

At 32 vertices the selective charge saves weak derivatives. At 64 the outer terms are first bounded by cosine concavity. These tests do not alone prove either numerical optimum. Both exhaustive sign searches, interval signs and the 32-vertex equality classification remain unchecked here.

## Tried on

- Yang–Mills (2026-12-26) ARGUED. No direct use. A local loss assignment needs positive derivative margins and nonnegative deficits with a common small sum.
- Maximum width for powers of two (2026-12-26) ARGUED, open for further sizes here. Test the signed chord residual before optimizing radii, then try to match adverse terms to incident gaps with remaining margin.
