---
name: A four-mass test before estimating five compressions
does: Use five squared Hilbert–Schmidt masses to decide when five compressed fourth-trace estimates cannot improve a single estimate.
use_when: Each of five projections removes a different sector and the top eigenvector is unknown.
kind: comparison
field: Positive operators
status: conditional
checked: CHECKED by hand for the operator argument, Lean kernel for the threshold and scalar implications
source: Derived here for a variant of the frame argument in https://arxiv.org/pdf/2612.35727v1 Eq. A4 p. 12 and the overlay in https://arxiv.org/pdf/2612.35684v1 Appendix B p. 7
found: 2026-12-26
---

## Statement

CHECKED by hand. For any nonzero positive Hilbert–Schmidt \(A\) and five orthogonal projections \(P_r\) with \(\sum_r P_r\le I\), set
\[
 Q_r=I-P_r,\quad C_r=Q_r A Q_r,\quad
 R=\|A\|^2\operatorname{Tr}A^2,\qquad
 B=\sum_r b_r^2\operatorname{Tr} C_r^2,\quad b_r\ge\|C_r\|.
\]
Before attempting any norm estimates, compute
\[
 m_r=\frac{\|P_r A\|_{\rm HS}^2}{\|A\|_{\rm HS}^2}.
\]
If the **four largest** \(m_r\) sum to at most \(4/5\), then \(125B\ge256R\). Thus the compressed estimate \((125/256)B\) for \(\operatorname{Tr}A^4\) cannot improve the unsplit bound \(R\). The same rejection holds if for even one unit top eigenvector \(v\) the four largest \(p_r=\|P_rv\|^2\) sum to at most \(4/5\).

## Why it works

For positive eigenpairs \((\lambda_i,v_i)\), write \(q_{ir}=\|P_r v_i\|^2\). With weights \(w_i=\lambda_i^2/\operatorname{Tr} A^2\) we have \(m_r=\sum_i w_i q_{ir}\). The nonzero spectrum of each compression is that of \(A^{1/2}Q_r A^{1/2}\). Bound its norm from below on \(v\) and its squared Hilbert–Schmidt norm by the sum of squared diagonal entries in the eigenbasis of \(A\). Then
\[
 \frac B R\ge\sum_{i,r}w_i t_{ir}^2,\quad t_{ir}=(1-p_r)(1-q_{ir}),\qquad
 \sum_{i,r}w_i t_{ir}=5-U,\quad U=\sum_r(m_r+p_r-m_rp_r).
\]
If \(a=\min m_r\), then \(U\le\sum m_r+(1-a)\sum p_r\le1+\sum m_r-a\). The same inequality holds with \(m,p\) exchanged. Either rejection condition forces \(U\le9/5\). Sum \(625t^2+256\ge800t\), the square \((25t-16)^2\ge0\), with the weights above to get \(125 B\ge256R\).

## Limits

Passing this screen is necessary for a strictly smaller estimate, with no guarantee of a small trace. Even without the screen, \(U\le2\) and Cauchy–Schwarz give \(B/R\ge9/5\). Hence the best possible relative improvement is bounded by a factor \(256/225\). This strategy by itself cannot absorb a loss diverging with the cutoff. Estimating \(B\) by a more accessible integral could still be useful.

CHECKED [Screen.lean](../work/2026-12-23/b05/Screen.lean) verifies the tangent, weighted implication after summation, removal of the smallest mass and comparison with the scalar budget. Kernel log gives the axioms. The operator proof is by hand.

## Tried on

- **Wilson transfer (2026-12-26) — CHECKED negative tests.** The [singlet bound](gauge-projection-loss.md) on the original links already gives \(\sum p_r\le5/8\). Under the hypotheses of the [forced Haar test](haar-witness.md), a simple ground state and a common top wedge give \(p_r\le1/8\) for each \(r\). The forced Haar argument itself allows degeneracy by choosing the top wedge separately.
- **Change the averaging measure (2026-12-26) — ARGUED, untested.** On the spanning-tree variables take \(h>0\) with \(h^2\) the normalized spatial Wilson density relative to Haar. Push product Haar to \(h^2\,d\mu\) by an a.e. invertible map \(\Phi\), for instance by successive conditional distribution functions in angular coordinates. Then \(Uf=(f/h)\circ\Phi\) is unitary and sends \(h\) to one. Apply the [five averages](matching-frame.md) to \(\wedge^2(UKU^*)\). This changes the physical marginals fixed by the averages. The spectral target and the frame bound stay unchanged. First test the four largest masses by integrating the projected kernel squares. Reject if their sum is at most \(4/5\), or if the proposed construction still forces one Haar plaquette per projection. No estimate of these masses, preservation of locality, or approximation of the vacuum by \(h\) is assumed.
