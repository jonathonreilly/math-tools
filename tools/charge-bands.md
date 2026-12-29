---
name: Eliminating low spectral bands by compact charge commutators
does: Force a low-energy compression to vanish when local charge errors decrease faster than the support cost grows.
use_when: Intermediate high energies can be filtered and two translation directions control a derivative by a quadratic commutator.
kind: decay-and-gaps
field: Axiomatic quantum field theory
status: conditional
checked: Codex checked the finite-difference estimate, filter widths and scalar induction by hand. Domain and charge inputs not verified for Yang–Mills.
source: https://zenodo.org/records/25653821/files/01_The_Yang_Mills_Mass_Gap.pdf?download=1 (Paper I pp. 88–97, especially (C6)–(C7) and pp. 96–97)
found: 2026-12-26
---

## Statement

PROVED conditional iteration. In a positive-energy representation with commuting translations, set \(P_u=1_{[0,u)}(H)\), \(u_0=1,\ u_{l+1}=u_l-(l+1)/(8\,2^l)\), \(Q_l=P_{u_l}\), \(R_l=8192\,2^l\). For finitely many fields \(Y_j\), take translation derivatives \(D_j=\partial_{v_j}^2Y_j\). Assume each translated compression on every band is three times norm differentiable with derivatives the compressed translates, and \(\|P_1Y_jP_1\|,\|P_1D_jP_1\|\le A\le2^{-92}\). Set
\[
 a_l=\max_j\|Q_lD_jQ_l\|,\qquad b_l=\max_j\|Q_{l+1}\partial_{v_j}D_jQ_{l+1}\|.
\]
If \(b_l\le96R_l^5(a_l^2+A^2 2^{-32(l+1)})\), then \(P_{1/2}D_jP_{1/2}=0\) for all \(j\).

## Why it works

CHECKED. Centered second differences with step \(r\) yield \(a_{l+1}\le4A/r^2+rb_l/3\), so \(a_{l+1}^3\le3Ab_l^2\). Given \(a_l\le A2^{-12l}\) one gets \(b_l\le2^{73}A^2 2^{-19l}\) and \(a_{l+1}^3\le2^{148}A^5 2^{-38l}\le A^3 2^{-36(l+1)}\). The radii sum in energy to a loss of one half.

PROVED source mechanism under its field hypotheses. Realize time translations by a compact charge obtained by integrating the second derivative against a quadratic spatial cutoff of \(L^1\) cost \(O(R_l^5)\). A boosted time generator and the laboratory one span the needed spatial direction. Insert \(Q_l+(1-Q_l)\) between the two factors of their commutators on \(Q_{l+1}\). The first part costs two compressed norms. On the other part each uniform time average of radius \(r\) across a separation \(g\) gains at most \(1/(rg)\), by integrating the primitive obtained from \(\int_0^\infty e^{-sH_{\rm hi}}X e^{sH_{\rm lo}}ds\). Take \(32(l+1)\) such averages of radius \(R_l/[512(l+1)]\). The product of radius and band separation is exactly two.

## Limits

ARGUED. The scalar induction does not construct a stress tensor. The application needs the full input columns, not just the norms of their vacuum vectors, compact translation commutators on a common domain, and totality to convert vanishing to a gap. The passage from graph bounds to local spectral projections and the probability amplification on pp. 89–95 were not independently established here.

## Tried on

- Yang–Mills (2026-12-26). ARGUED. Worth checking the local translation identity on the same phase as the stress returns. An uncontrolled contact term, a lost power of the support radius or a bound only on vacuum matrix elements stops this iteration. The cone argument itself also applies to an abelian field. Smallness must be established separately. Open.
