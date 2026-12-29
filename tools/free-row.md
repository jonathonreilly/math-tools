---
name: Scalar compression by a row of free translations
does: Turns a projection with small unnormalized matrix trace into a scalar projection of the same trace after adjoining free generators.
use_when: A small nonzero projection exists only after matrix amplification and the group may be enlarged.
kind: construction
field: Reduced group algebras
status: proved
checked: CHECKED by Codex for both cancellation costs, inverse bound and trace convention. Construction of the input projection separate.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/A-Torsion-Free-Counterexample-to-the-Kadison-Kaplansky-Projection-Conjecture-September-23-2026/paper.pdf §2, scalar compression after a free product
found: 2026-12-28
---

## Statement

PROVED. Let \(\Lambda\) be a discrete group with identity trace \(\tau\) and \(p=p^*=p^2\in M_N(C_r^*(\Lambda))\). Suppose \(0<a=\sum_j\tau(p_{jj})<1/2\). In \(K=\Lambda*\mathbb F_N\) let \(U\) be the row of left translations by the \(N\) free generators \(t_j\). Then
\[
 pU^*Up\ge(\sqrt{1-a}-\sqrt a)^2p,\qquad
 e=Up(pU^*Up)^{-1}pU^*
\]
is a scalar projection of trace \(a\) in \(C_r^*(K)\), using the inverse in the \(p\)-corner. Finite generation and torsion freeness pass from \(\Lambda\) to \(K\).

## Why it works

Decompose the regular representation over \(\Lambda v\) where \(v=1\) or begins with a free letter. For \(\xi=p\xi\), write \(m_v=\|\xi|_{\Lambda v}\|^2\) and \(a_j=\tau(p_{jj})\). Projection and Cauchy–Schwarz give \(|\xi_j(v)|^2\le a_jm_v\). A cancellation in slot \(j\) requires initial letter \(t_j^{-1}\), uniquely determining the slot. Thus the bad input has squared norm at most \(a\|\xi\|^2\), and the other inputs have disjoint images.

CHECKED. At output \(h\), the bad terms have squared sum in modulus at most \(a\sum_{j\ {\rm bad}}m_{t_j^{-1}h}\) by weighted Cauchy–Schwarz. Each such representative occurs once over all \(h,j\). This also bounds the bad output by \(\sqrt a\|\xi\|\), with no factor \(\sqrt N\). Subtract from the good norm. Polar normalization of \(Up\) gives a rectangular partial isometry. Cyclicity summed over slots gives the trace.

## Limits

The estimate degenerates at \(1/2\). Dividing the trace by \(N\) spoils the hypothesis. The projection lives in the enlarged algebra. The argument supplies no descent.

## Tried on

- Yang–Mills (2026-12-28) — ARGUED. No direct use. Wilson path relations allow the same output from several words without free cancellation. Test two paths around one plaquette before attempting a row estimate. Open only for a model with a separate bounded collision estimate.
