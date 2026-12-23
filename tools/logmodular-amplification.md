---
name: Complete contractivity by modulus extension
does: Promote a scalar representation norm bound to every matrix size.
use_when: Invertible squares from a function algebra approximate all strictly positive functions.
kind: algebraic
field: Operator theory
status: proved
checked: none
source: [arXiv 2612.25506](https://arxiv.org/abs/2612.25506) §§2–4 and main theorem, [2026-12-17 L15–19](https://github.com/jonathonreilly/qubit-lattice-axiom-framework/blob/claude/ym4d-hard-route/.claude/science/physics-loops/ym4d-hard-route-20261030/library/prior/arxiv-scan-2026-12-17-luna.md#L15-L19)
found: 2026-12-17
---

## Statement

Let $X$ be compact Hausdorff, $A\subset C(X)$ a closed unital subalgebra with $\{|a|^2:a,a^{-1}\in A\}$ uniformly dense in strictly positive functions. Every complex linear unital contractive homomorphism $\pi:A\to B(H)$ satisfies $\|[\pi(a_{ij})]\|\le\sup_x\|[a_{ij}(x)]\|$ for every finite square matrix over $A$.

## Why it works

Extend $|a|^2\mapsto\pi(a)^*\pi(a)$ on the positive invertible cone using comparison of invertible ratios. Positive extension on the commutative ambient algebra yields matrix positivity.

## Limits

Contractivity alone fails even for the tridisk algebra. Commutativity of the ambient algebra matters.

## Tried on

- Yang–Mills mass gap (2026-12-17): Untested. First exhibit a logmodular gauge observable algebra and a contractive representation. The scan found no such identification.
