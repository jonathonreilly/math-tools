---
name: "Routing residues through active cuts"
does: "Lift circle-valued vertex demands to a real flow with sharp edge and divergence bounds."
use_when: "A small cut is harmless precisely when its total demand vanishes modulo one."
kind: local-to-global
field: "Graph flows"
status: proved
checked: "CHECKED by Codex. Checked tight-shore uncrossing, densest-set expansion and the sharp example."
source: "https://hexagonmath.org/2612.07417v1 §§2–3, approximation lemma, dense graph corollary, splitting and routing theorems"
found: 2026-12-28
---

## Statement

**PROVED.** On a finite undirected multigraph choose any orientation and capacities \(c_e\ge0\). Let \(\beta:V\to\mathbb R/\mathbb Z\) have total zero and support \(T\) of size \(t\ge2\). Put \(\kappa=\min_{\beta(S)\ne0}c(\delta S)>0\) and \(a=1-1/t\). There exists a real edge vector \(h\) with net outflow \(d=\partial h\) satisfying
\[
 d\equiv\beta\pmod1,\quad |h_e|\le a c_e/\kappa,\quad
 |d_v|\le a\,1_T(v).
\]
For half residues this gives a balanced signing \(2d\) with discrepancy at most \(2a c(\delta S)/\kappa\) on every set.

## Why it works

**PROVED.** Scale rational capacities to even edge multiplicities and call the minimum active size \(Q\). Split pairs of edges at zero-demand or excess-degree vertices. For a fixed \(zx\) only tight active shores containing \(x\) but omitting \(z\) obstruct the partner \(zy\) when they contain \(y\). **CHECKED.** For two such shores, if intersection or union is inactive both differences are active. The two cuts then pay \(2Q\) for the differences plus at least two more from \(zx\), impossible. Submodularity now makes their union tight. It cannot contain all neighbors, by excess degree or by adding the zero-demand vertex. Undo splits by sending one current through both edges.

In the remaining regular graph take \(S\) maximizing \(\alpha=e(S)/(|S|-1)\) for \(|S|\ge2\). Then \(\alpha\ge Q/(2a)\) and a partition into \(j\) parts crosses at least \(\alpha(j-1)\) edges by subtracting their internal counts. Contract, solve inductively and subtract exterior outflows on expansion. Residual demands on \(S\) still sum to zero modulo one. Use the dense graph corollary to route them within \(1/(2\alpha)\). It obtains this by weighting a reduced incidence matrix so every edge leverage is at most \(1/\alpha+\epsilon\), then comparing a minimum-energy representative of the demand class with its two unit edge shifts. Take limits for real capacities.

## Limits

The intermediate demands can cease to be halves. Bounds on divergence survive since the unsplit core is regular. **CHECKED.** In \(K_t\) with unit capacities and residues \(1/t\), one divergence must be at most \(-a\), forcing an edge of size at least \(a/(t-1)\). I did not audit later signed-graph applications or the appendix.

## Tried on

- **Yang–Mills (2026-12-28)** **ARGUED.** No direct use. The lift is abelian and does not control intertwiner weights.

- **Circular flows (2026-12-28)** Open as a general route. The paper's § Questions asks about mapping planar odd-girth-nine graphs with 18 odd faces to the five-cycle. Test a bisection with a two-edge deficit first. The universal discrepancy bound may need a parity improvement.
