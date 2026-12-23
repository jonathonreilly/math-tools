---
name: Invariant rank bound by a normalized quadratic lift
does: Bound the first eigenvalue beyond the character count using only the invariant gap.
use_when: A reversible positive operator commutes with several involutions and eigenfunctions need not have fourth moments.
kind: decay-and-gaps
field: Spectral theory
status: proved
checked: Scan author checked both norm bounds, the trace tail and the eight-state obstruction
source: [C170 §§1–2](https://github.com/nihilist-narwhal/yang-mills/blob/0e3da767e7b085119cc94bd7a95fd07c924ae4c7/codex/research/170-collision.md) [C171 §§1–3](https://github.com/nihilist-narwhal/yang-mills/blob/0e3da767e7b085119cc94bd7a95fd07c924ae4c7/codex/research/171-neutral.md) [2026-12-20 L400–426](https://github.com/jonathonreilly/qubit-lattice-axiom-framework/blob/claude/ym4d-hard-route/.claude/science/physics-loops/ym4d-hard-route-20261030/library/prior/arxiv-scan-2026-12-20-astra63.md#L400-L426)
found: 2026-12-20
---

## Statement

For a stationary reversible PSD Markov operator with discrete spectrum commuting with a measure-preserving $(\mathbb Z/2)^3$ action, write $t_i$ for decreasing eigenvalues and $\nu_i$ for the invariant ones, constants first. Then $t_9^2\le(1+\nu_2)/2$ with zero extension if needed. If $\sum\nu_i^u\le3/2$, $u\ge1$ integral, with nonnegative twisted traces and trace-class power, $\sum_{i\ge9}t_i^{57u}\le12(3/4)^{28}<1/200$.

## Why it works

Two of nine real modes share a character. Stack them as $v$ and use invariant $H=vv^\top/|v|$ (zero at zero). Its squared mean norm is at most one by directional Cauchy–Schwarz in the mean eigenbasis and its mean squared norm is two. A stationary pair gives $4t_9^2\le2E\operatorname{Tr}H(X)H(Y)\le2(1+\nu_2)$. Average twists to bound total trace by twelve, then use convexity.

## Limits

Seven other leaders remain. On eight points $(1-\epsilon)I+\epsilon{\bf1}{\bf1}^\top/8$ has invariant trace one while fixed-period purity loss approaches $\log8$.

## Tried on

- Yang–Mills mass gap (2026-12-20): Open. At $u=D/16$ the pointwise squared center-averaged half kernel needs mean swap information $\le1/3600$ across 64 pairs and mean twist ratio $\ge3/4$ for the stated rank-one route. A neutral tail bound alone fails.
