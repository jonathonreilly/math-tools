---
name: A six-label test for squaring local parity lifts
does: Construct a closed integer cup square without consistently orienting the local lifts.
use_when: A binary triangle cocycle has intersection restrictions on four and six positions.
kind: local-to-global
field: Discrete geometry
status: proved
checked: CHECKED by Codex via root graph and independent-set test
source: https://hexagonmath.org/2612.09578v1 pp. 10–11, 15–17, Proposition 3.2 and Lemmas 3.9–3.12
found: 2026-12-28
---

## Statement

**PROVED.** Work on ordered local lists closed under taking sublists. A symmetric binary triple function \(h\) has even total on every four positions. Require at least one even triple per four and some four with all triples even per six. Treat repeated entries as separate positions. Every five- or six-list has an alternating integer lift \(s\in\{0,\pm1\}\) with \(ds=0\), unique up to overall sign. Then \(q(01234)=s(012)s(234)\) defines a closed integer 4-cochain, with the ordinary alternating deletion differential.

Application in the plane. A finite family of nonempty compact convex sets is pierced by three points if every pair meets, some three of each four meet and some four of each six meet, allowing repetitions.

## Why it works

**CHECKED.** Choose root \(r\) in an all-even four for six positions, arbitrary for five. Draw \(ij\) if \(h(rij)=1\). Parity recovers all triples by counting edges modulo two. A triangle with the root, or an induced pair of disjoint edges on four vertices, violates the four-test. Thus just one component can contain edges. A 5-cycle is the only remaining odd-cycle candidate and lacks the independent triple from the all-even four. Orient the bipartite graph from one color to the other. The signed edge cochain extended by zero has coboundary \(s\). Conversely every two-edge path forces equal source or sink orientation at the middle. Uniqueness lets one six-list lift compute all face products, so the cup rule gives closure.

**PROVED.** For missed convex sets the three windings give \(h\). Integrating the square over one slot gives axis sums \(-2,-2\) yet diagonal zero, contradicting additivity.

## Limits

The four-test alone admits the pentagon. **CHECKED** For the five nonroot vertices, [Lean](../work/Five.lean) exhausts the 1,024 edge masks. Twelve are triangle-free and 2-regular, and none has an independent triple ([log](../work/Five.log)). This checks the finite obstruction only. I did not reconstruct every geometric winding or the later four- and five-probe certificates.

## Tried on

- **ARGUED** Yang–Mills (2026-12-28) — No direct use. Local signs in a spin expansion would first need both parity tests. A pentagon with a root already kills this gluing rule.
