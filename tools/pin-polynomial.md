---
name: Pin elimination by a linear coefficient
does: Remove a vertex in an interchange polynomial while charging vanished cycles exactly.
use_when: Many pin events depend on the same permutation.
kind: algebraic
field: Interchange processes
status: claimed
checked: 2511 spot-checked the trace's pin construction only
source: [T9:31–118](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/reasoning_traces/spontaneous-magnetization-quantum-heisenberg-ferromagnet.pdf) and [Methods L328–334](https://github.com/jonathonreilly/qubit-lattice-axiom-framework/blob/claude/ym4d-hard-route/.claude/science/physics-loops/ym4d-hard-route-20261030/library/prior/openai-dec-methods-astra63.md#L328-L334), [check C315–318](https://github.com/jonathonreilly/qubit-lattice-axiom-framework/blob/claude/ym4d-hard-route/.claude/science/physics-loops/ym4d-hard-route-20261030/library/prior/openai-dec-methods-astra63-check.md#L315-L318)
found: 2026-12-19
---

## Statement

Encode a permutation by $\prod_i(X_i+Y_{\pi(i)})$. At vertex $v$ set $X_v=Y_v=z$ and take $[z]$. If $v$ is fixed, the shortened polynomial has factor two. Otherwise the predecessor $u$ now maps to $\pi(v)$ with no scalar loss. This extends linearly to mixtures.

## Why it works

The two incident factors become $(X_u+z)(z+Y_{\pi(v)})$. Eliminating several vertices pays two once per disappearing cycle.

## Limits

The proposed $(2r)^m$ miss bound additionally needs stability and the first moment under the augmented pin law. An effective first-step transition is not the law of a repeated trajectory.

## Tried on

- Yang–Mills mass gap (2026-12-19): Failed for automatic negative dependence. Two copies of one fair bit have polynomial $(1+xy)/2$ vanishing at $x=y=i$ despite reflection positivity.
