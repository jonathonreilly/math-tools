---
name: Rank-sensitive polynomial annihilator
does: Build continuous covariant kernel vectors without selecting eigenbases across rank drops.
use_when: A rectangular map varies continuously and loses fine directions.
kind: algebraic
field: Linear algebra
status: proved
checked: Scan author checked the separate separator projection cost
source: Hexagon 2612.04596v1 [Luka Buttigan, Theorem 4, (4.2)–(4.4)](https://hexagonmath.org/pdf/2612.04596v1#page=6) [2026-12-20 L373–390](https://github.com/jonathonreilly/qubit-lattice-axiom-framework/blob/claude/ym4d-hard-route/.claude/science/physics-loops/ym4d-hard-route-20261030/library/prior/arxiv-scan-2026-12-20-astra63.md#L373-L390)
found: 2026-12-20
---

## Statement

For a continuous family of complex matrices $Q$ of maximum rank $r$, let $D=Q^*Q$ and $e_i$ be elementary symmetric functions of its eigenvalues, $e_0=1$. Then $P=\sum_{j=0}^r(-1)^j e_{r-j}(D)D^j$ satisfies $QP=0$. It equals $e_r(D)$ times the kernel projection on the rank-$r$ locus and zero below it. Unitary changes of fine basis conjugate $P$.

## Why it works

The polynomial is the product of $\lambda-t$ over the positive eigenvalues padded by zeros to length $r$. Apply $P$ to candidate columns $W$ and test $\det((PW)^*PW)>0$ for independence on an open set.

## Limits

It may vanish at every point relevant to an observable. A covariant column can be nonlocal.

## Tried on

- Yang–Mills mass gap (2026-12-20): Open. Search for a centered loop invisible to the retained separator but visible on both sides. The common-sign example in [separator overlap](separator-overlap.md) hides the entire signal. The fermion example alone gives no pure-gauge bound.
