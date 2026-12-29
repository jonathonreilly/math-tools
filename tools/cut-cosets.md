---
name: A low-degree parity separator with sparse Fourier support
does: Separate a positive disagreement function from low-degree squares and bound the cost of applying the separator to a mean-square approximation.
use_when: A local parity obstruction has odd total charge and the underlying incidence graph expands.
kind: bound
field: Sum of squares and matching complexity
status: proved
checked: CHECKED by Codex by the cut-sign triangle test, an edge-label count and a new mean-square error calculation. No finite cell threshold computed.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Exponential-PSD-rank-of-positively-shifted-matching-matrices-October-5-2026/shifted-matching-psd.pdf §5, parity functional and §6, matching application. The smaller support and error bounds below are derived here.
found: 2026-12-26
---

## Statement

PROVED · Let \(t\ge1000\) be even, \(d=100,\ D=\lfloor t/1000\rfloor,\ L=2^{99}\). Take a bipartite \(d\)-regular multigraph on \(t\) vertices with \(|\partial S|\ge\min(|S|,t-|S|)\) for every vertex subset. The paper constructs such graphs for sufficiently large even \(t\). Distinguish parallel edges. At each vertex the \(d\) incidence bits have given parity \(b_i\), with odd total parity. Work on the uniform product of the first \(d-1\) free bits per vertex. Degree counts blocks touched by a Walsh character. For every \(\epsilon>0\), put \(f=\#\{\text{edges with unequal endpoint bits}\}-\epsilon\). A functional \(\mathcal D\) has \(\mathcal D1=1,\ \mathcal D f=-\epsilon,\ \mathcal D(g^2)\ge0\) at degree \(\deg g\le D\). For \(0<\epsilon<1\), \(f\) is strictly positive. CITED · The construction adapts the Tseitin method of Grigoriev.

CHECKED · In place of the manuscript's \(L^t\) uniform-norm factor one can use
\[
 |\mathcal D h|\le M\mathbb E |h|,\qquad
 M=1+\sum_{j=1}^{2D}\binom tj2^{dj/2-1}\le2^{t/8}.
\]
This also gives \(\sqrt M\|h\|_2\) by Parseval.

## Why it works

PROVED · Map a frequency to the edge set with an odd number of selected incidences. At block degree \(\le2D\) give character value zero unless this set is a cut \(\partial S\). Choose the side of size at most \(2Dd\le t/5\) and give it sign \((-1)^{\sum_{i\in S}b_i}\). Higher degrees get zero. Expansion and connectivity ensure uniqueness. On degree-\(D\) indices the Gram matrix splits by cosets of the cut space. On each triangle the three small sides have symmetric difference with empty cut and size at most \(3t/5\), hence empty. The signs therefore factor as a rank-one positive Gram block. Resolving the last incidence at an endpoint toggles its entire star and contributes its parity sign. On an edge the resulting cut has the resolved endpoints as its small side. The two signs cancel. Every disagreement thus evaluates to zero despite their total being odd pointwise.

CHECKED · Extend a frequency to all incidences with last bits zero. When its edge set is \(\partial S\), toggle all incidences at vertices in \(S\). The resulting two bits agree at each edge and define an edge labeling. Conversely an edge labeling gives a frequency by adding the last incident label at each vertex to all its incident bits. The two complementary edge labelings give the same frequency. Outside a nonempty support \(U\) all incident labels coincide. Hence one bit per component of the induced complement and one per internal edge of \(U\) suffice. By connectivity and even degrees every complement component has at least two edges to \(U\). Thus there are at most \(e(U)+|\partial U|/2=d|U|/2\) bits, where \(e(U)\) counts internal edges. Quotient by complementation. For empty support count one. The number of surviving characters is at most \(M\). Bounding their coefficients by \(\mathbb E|h|\) gives the claim. In fact \(M\le2^{50(2D)}512^{2D}(1+1/512)^t\) by the binomial theorem. Its base-two exponent divided by \(t\) is at most \(0.118+1/(512\log 2)<1/8\), where \(\log\) is natural.

## Limits

The small-side sign is inconsistent for arbitrary high-degree products. The norm bound grows exponentially. Merely proving a small error in mean square without the exponential rate does not suffice.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED, possible obstruction only. For a proposed bounded-degree certificate in center signs check whether its test domain contains these independent parity blocks. Physical link signs around plaquettes satisfy further compatibility laws. Failure to realize the entire product domain invalidates the obstruction.
- Positively shifted matching matrices (2026-12-26) · CHECKED by hand. For even \(n\), use entries \(|M'\cap\partial U|-1+\rho\) on odd cuts and perfect matchings, \(0<\rho<1\). Fix an even cell size \(k\) for which [terminal averaging](terminal-averaging.md) holds with \(\theta\le2^{-4200}\), and take the largest even \(t\) with \(kt\le n\), large enough for the graph. Cells have one odd charge in total, here chosen as a single 1. Join paired terminals across cells by graph edges, keep other pairs internal and match the even remainder outside the cut. For every fixed local matching choice, averaging row factors realizes \(f\) exactly with \(\epsilon=1-\rho\). As in §6, compress to the span of column factors, maximize determinant on their convex hull and whiten by the maximizer. Its log-determinant derivative bounds every column trace by the dimension \(r\). Row traces are convex combinations of entries, hence at most \(n\).
  
  Suppose \(r\le2^t\). Use [product smoothing](gram-smoothing.md) with \(\lambda=2^{2000},\ \mu=2^{2075}\). Since \(L=2^{99}\), the two factors inside the old-coordinate bracket there are at most \(1+2^{-51},1+2^{-50}\). Also \(c(\lambda)\le1+2^{-200}\). Thus some matching has one factor of weighted Fourier mass \(\le n\sqrt r\,2^{t/64}\). Multiply on the right by the column factor's square root. The squared norm of the resulting function equals \(f\), and its discarded tail above degree \(D\) has mean square \(\le n r^{3/2}2^{t/64-2t}\le n2^{-31t/64}\) by Parseval. The squared norm of the truncation is a sum of allowed squares. Its mean absolute difference from \(f\) is at most \(3n2^{-31t/128}\) by Cauchy–Schwarz. Applying the support bound forces \(1-\rho\le3n2^{-15t/128}\). Thus a larger margin rules out this size. The paper chooses much smaller noise through its splitting constant. The replacement is still asymptotic and gives no practical \(k\).
