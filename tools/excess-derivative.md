---
name: Minimal excess in a truncated polynomial ring
does: Force a monomial near prescribed degree caps using directional invariance and small coordinate projections.
use_when: An avoidance polynomial is killed by derivatives along a kernel and large exponents are unhelpful.
kind: algebraic
field: Finite-field combinatorics
status: proved
checked: CHECKED by hand and generalized the degree-seven coefficient argument.
source: https://hexagonmath.org/2612.08254v1 §8 Two coefficients for ten units, proof of the fourth-coefficient lemma
found: 2026-12-26
---

## Statement

PROVED instance. In $\mathbb F_5[Y_1,\ldots,Y_t]/(Y_i^5)$, $t\ge2$, let $F\ne0$ be homogeneous of degree seven and $\partial_v F=0$ for each $v$ in a subspace $K$ projecting onto every pair of coordinates. Then some monomial has all exponents at most two except possibly one three.

CHECKED generalization. In characteristic $p$ truncate each variable at $p$. For degree $d$, integer cap $1\le a<p$, and $b\ge1$, define $E(\gamma)=\sum_i(\gamma_i-a)_+$. The same derivative hypothesis with surjective projections onto every set of size at most $\lfloor(d-b)/a\rfloor$ forces a term of excess $<b$ (if $d<b$, automatic).

## Why it works

CHECKED. Assume every term has excess at least $b$ and choose one of minimal excess. At most $\lfloor(d-b)/a\rfloor$ entries are at least $a$. Prescribe $v_i=1$ at an entry above $a$ and zero at all other entries at least $a$. In the derivative coefficient at $\gamma-e_i$, any other contributor with nonzero multiplier moved one unit from $i$ to a coordinate originally below $a$, lowering excess. The surviving multiplier $\gamma_i$ is nonzero modulo $p$. The derivative descends since $\partial Y_i^p=0$.

## Limits

The paper takes $d=7,a=b=2$. Its coefficient $F_3$ initially has derivative $4\lambda F_4$ along a relation. One must eliminate $F_4$ first. A low-excess monomial still needs lists large enough for the coefficient method. I did not verify the lists or all rank cases.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED no positive-measure conclusion from a modular monomial.
- Alon–Jaeger–Tarsi (2026-12-26) — ARGUED extend to other list sizes. A row-space word supported on at most the projection threshold coordinates kills this test.
