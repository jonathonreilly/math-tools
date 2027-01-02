---
name: Removing connector noise by resampling a closed cycle
does: Turns small closed sums into endpoint functions and compares paths through a shared return.
use_when: Disjoint path pieces have independent interiors after fixing their boundary states.
kind: local-to-global
field: Critical percolation
status: proved
checked: CHECKED here by conditional Jensen and a simultaneous variance identity for dependent vertex states
source: https://mathpreprints.org/HVZZN.NZZJM/v1.pdf §2, Proposition 2.9, Lemma 2.11 and Proposition 2.17, pp. 8–10 and 15
found: 2026-12-26
---

## Statement

PROVED, finite-error form CHECKED. A finite directed cycle has random vertex states \(S_v\). Conditional on them, interiors \(\xi_e\) are independent and each has a law depending only on its endpoint states. Let \(J_e=J_e(S_s,S_t,\xi_e)\) be integrable real or complex contributions, \(i_e=\mathbf E[J_e\mid S_s,S_t]\). If \(\|\sum J_e\|_1\le\epsilon\), then \(\|J_e-i_e\|_1\le2\epsilon\) for every edge and \(\|\sum i_e\|_1\le\epsilon\). If two paths have a common reverse connector forming such cycles, with identical connector law and compatible vertex marginals on a common coupling identifying shared states, their sums of \(i_e\) differ in \(L^1\) by at most the sum of the two cycle errors.

CHECKED extension. Dependence among the vertices is allowed. In the square-integrable case there is a simultaneous estimate with no length factor,
\[
 \sum_e\|J_e-i_e\|_2^2+\|\sum_e i_e\|_2^2=\|\sum_e J_e\|_2^2 .
\]
If the shared connector is only approximate, add the \(L^1\) discrepancy between its two endpoint-function sums. Under a coupling where two sums of \(L^2\) norm at most \(B\) disagree with probability at most \(p\), that cost is at most \(2B\sqrt p\).

## Why it works

CHECKED. Resample just one interior from its conditional law. Subtract the cycle sums so all other terms cancel. Conditional expectation over the new draw leaves the old term minus its endpoint function. Conditioning the entire cycle on all vertex states proves the second bound directly. Subtract the two conditioned cycles to remove the shared closure. For independent vertex states, comparing a long edge with a chain of at least two pieces and integrating out intermediate states leaves two one-end functions plus a constant, with the same comparison error by Jensen. The constant is the sum of chain means. Take the conditional means of the first and last terms given the corresponding outer endpoint and subtract their respective means. These two centred functions have \(L^2\) norms no larger than those of the original terms. For the simultaneous identity, given all states each residual is centred, and different residuals are conditionally independent. Expand the squared modulus and integrate. Cauchy–Schwarz gives the coupling cost.

## Limits

CITED earlier use in the library’s cycle-resampling entry, [Voronoi percolation, §§4–5](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Cardys-formula-for-critical-Poisson-Voronoi-percolation-September-23-2026/paper.pdf). A shared random sign and its negative with trivial endpoints break the resampling step if the interiors are dependent. The estimate needs a small sum in norm. Small mean alone fails for random signs. The paper supplies special planar gate consistency and CITED closed-sum tails. I did not verify those inputs or the isotopy construction. Error may accumulate for growing chains.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED, open only as a diagnostic. Condition on full separating links, resample one slab and compare a proposed additive winding correction on two closures. Kill it if the conditional oscillation exceeds twice the proposed closed error. An ordinary Wilson loop is multiplicative and does not supply the required additive identity.
