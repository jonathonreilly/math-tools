---
name: Finite-level detection by character orders
does: Replace a common finite detection level by a divisibility test on all occurring characters.
use_when: Each object descends to some finite abelian cover but levels may grow.
kind: algebraic
field: Arithmetic geometry
status: proved
checked: none
source: [arXiv 2612.22835](https://arxiv.org/abs/2612.22835) §2.4 Lemma 2.14, [2026-12-15 L19–22](https://github.com/jonathonreilly/qubit-lattice-axiom-framework/blob/claude/ym4d-hard-route/.claude/science/physics-loops/ym4d-hard-route-20261030/library/prior/arxiv-scan-2026-12-15-luna.md#L19-L22)
found: 2026-12-15
---

## Statement

Let a finitely generated abelian group $\Pi$ act on a complex vector space exhausted by finite-quotient subrepresentations. Suppose $s$ is an injective equivariant linear map into functions $\Pi\to\mathbb C^b$ with action $(a f)(x)=f(x-a)$. For integer $h\ge1$, all images factor through $\Pi/h\Pi$ iff all occurring characters have order dividing $h$. Each eigenspace has dimension at most $b$.

## Why it works

Decompose at a finite level. A character vector has $s(w)(a)=\chi(a)^{-1}s(w)(0)$, so a single sheet detects it. Injectivity transfers triviality back.

## Limits

Without injectivity hidden summands escape. The source builds detectors from monodromy and uses Frobenius on Chern classes to bound orders.

## Tried on

- Yang–Mills mass gap (2026-12-15): Untested. No detecting family with controlled character orders was identified for Wilson observables.
