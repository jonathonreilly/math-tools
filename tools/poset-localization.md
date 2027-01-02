---
name: Finite-poset criterion for diagram localization
does: Deduce equivalence of all finite-poset diagram localizations from strict realizations and prescribed paths.
use_when: A strict model can realize coherent diagrams but no functorial strictification is available.
kind: logic
field: Higher category theory
status: proved
checked: Codex · checked the basepoint correction and subdivision argument
source: https://hexagonmath.org/2612.09405v1 §3, global comparison lemma, applied in §§7–9
found: 2026-12-29
---

## Statement

PROVED · Let $(D,w)$ be an ordinary relative category and $L:ND\to C$ a functor to an infinity category detecting and preserving weak equivalences. For every finite poset $I$ assume that each $NI$-diagram in $C$ is equivalent to one induced by a strict diagram in $D$. Further, for strict $A,B$ every specified equivalence $LA\simeq LB$ must be represented up to endpoint-fixed path homotopy in the diagram core by a zigzag of pointwise weak equivalences between $A,B$.

Then $|Nw(D^I)|$ maps by an equivalence to the core of $\operatorname{Fun}(NI,C)$, and localizing $D^I$ at pointwise weak equivalences presents that functor category. For a fixed ordinary $I$ it suffices to impose the two assumptions on $I\times J$ for every finite poset $J$.

## Why it works

CHECKED · Use the face poset of a simplex boundary as a sphere parameter $J$. Realizing a diagram on the product gives a free lift since the $J$ arrows are detected weak equivalences. Lift the basepoint track by the second assumption and change basepoint, including conjugation in degree one. In the kernel, a map to the fibrant replacement by iterated Ex uses only finitely many stages. Its subdivision adjoint has a finite poset as domain. Compare to the constant diagram on the product. Two-out-of-three keeps intermediate $J$ arrows weak. Subdivide the homotopy cylinder using the last-vertex map on its interval. Free nullity gives based nullity.

## Limits

CITED · Apply the core result also to $I\times[m]$ and use the Rezk nerve localization theorem. Mere existence of some path would not lift a specified basepoint track. I did not verify the whole semantic construction. In §8 the two chosen endpoint sections enter the bottom map of one lifting square before the filler is selected.

## Tried on

- ARGUED · Yang–Mills (2026-12-29) No application identified. Coherence of chosen models supplies neither analytic convergence nor spectral control.
