---
name: Simultaneous compression from two product orders
does: Kill a whole family of matrices by one domain restriction and one range quotient.
use_when: A bilinear identity moves a variable from one side of a thin factorization to the other.
kind: rigidity
field: Algebraic complexity
status: proved
checked: Codex by hand, checked the maximum-rank minor argument and the shared index cost
source: https://github.com/anthropics/crypto-notes/blob/a9d52cd52f439085d5bcb306a8c318cd258878e9/notes/000159-rank-method-barrier/tex/tools.tex#L24-L77 (Two orders and moving a variable)
found: 2026-12-22
---

## Statement

PROVED. Over an infinite field suppose finite matrices of the same format obey
$$F(g,h)=\sum_{i=1}^k A_i(g)B_i(h)=\sum_{i=1}^k C_i(h)D_i(g),$$
with inner dimension at most $r$ per term. Here $g$ varies over a vector space, $h$ over any set, and the $A_i$ are linear. There exist a common domain subspace $U$ of codimension at most $kr$ and range subspace $V$ of dimension at most $kr$ such that $F(g,h)U\subseteq V$ always.

## Why it works

CHECKED. Stack the products into $A(g)B(h)=C(h)D(g)$ with inner dimension $kr$. Choose $g_0$ maximizing rank of $A$. Set $U=\ker D(g_0)$ and $V=\operatorname{im}A(g_0)$. For all $h$, $B(h)U\subseteq\ker A(g_0)$. In bases where the pivot block of $A(g_0)$ is identity, every complementary entry of $A(g)$ vanishes. Otherwise a bordered minor of $A(g_0)+tA(g)$ has nonzero linear term, contradicting maximality. In a difference indexed by pairs $(i,j)$ put both indices into $h$ and reuse the list of distinct $g$-factors to pay for $k$ choices.

## Limits

This gives an exact common compression, with no stability under a small residual. A decomposition available in just one order does not supply the common kernel. I did not check the source's full recursion over degrees.

## Tried on

- Yang–Mills (2026-12-22) — ARGUED, untested. For a spin truncation ask if a Ward identity reverses two exact thin factorizations. Kill if the common inner dimension grows like the full state count. Near equality does not bound trace weight.
- Permanent versus determinant (2026-12-22) — PROVED use as a limitation of coefficient-rank tests in the note.
