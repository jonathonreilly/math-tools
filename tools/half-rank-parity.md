---
name: Realizing four-sign correlations by half-rank layers
does: Replace a finite product of alternating parity constraints with an average of nonnegative two-variable weights.
use_when: A construction needs four-corner correlations without forcing a sign at any individual incidence.
kind: construction
field: Finite geometry and graph densities
status: proved
checked: Author of this entry checked the center parametrization, determinant signs, normalization powers and parity average by hand. The full singular estimate is unaudited.
source: §3.1 rank-layer limit https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/A-counterexample-to-Sidorenkos-conjecture-September-23-2026/build/sections/kernel.tex#L10-L85 | §4.1–2 restrictions and centers https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/A-counterexample-to-Sidorenkos-conjecture-September-23-2026/build/sections/transverse.tex#L196-L445 | §4.4 assembly https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/A-counterexample-to-Sidorenkos-conjecture-September-23-2026/build/sections/transverse.tex#L591-L645 | §5.2–3 chart and orbit mass https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/A-counterexample-to-Sidorenkos-conjecture-September-23-2026/build/sections/orbits.tex#L190-L283 | §6.3 gains https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/A-counterexample-to-Sidorenkos-conjecture-September-23-2026/build/sections/planted.tex#L331-L484 | §7.5 singular tail https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/A-counterexample-to-Sidorenkos-conjecture-September-23-2026/build/sections/tail.tex#L657-L724
found: 2026-12-22
---

## Statement

**PROVED.** Use the following fixed triples on \(0,\ldots,12\), in order, with one point variable per vertex and one center per triple.
\[
\begin{gathered}
(0,1,3),(0,1,9),(0,2,3),(0,2,9),(1,3,10),(1,7,10),\\
(1,7,12),(1,9,12),(2,3,4),(2,4,9),(3,4,11),(3,10,11),\\
(4,8,9),(4,8,11),(5,6,7),(5,6,11),(5,7,10),(5,10,11),\\
(6,7,12),(6,8,11),(6,8,12),(8,9,12).
\end{gathered}
\]
For every sufficiently large fixed even \(D=2r\), let \(X_i,Y_j\) be independent uniform symmetric \(D\times D\) matrices over \(\mathbb F_q\), \(q\) an odd prime. For \(\xi=\pm1\), let \(K_\xi\) be the indicator of rank \(r\) and determinant character \(\xi\) on the quotient by the radical, divided by its uniform probability. For any set \(B\) of corners \((i,j)\) with \(i\in j\) and signs on \(B\),
\[
 \mathbb E\prod_{(i,j)\in B}K_{\xi_{ij}}(X_i-Y_j)
 =\prod_{e:U_e\subseteq B}\left(1+\prod_{c\in U_e}\xi_c\right)+o_{q\to\infty}(1).
\]
Here \(e\) ranges over occurring point pairs and \(U_e\) is their four corners on the two containing faces. The error is uniform over these finite choices. Reversing all differences gives the same conclusion.

## Why it works

**CHECKED.** For invertible \(B_0=X_1-X_2\) and rank-\(r\) \(A=X_1-Y\), rank \(r\) of \(B_0-A\) is equivalent to \(AB_0^{-1}A=A\) by complementary images. A basis adapted to those images gives
\(\chi(\det B_0)=\chi((-1)^r)\xi_1\xi_2\).
For a third point put \(B_1=X_1-X_3\), with all point differences invertible. A center is specified by an \(r\)-plane with basis columns \(P\) isotropic for \(B_0^{-1}-B_1^{-1}\), with \(P^TB_0^{-1}P\) invertible. Indeed \(A=P(P^TB_0^{-1}P)^{-1}P^T\). Check the sign of this restriction as well as all pair matches.

**PROVED.** On a match the difference form splits. There are \(2q^{r(r-1)/2}(1+O(q^{-1}))\) maximal isotropic planes. About half have the desired restriction sign in averaged absolute error. Two restrictions become independent off their shared block after conditioning on it, and singular shared blocks cost \(O(q^{-1})\). For \(b(n)=n(n+1)/2\) each signed layer has mass \((1/2+O(q^{-1}))q^{-b(r)}\). Thus \(r(r-1)/2-b(2r)+3b(r)=0\) leaves factor 8 on a triple match and the two-point calculation gives 2. [Joint signs](minor-signs.md) become independent. Averaging one fair pair sign across the two faces leaves the displayed four-sign factor, or one if only one face tests the pair.

**PROVED.** For singular differences pass to graphs as Lagrangian planes. Normalized center averages are likelihood ratios of sampling points through a common center versus independently, constant on each ordered orbit. Divide by an individual orbit mass, since a dimensional profile may contain several orbits. [Exposure bounds](profile-exposure.md) and [span counts](strict-span.md) control the weighted exceptional contribution.

## Limits

**ARGUED.** For arbitrary triple systems the singular contribution needs a fresh proof. The transverse dimension threshold 12 and the residual bound \(D>1641\) do not suffice by themselves for the full theorem. No simultaneous dimension and field limit is justified. I checked the local reduction, without auditing every lift count or the full coercivity calculation.

## Tried on

- ARGUED · Yang–Mills (2026-12-22) — No direct use. The rank constraint and independent large-field limit supply the parity relation. A center sign in a Wilson measure has neither property. Test any analogy on a single triple before multiplying its errors over a lattice.
