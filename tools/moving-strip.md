---
name: Sliding conditional projections for a symmetry flip
does: Control an odd Poincaré constant using one marginal comparison and thin conditional updates.
use_when: Flipping a whole phase is cheap after integrating a separating strip, while a path of microscopic flips has prohibitive congestion.
kind: decay-and-gaps
field: Ising dynamics
status: proved
checked: CHECKED by Codex by telescoping through the intersections and tracking the exact number of edges.
source: https://doi.org/10.5281/zenodo.25645706 §8, Theorem 8.1, pp. 16–17 and Lemma 4.1, p. 7.
found: 2026-12-28
---

## Statement

**PROVED.** Take a nearest-neighbour ferromagnetic zero-field Ising \(L\)-cube in three dimensions with constant coupling \(\beta\ge0\), free or periodic boundaries, and rate-one single-site heat bath. For integer \(2\le j<L/5\) let \(T\) be the layer transfer matrix on the periodic transverse square, splitting each intralayer interaction equally between its adjacent transfers. Put \(u=T^j(+,-)/T^j(+,+)\) at constant spin layers. Let \(A\) be the supremum of conditional heat-bath Poincaré constants on unions of at most three intervals of layers totaling at most \(4j+4\) layers, with all other spins fixed. Then
\[
 \lambda^{-1}\le (L+1)^2 u^{-b}\max(1,A),\qquad b=1\text{ free},\quad b=2\text{ periodic}.
\]

## Why it works

Expose a retained set \(D_k\) after hiding a strip of \(2j\) layers around the cut after \(k\), clipped at a free edge. Hide another such strip at the seam in a period. Let \(F_k\) reverse the first \(k\) layers and \(P_D\) condition on \(D\). Under a partial flip the retained law has density at most \(u^{-b}\) times its original law. The paper reduces arbitrary end patterns to uniform signs by the signed FK expansion, where forbidding frustrated cycles is decreasing, then uses positive matrix multiplication to extend distance \(j\) to larger gaps.

**CHECKED.** Go from \(f\) to \(f\circ F_L\) through \((P_{D_k}f)\circ F_k\), inserting \(P_{D_k\cap D_{k+1}}f\) with either flip, which agree there. For \(D'\subset D\) on an edge, its squared cost is bounded by
\(u^{-b}\|P_D f-P_{D'}f\|_2^2\le u^{-b}E\operatorname{Var}(f\mid D')\).
Resample the complement of \(D'\) using \(A\). The two outer edges use symmetry. The distance for odd \(f\) is \(2\|f\|_2\) in \(2L+2\) edges. This pays the density ratio once. For the full gap, attractiveness gives an increasing first eigenfunction by long-time projection of an increasing test. Its values differ at the two constant configurations, so its odd part is nonzero.

## Limits

The projection argument needs the bound on larger retained sets and the conditional estimate on smaller ones. General symmetries give only the odd-sector result without the last argument. I did not verify the near-critical estimates for \(u\) and \(A\).

## Tried on

- Yang–Mills (2026-12-28), ARGUED. Sliding a center flip after marginalizing the seam is a possible test of a charged mode. The stated microscopic \(L^2\) loss and a heat-bath generator fail the required physical transfer test. A bounded number of physical strips with a transfer comparison would be needed. No direct estimate.
- Three-dimensional near-critical Glauber mixing (2026-12-28), ARGUED. Test whether conditional strip costs can be made subleading without paying a microscopic polynomial.
