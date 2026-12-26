---
name: Neighborhood witnesses for expansion after vertex sampling
does: Prove simultaneous lower bounds for sampled cuts by testing a small deterministic family of original cuts.
use_when: The failing set is chosen after sampling but its dense interior can be covered by few neighborhoods.
kind: concentration
field: Probabilistic graph theory
status: proved
checked: CHECKED by Codex for witness size, failure entropy and the power gap in perturbing the cut.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/A-linear-cycle-and-edge-decomposition-of-every-graph-September-24-2026/main.pdf §4, vertex sampling lemma
found: 2026-12-26
---

## Statement

**PROVED.** Fix \(c>0\) and \(0<p<1\). Let a finite simple graph have \(D^{0.90}\le r\le D^{1.02}\) vertices and at least \(h=cD^{0.90}\) crossing edges per vertex of the smaller side of every cut. Select vertices independently with probability \(p\) to form \(V'\). Uniformly as \(D\to\infty\), with probability \(1-o(1)\), \(|V'|\le2pr\), all original vertices have at least \(ph/2\) selected neighbours, and the induced subgraph has cut expansion at least \(\tau=D^{0.74}\).

## Why it works

First fix all unions \(U\) of at most \(\lceil4rM/h\rceil\) open neighbourhoods, \(M=(16/p)\log_2 r\). When both sides have size at least \(ph/8\), the cut has \(e\ge ph^2/8\) edges. Greedily split it into \(2r\) matchings. Those of size at least \(e/(4r)\) carry at least half the cut. Independence within each matching and Chernoff yield simultaneous retention of at least \(p^2 e/4\), with error at most \(2r\exp(O((1+rM/h)\log r)-p^3h^2/(256r))\). The size and degree bounds follow separately by Chernoff.

Now suppose the smaller side \(A\) of a failing sampled cut has size \(a\). The degree bound gives \(a>ph/4\), with at most \(4\tau a/(ph)\) vertices having fewer than \(ph/4\) neighbours in \(A\). Sample a witness from \(A\) at rate \(M/h\). A union bound on missed interiors and Markov on size and exterior hits give a realization of size at most \(4aM/h\) whose neighbourhood union differs from \(A\) inside the sample on at most
\(\delta=4\tau a/(ph)+4\tau Ma/h\) vertices.

## Limits

**CHECKED.** The log family size is \(O(D^{0.12}\log^2 D)\) against exponent \(\Omega(D^{0.78})\). Both original sides have size at least \(a-\delta>a/2\). The sampled witness cut is at least \(p^2ha/8\) while moving \(\delta\) vertices costs at most \(r\delta\). The upper ratio \((\tau a+r\delta)/(ha)=O(D^{-0.04}\log D)\) vanishes. Neither sparse bounded degree nor decreasing \(p\) is covered. I did not check the later three-reservoir induction in full.

## Tried on

- **ARGUED — Yang–Mills (2026-12-26), failed for lattice-site sampling.** Degree eight violates the initial scale assumption. Even at constant sampling rate a retained site can be isolated with positive probability independent of box size.
