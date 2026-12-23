---
name: Separate charge averages and diagonal idempotence
does: Quantize an evaluation after removing its free torus dependence.
use_when: Taking a constant term before identifying the weights can discard real collisions.
kind: rigidity
field: Geometric topology
status: proved
checked: none
source: [M22:38–50](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/The-connected-sum-monoid-of-smooth-homotopy-four-spheres-December-4-2026/build/main.tex#L38-L50) and [Methods L290–294](https://github.com/jonathonreilly/qubit-lattice-axiom-framework/blob/claude/ym4d-hard-route/.claude/science/physics-loops/ym4d-hard-route-20261030/library/prior/openai-dec-methods-astra63.md#L290-L294) (M-sep 279–332), [check C124–129](https://github.com/jonathonreilly/qubit-lattice-axiom-framework/blob/claude/ym4d-hard-route/.claude/science/physics-loops/ym4d-hard-route-20261030/library/prior/openai-dec-methods-astra63-check.md#L124-L129)
found: 2026-12-19
---

## Statement

Over characteristic zero let $P_1,\ldots,P_d$ be commuting idempotents and $A=d^{-1}\sum P_i$. If a normalized linear evaluation satisfies $L(A^k)=L(A)^k$ for $1\le k\le d+1$, then $L(A)\in\{0,1/d,\ldots,1\}$. On a connected torus a smooth evaluation whose directional derivatives obey $2\eta=3\eta$ in every direction is constant.

## Why it works

Simultaneous idempotent decomposition gives $\prod_{j=0}^d(A-j/d)=0$. Evaluate after proving factorization. Comparing double and triple collisions kills the continuous derivative.

## Limits

The independent constant term of $z_1/z_2$ is zero, the diagonal one is one. Moment factorization cannot be inferred after collision.

## Tried on

- Yang–Mills mass gap (2026-12-19): Open. Preserve the common regulator when taking a pole at a node. No idempotence input exists for arbitrary vertex tensors.
