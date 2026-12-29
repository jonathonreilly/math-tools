---
name: A fixed analytic match from anonymous distances
does: Promote pointwise coverage by unlabeled cross-distances to one distance-preserving branch.
use_when: An experiment identifies sets of pairwise observables but carries no consistent labels.
kind: rigidity
field: Inverse spectral theory
status: proved
checked: CHECKED by Codex on the product argument, diagonal restriction and polynomial extension. No formal replay or single-snapshot claim.
source: https://hexagonmath.org/2612.07513v1 proof of universal rigidity, analytic distance matching lemma. Related simultaneous alignment in https://hexagonmath.org/2612.07499v1 exact identification section · [TeX 19](../work/19.txt) lines 163, 224
found: 2026-12-27
---

## Statement

PROVED. On a nonempty connected open \(U\subset\mathbb R^n\), let \(a,b_1,\ldots,b_s:U\to\mathbb R^n\) be real analytic, with \(b_j(u)\) pairwise distinct at each \(u\). If for all \(u,v\) the squared distance between \(a(u),a(v)\) occurs among \(\|b_j(u)-b_k(v)\|^2\), there is one \(j\) giving equality everywhere with \(k=j\).

Application. For real symmetric zero-diagonal matrices \(A\) of known size and any full-support pair law of \(X,Y\in\mathbb R^n\) jointly, the support of the two spectra of \(H(X),H(Y)\), \(H(x)=A+\mathrm{diag}(x)\), together with the single correlated reading \(\mathrm{tr}\,H((X-Y)/\sqrt2)^2\), determines \(A\) up to permutation and diagonal signs.

## Why it works

CHECKED. Multiply all differences of candidate squared distances on \(U^2\). The product vanishes everywhere. The analytic identity principle forces one factor to vanish identically, and the diagonal forces identical branch indices. Likewise for several real polynomial signatures use a product over alignments of sums of squared discrepancies. Separate products could choose incompatible permutations.

The scalar infimum gives \(\mathrm{tr}\,A^2\), leaving half the squared input distance. The characteristic-coefficient map is proper by the trace-square identity and generically regular by a leading Vandermonde Jacobian. CITED Sard and local inversion give a common ball with finite exhaustive inverse charts. Matched distances align open inputs by a rigid motion using \(n+1\) affinely independent points. Polynomial continuation and the leading determinant \(\prod(z-x_i)\) force a permutation, and norms remove translation. Principal minors give edge magnitudes and chordless cycle products, then a spanning forest fixes signs.

## Limits

Complete support is ideal data. Smooth branches may switch at flat contacts. The reading must be correlated with the two masks.

## Tried on

- Yang–Mills (2026-12-27) · ARGUED. No direct gap use. A finite analytic identification of phase labels across sources would require exhaustive charts. Coalescing or infinitely many branches defeat this proof.
