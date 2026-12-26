---
name: Two commuting loop reversals for regional independence
does: Couple two restrictions of a tilted current to independent sourced currents by paying only for open incursions and crossing loops.
use_when: A current admits two orientations on the same copies plus a third with shifted sources.
kind: comparison
field: Statistical mechanics
status: proved
checked: CHECKED by Codex on all four sign cases, matching weights and the raw SU(2) obstruction.
source: https://hexagonmath.org/pdf/2612.08195v1 pp. 44–47, §3.5 Lemma 3.5, (3.18)–(3.25)
found: 2026-12-26
---

## Statement

PROVED. On a finite undirected graph give edge \(e\) a nonnegative weight \(J_e\). A directed current from \(a\) to \(b\) has out-minus-in vector \(e_a-e_b\) and probability proportional to \(\prod_e J_e^{k_e^++k_e^-}/(k_e^+!k_e^-!)\), with directional counts \(k_e^\pm\). Add external ends to balance it and independently pair incoming to outgoing uniformly at each vertex. Call its law \(P_{ab}\).

Take distinct \(x,u,y\) with positive source partition functions for \(xy,xu,uy\). For undirected multiplicities \(n\), label the copies, put \(w(n)=\prod J_e^{n_e}/n_e!\), and let \(O,U\) be the sets of orientations of divergence \(e_x-e_y,\ e_x+e_y-2e_u\), respectively. Sample \(n\) with mass proportional to \(w(n)|O||U|\), then independent uniform \(D_0,D_1\in O,D_2\in U\). Each orientation is a vector of signs. Write \(\widehat P\) for the law of \((D_0+D_1)/2\) with uniform matchings, deleting zeros. Match \(K_\pm=(D_1\pm D_2)/2\) independently. Let \(I\ni x,A\ni y\) be disjoint, excluding \(u\), with disjoint incident edge sets. For data on incident edges and matchings at the indicated vertices,
\[
 d_{\rm TV}(\widehat P|_{I,A}, P_{xu}|_I\otimes P_{uy}|_A)\le \Pr(\text{bad}).
\]
Bad means the open minus path hits \(I\), the open plus path hits \(A\), or a closed trajectory of either sign visits both.

## Why it works

Splitting \(D_0,D_2\) by half-sum and half-difference gives the desired product law. Indeed assigning labels to the four possible oriented classes cancels the undirected factorial into the four directional factorials. The same holds for \(D_1,D_2\), without independence between the two splittings.

Reverse all closed minus trajectories touching \(I\) and all closed plus trajectories touching \(A\), preserving unordered matching pairs. CHECKED. On minus copies this exchanges the signs of \(D_1,D_2\), on plus copies it negates both. The selections commute, preserve degrees including repeat visits, and preserve the triple weight \(w(n)/|O|\) times inverse matching factorials. Off the bad event, the new \(D_1\) equals the **original** \(D_2\) on \(I\) and its negative on \(A\). Use the respective comparison matching seeds there and fresh ones elsewhere. The comparison law is unconditional.

## Limits

The tilt changes the law. Returning to an untilted current requires a separate mixture and concentration argument. I checked the coupling conditional on this graph representation, not the full limiting quartic construction.

## Tried on

- Yang–Mills (2026-12-26). CHECKED, direct color expansion failed. For a Haar link \(U=\left(\begin{smallmatrix}a&b\\-\bar b&\bar a\end{smallmatrix}\right)\), \(U_{11}U_{22}\overline{U_{12}U_{21}}=-|a|^2|b|^2\), with integral \(-1/6\) since \(|a|^2\) is uniform on \([0,1]\). Individual color contractions cannot be probabilities. ARGUED, open after grouping. Test a four-leg link with boundary data retained. Require positive grouped weights and both reversals to preserve their sum before looking for small crossing probability. This test concerns a fixed color expansion only.
