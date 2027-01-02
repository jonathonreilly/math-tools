---
name: Additive forced overlap under Wessel gluing
does: Combine two independence-critical graphs and add the guaranteed intersection sizes of their maximum independent sets.
use_when: A local obstruction to disjoint maximizers needs to persist in arbitrarily large connected examples.
kind: construction
field: Extremal graph theory
status: proved
checked: CHECKED by hand the size projection and overlap injection. No Lean replay or minimality search.
source: https://hexagonmath.org/2612.09456v1 §§2–3, Prop 4 and Lemma 6, pp. 2–4
found: 2026-12-29
---

## Statement

PROVED. Let disjoint finite simple connected graphs \(G_i\) be edge-critical for independence, meaning deleting any edge increases \(\alpha_i=\alpha(G_i)\). In each \(G_i\) any two maximum independent sets meet in at least \(k_i\) vertices. Choose \(xy\in E(G_1)\) with \(\deg x\ge2\), and partition \(N_{G_2}(z)=Z_1\sqcup Z_2\) into nonempty parts. Delete \(xy,z\), joining \(x\) to \(Z_1\) and \(y\) to \(Z_2\). The result is connected and critical with independence number \(\alpha_1+\alpha_2\) and guaranteed overlap \(k_1+k_2\).

## Why it works

CHECKED. Project by restriction unless the set contains both \(x,y\). In that case replace \(x\) by \(z\) in the pair of projections. This preserves size and gives two independent sets. Equality forces both maximum. A common projected \(z\) charges a common \(x\) unused in the first intersection. PROVED. An edge in each original graph has a witness of size \(\alpha_i+1\) inducing just that edge. For a new cross edge combine the witness for \(xy\) with that for the corresponding edge at \(z\), removing \(z\). This proves attainability. For retained edges in the first graph append a maximum set avoiding \(z\) and the forbidden part, obtained from an incident witness on the other part. For retained edges in the second graph replace \(z\) if present by the witness for \(xy\), otherwise append a maximum set avoiding both endpoints, using a different edge at \(x\). A bridge \(xy\) would force both endpoints in every maximum set on their respective separated sides, contradicting the witness for that different edge.

## Limits

Nonempty parts and the extra neighbor are essential to these witness constructions. The overlap fraction is a weighted average. Gluing does not improve the best seed ratio.

## Tried on

- Yang–Mills (2026-12-29) — ARGUED, no direct use. Intersection of graph maximizers does not control the weights of near-maximal states.
- Extremal overlap of independence-critical graphs (2026-12-29) — PROVED amplification in the paper, leaving the optimum fraction open in Question 8.
