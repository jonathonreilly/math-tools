---
name: One latitude for a conditioned random subspace
does: Dominate a direction sharing a random subspace with earlier samples by a full sphere and one random latitude.
use_when: Replica moments appear to spend a dimension for each previous draw.
kind: comparison
field: Integral geometry
status: proved
checked: CHECKED here by scalar density comparison, retaining a codimension factor. No audit of the final streaming constant.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Subsphere-methods-for-memory-sample-lower-bounds-in-noiseless-Gaussian-regression-September-27-2026/paper.pdf §5 two-component domination and proof of main theorem, with §§3 and 6
found: 2026-12-22
---

## Statement

PROVED · Let \(E\) be Euclidean of dimension \(D\), \(V\subset E\) of dimension \(1\le j<n<D\). Draw \(N\) uniformly among \(n\)-planes containing \(V\), then \(v\) uniformly on its unit sphere. Write \(\sigma_H\) for uniform probability on \(S(H)\), \(a=(n-j)/2,\ c=(D-n)/2\). Independently draw \(Z\sim{\rm Beta}(a,c)\) and \(e\sim\sigma_V\), then \(u\sim\sigma_{E\cap e^\perp}\) independently of \(Z\) given \(e\). Put \(\nu=\mathcal L(\sqrt{1-Z}\,e+\sqrt Z\,u)\). The paper proves
\[
 \mathcal L(v)\le 2^D(\sigma_E+\nu).
\]
CHECKED · One can use \(2^c\sigma_E+2^{c-1/2}\nu\). When \(D-n=1\), \(\nu\) alone is exact. If \(j=0\) or \(n=D\) simply use \(\sigma_E\).

## Why it works

PROVED · All laws are invariant under \(O(V)\times O(V^\perp)\). Compare just \(Q=\|P_{V^\perp}v\|^2\). The actual and ambient laws have beta shapes \((a,j/2)\) and \((a+c,j/2)\). The latitude has shapes \((a,c+(j-1)/2)\). Indeed its \(Q\) is the product of \(Z\) with an independent beta variable of shapes \((a+c,(j-1)/2)\), replaced by 1 at \(j=1\). This product law follows by splitting three independent gamma masses.

CHECKED · On \(Q\ge1/2\) the actual to ambient density ratio is at most \(Q^{-c}\). Below \(1/2\) the ratio to the latitude law is at most \((1-Q)^{-(c-1/2)}\), since both normalization ratios are at most one by the beta integral. This gives the smaller constants above and equality of the second pair of laws at \(c=1/2\).

PROVED · In an \(m\)-th moment, earlier independent draws in a common Haar plane leave a uniform plane containing their span by rotational invariance. At each draw reuse the same codimension-one latitude test. A radius penalty \(r^{-s}\) costs the extra factor \(\mathbb E Z^{-s/2}=B(a-s/2,c)/B(a,c)\) on the latitude term. The additional dimension loss in a regression block is one direction for the observed projection.

## Limits

Require \(s<n-j\) for this moment and \(m\le n\) for the iteration. The comparison is for nonnegative tests after averaging over the residual plane. Knowing its orientation can invalidate the argument.

## Tried on

- Yang–Mills (2026-12-22) · ARGUED · No direct transfer. After identifying SU(2) with the unit quaternions, test whether conditioning on staples leaves a uniform residual plane. A fixed nonzero linear tilt biases the sphere, and a general plane condition does not represent the interaction. Failed as an unconditional recipe.
