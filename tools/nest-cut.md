---
name: Repairing a rank-one operator across a nest
does: Correct both factors of a rank-one map to preserve an entire chain of subspaces.
use_when: The largest leakage across any cut factors into a decreasing distance and an increasing restricted norm.
kind: local-to-global
field: Banach space approximation
status: proved
checked: Codex checked the weak intersection argument, balancing and a Hilbert improvement
source: https://hexagonmath.org/2612.05889v2 §4.1, cut lemma and rank-one distance corollary
found: 2026-12-22
---

## Statement

PROVED. Let $\mathcal F$ be a chain of closed linear subspaces of a reflexive Banach space $X$. For $x\in X,f\in X^*$ set $u=\sup_{Y\in\mathcal F}\mathrm{dist}(x,Y)\|f|_Y\|$. If $u\le ab$ for $a,b>0$, there are $y,g$ with $\|x-y\|\le a,\ \|f-g\|\le b$ such that $z\mapsto g(z)y$ preserves every $Y$. In particular the distance from $x\otimes f$ to such maps is at most $2\sqrt{\|x\|\|f\|u}+u$.

## Why it works

CHECKED. On the closed span $M$ of all $Y$ at distance greater than $a$, $\|f|_M\|\le b$ because every finite sum lies in a single such $Y$. Subtract a norm-preserving extension of $f|_M$. The remaining subspaces all intersect the weakly compact ball of radius $a$ about $x$. Their nesting gives a common point $y$. The early spaces are killed, the later ones contain the range. Bound the error by $a\|f\|+b\|x\|+ab$ and balance the first two terms at $ab=u$. For $u=0$ the original operator already works.

CHECKED refinement. In Hilbert space take $y$ the projection onto the intersection of later spaces and $g$ the restriction after projection onto $M^\perp$. Then the error terms $(x-y)\otimes f$ and $y\otimes(f-g)$ have orthogonal ranges. The bound improves to $\sqrt{2\|x\|\|f\|u}$.

## Limits

Incomparable cuts need not share a correcting vector. Repairing summands separately can cost rank. I did not check the hereditary example or the full trace theorem.

## Tried on

- Yang–Mills (2026-12-22). ARGUED · Open. For nested gauge-invariant buffer spaces, apply the Hilbert version to an isolated off-diagonal rank-one component. Reject if the sum of square-root leakage costs over components diverges as the mesh shrinks. This does not isolate that component.
