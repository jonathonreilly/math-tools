---
name: Conjugating associated subgroups apart before amalgamation
does: Convert a multiple HNN presentation to a proper amalgam with a prescribed vertex group.
use_when: Both ends of each stable letter can be conjugated into freely independent positions inside the base.
kind: algebraic
field: Combinatorial group theory
status: proved
checked: Codex checked the normal forms, the elimination and the infinite-index map
source: https://arxiv.org/pdf/2612.35539v1 §3 Proposition 3.1 and Lemma 3.2, §4 Lemma 4.1
found: 2026-12-26
---

## Statement

PROVED. Let $G=\langle H,t_i\mid t_i p t_i^{-1}=\phi_i(p),\ p\in P_i\rangle$ for a finite nonempty index set, with $\phi_i:P_i\to Q_i$ isomorphisms of subgroups of $H$. Suppose $g_iP_ig_i^{-1},g'_i Q_i(g'_i)^{-1}$ generate their free product $D$ inside $H$. Then
\[
 G\simeq H *_D R,\qquad R=*_{i}(P_i*\langle s_i\rangle)
\]
with infinite cyclic new factors. Embed the two copies in $R$ as $p$ and $s_i p s_i^{-1}$ using $\phi_i$ to identify the second. The right index is infinite. If $D\ne H$ the amalgam is proper.

## Why it works

CHECKED. Normal forms in $R$ make the embedding injective. Eliminate the extra $P_i$ generators using the first identification, then set $t_i=(g'_i)^{-1}s_i g_i$. Exponent sums in the $s_i$ kill $D$ and map onto a nonzero free abelian group.

PROVED useful placement. In $H=K*\langle u\rangle$ take $P=P_0*\langle u\rangle$, $Q=Q_0*\langle u\rangle$, $P_0,Q_0<K$ proper, $v\in K\setminus P_0$, $z\in K\setminus Q_0$, $h=vuz$. Then $P,hQh^{-1}$ work. Conjugating both by $v^{-1}$ gives words beginning and ending in $K$ versus words framed by $u,u^{-1}$. Alternation does not cancel. If $h$ belonged to the generated product it would conjugate nontrivial elements between distinct free factors.

## Limits

Separate embeddings alone do not give the free-product hypothesis. For instance equal nontrivial images fail it. I did not verify every one-endedness and rewriting claim for the examples.

## Tried on

- One-relator amalgam questions (2026-12-26) · PROVED application in §§4–6. The placement can preserve a vertex with arbitrarily high relation number in one splitting. It does not preclude a different splitting with simpler vertices.
- Yang–Mills (2026-12-26) · ARGUED. No evident use. Plaquette relations obstruct free alternation.
