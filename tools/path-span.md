---
name: Counting path products by total forward displacement
does: Bound the rank of repeated evaluations from the number of marked transitions in a directed acyclic graph.
use_when: The same exterior data are shared by many replicas, each crossing a fixed ordered list of possible interfaces.
kind: counting
field: Branching programs
status: proved
checked: Codex by hand, checked order, weighted degree and optimization
source: https://github.com/anthropics/crypto-notes/blob/a9d52cd52f439085d5bcb306a8c318cd258878e9/notes/000155-nondeterministic-bp-beyond-nechiporuk/tex/rank.tex#L16-L64 (Counting monomials and products of values)
found: 2026-12-22
---

## Statement

PROVED. Let $P(x,y)$ be the sum of products of scalar edge weights along source-to-sink paths of a finite directed acyclic graph over a field. At most $h$ designated edges use only $y$, all others use only $x$. For finite input ranges and integer $r\ge1$, the matrix indexed by $x$ and $(y_1,\dots,y_r)$ with entries $\prod_{\ell=1}^rP(x,y_\ell)$ has rank at most
$$\exp\big(\pi(h+1)\sqrt{2r/3}\big).$$
For nonnegative real weights this many rectangles also cover its support without false positives.

## Why it works

CHECKED. Order marked edges by the topological positions of their tails. With sentinel indices $0,H=h+1$, let $w_{ij}(x)$ sum all unmarked intervening paths from the head of $i$ to the tail of $j$ (using source and sink at the ends). Every path gives a monomial of weight $H$ when $w_{ij}$ costs $j-i$. Each monomial after $r$ repetitions gives one separated term, even with cancellations. At most $H$ variables have each weight. For $\lambda>0$ log count is at most
$$\lambda rH+H\sum_{j\ge1}[j(e^{\lambda j}-1)]^{-1}
\le H(\lambda r+\pi^2/(6\lambda)).$$
Take $\lambda=\pi/\sqrt{6r}$. With nonnegative weights each separated term has rectangular support.

## Limits

Scalar commutation and forward order are essential. I did not check the lower-bound examples.

## Tried on

- Yang–Mills (2026-12-22) — ARGUED, failed directly. Unroll a trace into time order and count transitions meeting a seam. The number of marked state transitions diverges with cutoff, and rank alone does not bound small singular values.
- Algebraic branching program complexity of the determinant (2026-12-22) — PROVED application in the note. Open direction is improving the lower bound by stronger ranks of products.
