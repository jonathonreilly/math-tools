---
name: Paying for unmatched states in a symmetry sector
does: Bounds the full excited trace using the odd trace and a positive remainder after a rank-one subtraction.
use_when: A symmetry shift misses the vacuum or pairs only part of the excited spectrum.
kind: decay-and-gaps
field: Spectral theory, adapted from filtered character counts
status: conditional
checked: Reader derived the operator inequalities by hand. Lean 4.37.1 checked the finite rational pairing and budget arithmetic in this survey. The paper does not state this extension.
source: Inspiration only, §7, equal leading character lengths and slice injection https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/The-ordinary-double-point-gap-in-every-dimension-September-24-2026/paper.pdf (https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/The-ordinary-double-point-gap-in-every-dimension-September-24-2026/build/sections/07-bootstrap.tex#L267-L370)
found: 2026-12-26
---

## Statement

CHECKED · Conditional extension by the reader. Let \(\rho\) be positive trace class of trace one on a separable Hilbert space, commuting with a unitary involution. Assume a largest eigenvalue \(v\) occurs in the even sector. Write \(A,B\) for the even and odd blocks, \(b=\operatorname{Tr}B\), and \(a_j,c_j\) for the nonincreasing spectra of \(A\) **after deleting one copy of \(v\)** and of \(B\), respectively. Count multiplicities and pad by zeros. For \(k\ge0\), set
\[
d_k=\sum_j(a_j-kc_j)_+,\qquad s=1-v .
\]
Then
\[
 s\le (1+k)b+d_k\le(1+k)s,\quad
 d_k=\int_0^\infty\big(\#\{a_j>t\}-\#\{kc_j>t\}\big)_+\,dt .
\]
In particular, it suffices to find a contraction \(U\) from odd to even, any vector \(g\) in the even space, and a positive trace-class operator \(R\) with
\[
 A\le kUBU^*+gg^*+R.
\]
Then \(d_k\le\operatorname{Tr}R\). The rank-one vector does not have to be the vacuum.

## Why it works

CHECKED · At every threshold the two sorted superlevel sets are nested prefixes, so the unmatched count is their positive difference. Any other pairing loses at least that many. Integrate by nonnegativity and use \(a_j\le kc_j+(a_j-kc_j)_+\). Conversely \(d_k\le s-b\).

CHECKED · Put \(X=kUBU^*\) and \(Y=X+R\). Rank-one interlacing by the min–max principle gives \(a_j=\lambda_{j+1}(A)\le\lambda_j(Y)\) with indices starting at one. Also \(\lambda_j(X)\le kc_j\) since \(B^{1/2}U^*UB^{1/2}\le B\) and the nonzero spectra in the two factorizations agree. Thus
\[
(a_j-kc_j)_+\le\lambda_j(Y)-\lambda_j(X).
\]
Summing gives the trace bound. For fixed \(U\), one may take the positive part of \(A-X\), remove its largest eigenvalue as \(gg^*\), and use the rest as \(R\). If an even two-dimensional compression of \(A-X\) has smaller eigenvalue above the permitted trace of \(R\), that choice of \(U\) fails. Intersect the plane with \(g^\perp\) to see this directly.

CHECKED · The bound is sharp even if the ranks differ. Send the odd eigenvectors in order to the remaining even eigenvectors, truncating where the target runs out. Kill any unused domain vectors. Take \(g=\sqrt v\,e_0\) for a chosen even top eigenvector. In this basis take \(R\) diagonal with zero in that first slot and entries \((a_j-kc_j)_+\) elsewhere. Thus \(d_k\) is the minimum possible trace payment when \(U,g\) are free. This minimizer presupposes the spectral data one hopes to avoid.

## Limits

CHECKED · At \(k=2\), an exact match permits an energy increase \(\log(2)/D\) for weights proportional to \(e^{-DE}\). Counting high-energy dimensions with equal leading coefficients says nothing about \(d_2\). If \(v>2/3\), even a single match for the vacuum is impossible since \(2b\le2(1-v)<v\). Optimizing the exact expression over \(k\) alone cannot help. It is \(b+\sum_j\max(a_j,kc_j)\), minimized at zero. The only possible gain is an easier operator comparison for a particular \(k>0\).

ARGUED · The original paper proves a cyclic character count with a valuation shift. Interlacing, trace weights and the proposed Wilson comparison here are separate. No uniform remainder is established.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED, open. On each successive rectangular transfer take \(\rho=T^D/\operatorname{Tr}T^D\) and a spatial center flip \(J\). Then \(b=(1-\operatorname{Tr}(J\rho))/2\). At \(k=2\) try multiplication by the sign of \(\operatorname{Re\,tr}(W(PQ-QP))\) for a winding loop \(W\) and two based contractible loops \(P,Q\). Test a two-dimensional even compression first. With weights \(8,4,2,1\) a weighted sum of \(3b+\operatorname{Tr}R\) at most \(1/201\) suffices under the transfer assumptions in the survey. The odd trace alone fails on the explicit four-state example in coverage.md.
