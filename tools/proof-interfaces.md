---
name: Proof by specialized interfaces and a pinned endpoint
does: Turn a long dependency graph into a proof of an independently written proposition with explicit logical dependencies.
use_when: The conventional names of large theorems obscure what their users actually need.
kind: computation-to-proof
field: Formal number theory
status: proved
checked: Codex compared the final binders and followed the four inputs to the Frey contradiction in source. No full replay.
source: https://github.com/anthropics/fermats-last-theorem/blob/main/PROOF-PATH.md steps 1–6 and Exact strength, FinalCheck.lean, verification/comparator/Challenge.lean
found: 2026-12-22
---

## Statement

**CHECKED** logical core. Fix a base signature including the definitions of the goal, and allowed axioms $A$. In a finite acyclic graph, each vertex $v$ has a fully quantified proposition $P_v$ in a common conservative extension of this signature and a kernel-checked term for
$\big(\bigwedge_{u\to v}P_u\big)\to P_v$ using only $A$. Empty conjunction means true. If a separately specified target $T$ over the base follows by a checked adapter from the sink(s), then $A\vdash T$. Equality of names does not identify definitions. When a witness is shared, quantify once outside the conjunction, or index each input by the same witness.

## Why it works

Substitute in topological order. The useful engineering choice is to put an exact public theorem over each specialized proof, with the next proof importing just the public statements it cites. Compare the sink, including the definitions of its constants, with an independently written challenge in a clean environment. Audit transitive axioms and replay the dependency closure. Keep any admitted challenge outside it.

**PROVED** in the project, **CITED** for its replay. For a fixed normalized putative Fermat counterexample $P$ with prime exponent at least five, the four inputs are irreducibility, modularity, a function from both to a nonzero weight-two level-two form, and vanishing of every such form. **CHECKED** the [assembly](https://github.com/anthropics/fermats-last-theorem/blob/main/P2M/Sol/S_FreyPackage_no_frey_package.lean) applies vanishing to exactly that witness. The [lowering proof](https://github.com/anthropics/fermats-last-theorem/blob/main/P2M/Sol/S_FreyPackage_level_lowering_to_two.lean) obtains conductor-level data afresh. Its modularity argument is unused. Thus the graph of *formal inputs* can exaggerate mathematical dependence. The project also adapts positive naturals to the library's nonzero formulation.

## Limits

The graph proves no underived vertex. Type checking cannot determine intended physical meaning. An axiom list alone misses changed definitions and vacuous hypotheses. Replaying a whole development can exceed a small machine's memory. Here only the interfaces and the short assembly were inspected.

## Tried on

- **Yang–Mills (2026-12-22) — ARGUED, worth trying for verification.** Make the coupling, refinement and phase fields of one structure. Type the torus estimate, reconstruction and spectral conclusion over that structure. Try two phases with different good sets. If the proof still composes across them without a transport lemma, the interface is too weak. This catches a scope error and supplies no decay.
- **Riemann hypothesis (2026-12-22) — ARGUED, untested.** Pin the zero predicate independently of the analytic library, especially boundary lines and multiplicities.
