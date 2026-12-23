---
name: Szlenk selection of low-overlap extensions
does: Sufficient ordinal rank yields a chain whose later measures put little mass on earlier path increments.
use_when: Persistent overlap would keep producing norm-separated weak-star limits.
kind: multiscale
field: Banach space geometry
status: proved
checked: Induction budget and weak-star separation by Codex (hand check)
source: https://hexagonmath.org/2612.05814v1 §3, Lemma 3.1, pp. 20–22
found: 2026-12-22
---

## Statement

PROVED. Let $K$ be the compact path space of a countable rooted tree with finite ancestor paths and no infinite branch. For finite ancestor-closed $F\subset G$ write $[G:F]$ for paths hitting $G\setminus F$. Let $H_0$ be an extension order, $H_{\alpha+1}$ its previous derivative's nodes having a strict extension therein, with intersections at limits. Moves from $(T,F)$ extend $T$ and enlarge $F$ to $F^+$ through any prescribed finite ancestor-closed $F^-\supset F$, and attach a positive Borel measure of mass at most one to the move. Suppose from $T\in H_{\beta+d}$ this is always possible ending in $H_\beta$, for every $\beta$ and a fixed ordinal $d>0$.

For $\eta>0$ let $\sigma$ be the first countable stage at which the dual unit ball of $C(K)$ becomes empty under iterated removal of relatively weak-star open sets of norm diameter at most $\eta/2$, intersecting at limits. Put $d_1=d,\ d_{j+1}=d+d_j\sigma$. From $H_{\beta+d_b}$ one can end in $H_\beta$ by finitely many moves, selecting $b\ge1$ of them in order including the last so that $\nu_i([F^+_{i-1}:F^-_1])<\eta$ for $2\le i\le b$. The first selected enlargement can contain any prescribed finite set.

## Why it works

CHECKED. If selection fails for $j+1$, build a tree of $j$-move selections with ordinal labels descending from $\sigma$. For child label $\xi_n$ under $\xi$ take $\xi_n+1\le\xi$, cofinal at limits. The required rank fits since $d_j\xi_n+d_j\le d_j\xi$. Force first enlargements to exhaust the tree across siblings. The associated clopen increments vanish pointwise. Failure makes a final leaf measure charge every ancestral increment by at least $\eta$, or that edge's selection plus the final move would work. At each parent a weak-star limit preserves earlier constraints but gives vanishing mass to sibling increments. The child measures thus stay norm separated, putting the parent in the next derivative, ultimately contradicting emptiness.

## Limits

Ordinal order matters. Existence of countable $\sigma$ is a CITED Szlenk input for this compactum. No numerical rate for a finite physical lattice follows.

## Tried on

- Yang–Mills (2026-12-22) — ARGUED. No direct use seen. No high-rank extension order with a uniform Wilson cost per move has been identified.
