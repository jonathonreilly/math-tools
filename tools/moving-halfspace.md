---
name: Moving half-space recurrence
does: One period of matching in the forward half-space certifies an indefinitely translating trajectory.
use_when: A travelling local process leaves an unbounded trail behind it.
kind: computation-to-proof
field: Cellular automata
status: proved
checked: Nested half-space induction for arbitrary drift by Codex (hand check)
source: https://hexagonmath.org/2612.05791v1 §8, Proposition 8.1, p. 8
found: 2026-12-22
---

## Statement

PROVED for the 104-step ant. CHECKED generalization. A deterministic translation-equivariant walker on $\mathbb Z^d$ reads and writes only its current site. Starting at $p$, after $T>0$ steps it has the same internal state at $p+\delta$, $\delta\ne0$. Let $b$ be the minimum of $\langle x-p,\delta\rangle$ over sites read in those $T$ steps. Set $R=\{x:\langle x-p,\delta\rangle\ge b\}$. If the final board on $R+\delta$ equals the translate of the initial board on $R$, all future blocks repeat the same moves translated successively by $\delta$.

## Why it works

Every read in the first block is in $R$. Its output restricted to $R+\delta$ is determined by that input because $R+\delta\subset R$, with threshold increased by $\|\delta\|^2$. Equivariance repeats the same restricted computation. With finite exceptional support over a uniform background the equality is finite.

## Limits

Compare all exceptions in the half-space, including unvisited ones. For stencil reads include the whole dependency region. I did not replay the perturbation census or its Lean dependencies.

## Tried on

- Yang–Mills (2026-12-22) — ARGUED. No direct use seen. The torus has no escaping half-space.
- Langton's ant (2026-12-22) — PROVED criterion. Detect eventual highway motion without simulating the infinite wake. Failure of a proposed period does not exclude a later start.
