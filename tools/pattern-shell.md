---
name: Full pattern domination from one monochromatic separator
does: Bound all FK edge likelihood ratios by a single two-wall spin comparison.
use_when: Multiplying estimates for individual observed edges would lose the volume of the observed region.
kind: comparison
field: Ferromagnetic Ising models
status: proved
checked: CHECKED by Codex by verifying the contractions, the separator conditioning and both normalizations.
source: https://doi.org/10.5281/zenodo.25645701 §4, Lemmas 4.1–4.3, pp. 11–12.
found: 2026-12-28
---

## Statement

**PROVED.** In a finite zero-field ferromagnetic Ising graph, delete the measured edge set \(E\) and let \(P\) be the remaining spin law. Write \(A\) for the endpoints of \(E\), \(D\) for a disjoint exterior set, and \(T\) for a separator between them in this graph. Write \(T^+\) for all spins plus there, likewise \(D^+\). Set \(K=P(T^+\mid D^+)/P(T^+)\). In the original FK–Ising coupling the density of the entire edge vector on \(E\) under any wiring of \(D\), or mixture of such wirings, relative to free is between \(1/K\) and \(K\). For two families with disjoint endpoint sets \(A,D\), delete both families to compute \(K\). The joint edge law relative to its actual marginals' product lies in \([K^{-2},K^2]\).

## Why it works

For spin equalities \(C,H\) within \(A,D\), let \(R=P(C\cap H)/(P(C)P(H))\). Adding an equality contracts vertices, preserving ferromagnetism. **CITED** GKS gives nonnegative covariance of the next pair product with the other equality event, which expands in spin monomials with nonnegative coefficients. Thus \(R\) increases from one up to the ratio for both sets monochromatic.

**CHECKED.** Add monochromaticity of \(T\) on the conditioning side. Given that event, the two sides decouple for spin-flip invariant events since either common sign gives the same probabilities. The resulting ratio is the monochromatic \(T,D\) ratio, at most \(K\) by reversal and positive association. For an edge configuration \(a\), only the open edges impose equalities. Its unnormalized factor changes by \(R(C_a,H)\) up to a common constant. Division by the mean costs at most \(K\) in either direction. For two families the joint law is proportional to \(p_a q_b R_{ab}\) with \(p,q\) probability weights before coupling. Dividing by the marginals gives \(R_{ab}E R/(E_q R_{a\cdot}\,E_p R_{\cdot b})\).

## Limits

Use the graph after deletion. Closed edges carry constant factors in this expansion. Arbitrary negative pins or signed couplings need different estimates. An \(e^{o(\mathrm{area})}\) ratio is still inadequate for an absolute small-error goal. The later probabilistic inputs are unverified.

## Tried on

- Yang–Mills (2026-12-28), ARGUED. No direct transfer. Test any proposed character expansion on two adjacent plaquettes for nonnegative coefficients after conditioning. The spin proof specifically needs contraction and monotone addition of constraints.
- Critical FK mixing (2026-12-28), ARGUED. Look for a uniform wall bound across a separator ending on a free side. Any route that adds fictitious wired edges there changes the test.
