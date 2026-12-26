---
name: Opening a cycle estimate by resampling one connector
does: Small closed sums on product experiments localize a random open contribution to its endpoint states.
use_when: Alternative completions preserve endpoint data and a common exterior can compare a direct arc to a subdivided one.
kind: local-to-global
field: Random planar geometry
status: proved
checked: Codex, derived explicit finite error bounds and checked the need for conditional resampling
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Cardys-formula-for-critical-Poisson-Voronoi-percolation-September-23-2026/paper.pdf §§4–5 · https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Cardys-formula-for-critical-Poisson-Voronoi-percolation-September-23-2026/build/sections/03-plugs.tex#L473
found: 2026-12-22
---

## Statement

**PROVED** (probability step). On a finite directed cycle take independent vertex states \(S_i\). Given all states, let sector variables \(\xi_e\) be independent with each law depending only on the endpoints. Let \(J_e=J_e(S_i,S_j,\xi_e)\) be integrable for \(e:i\to j\), with the same local law and function in all completions, and \(\|\sum_e J_e\|_1\le\epsilon\). Put \(i_e=\mathbb E[J_e\mid S_i,S_j]\). Then \(\|J_e-i_e\|_1\le2\epsilon\), \(\|\sum i_e\|_1\le\epsilon\).

If a direct edge and a chain of at least two edges with fresh independent interior vertices admit the same complementary path, with cycle errors \(\epsilon_1,\epsilon_2\), then \(i_e\) is within \(\epsilon_1+\epsilon_2\) in \(L^1\) of a constant plus a centered departure function and a centered arrival function. The constant is the sum of the chain means. The endpoint functions are the centered conditional means of the first and last edges. If these edge norms in \(L^2\) are at most \(Ch\), so are the endpoint norms.

## Why it works

**CHECKED.** Resample one sector conditionally and subtract the two cycles. Only one summand changes, so Jensen gives the first inequality. Conditioning the original sum gives the second. On the common product space subtract cycles to remove the complement, then integrate out interior states. Only the two end edges keep nonconstant parts. Orthogonal projection gives their norm bounds.

The paper fixes small endpoint regions, forces two-color connections using separated corridors, and uses agreement of the selected path to obtain the shared local law. A fixed short completion makes the functions independent of a later long route. If two coupled masses agree except on probability \(p\) with \(L^2\) norms \(\le B\), replacing one by the other costs at most \(2B\sqrt p\).

## Limits

Conditional independence cannot be removed. With trivial endpoints and a shared mean-zero sign, \(J_1=-J_2\) can sum to zero with neither term determined by endpoints. The affine dependence of deterministic means needs additional geometry and stationarity. I did not check the construction of the corridors or its transfer to selected arcs.

## Tried on

- **ARGUED · Yang–Mills (2026-12-22), open.** Hold boundary link data fixed in disjoint slabs and resample one interior in a proposed small sum of local log errors. Test whether the same complementary slab works after subdivision at fixed coupling. An extensive error in the closed sum or a connector depending on all boundary data defeats the gain. Assuming smallness of the target defect itself would be circular.
