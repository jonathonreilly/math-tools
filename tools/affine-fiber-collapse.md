---
name: Eliminating affine drift by a conditional self-product
does: Force an invariant distribution over each base point to be a single graph without assuming finite moments.
use_when: A common affine translation obstructs a recurrence argument in a hyperbolic fiber.
kind: rigidity
field: Dynamical systems
status: proved
checked: CHECKED by Codex by separating the two marginal samples from the same conditional distribution.
source: https://arxiv.org/pdf/2612.40993v1 — §9, proof of Lemma 9.3, pp. 221–222
found: 2026-12-26
---

## Statement

PROVED within the invariant graph lemma. CHECKED abstract form. Let $S$ be an invertible probability-preserving transformation of a standard Borel base $(X,m)$ with measurable inverse. A probability on $X\times\mathbb R^d$ with marginal $m$ is invariant under
$$(x,v)\mapsto(Sx,Lv+b(x)),$$
where $b$ is measurable and $L$ is a fixed invertible linear map with no eigenvalue of modulus one. Then the conditional law is $\delta_{a(x)}$ almost everywhere, for a measurable section satisfying $a(Sx)=La(x)+b(x)$ almost everywhere. No moment bound is needed.

## Why it works

Uniqueness of conditional laws gives $\nu_{Sx}=(L\cdot+b(x))_*\nu_x$. Sample twice independently given the **same** $x$. Subtract the samples and average over the base. The resulting probability on $\mathbb R^d$ is invariant under $L$. A vector with nonzero expanding component escapes, and any nonzero purely contracting vector converges to zero. By CITED Poincaré recurrence only zero can carry mass. Conditional product measures must therefore be diagonal almost surely. A countable separating class shows they are point masses, and bounded coordinate transforms recover the section measurably.

## Limits

One must first exclude mass at infinity, which the source does using opposite unipotent directions on projective space. No continuity follows here. With $L=I$ and $b=0$, every constant nondegenerate distribution is invariant. The paper's extraction of the semiclassical measure was not verified.

## Tried on

- Yang–Mills mass gap (2026-12-26) — ARGUED, no use seen. A pair of Wilson fields at fixed exterior is not related by a common deterministic hyperbolic affine update. Compact adjoint rotations preserve lengths, so the recurrence test fails.
