---
name: Short-loop exclusion by a tower of twists
does: Make a boundary winding survive every fixed Rips scale despite a filled base and small cycles upstairs.
use_when: Fiber size may grow in the interior but vertex degree must stay bounded.
kind: counterexample
field: Coarse geometry
status: proved
checked: Codex checked the half-plane bound, inverse transport and the two path-length budgets.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/A-counterexample-to-the-coarse-Novikov-conjecture-September-23-2026/paper.pdf §§3–4, short loops and persistence
found: 2026-12-26
---

## Statement

PROVED. In the triangular lattice with steps ±(1,0), ±(0,1), ±(1,−1), let $\rho=\max(|a|,|b|,|a+b|)$ and take the disc $\rho\le j$, $j\ge2$. Give oriented edges their signed crossing number $e$ with a generic ray from 0, zero on edges incident to 0. Orient so the boundary sums to 1. At depth $k=j-\rho$ place $Q_k=\mathrm{SL}_3(\mathbb Z/2^k)$, with $Q_0=1$. Use left Cayley edges from $S=\{I\pm E_{ab}:a\ne b\}$. Fix a transcendental 2-adic unit $t$, and write $g_k=\operatorname{diag}(t,t^{-1},1)\bmod 2^k$. Across an edge to equal or smaller depth $k$, reduce and right multiply by $g_k^e$. Include the reverse relation.

Degree is at most $|S|+6\cdot 2^9$. For $A\ge1$ integral let $N$ exceed all valuations
$$
 v_2(t^m+t^{-m}+1-\operatorname{tr}w),\qquad
 0<|m|\le A,\quad |w|_S\le A,\quad w\in\mathrm{SL}_3(\mathbb Z).
$$
For $j\ge N+\lfloor A/2\rfloor$ every loop of length ≤ A has zero projected charge. In particular at integral scale $r\ge1$, use $A=3r$ to extend boundary winding to an integral 1-cocycle on the clique complex of pairs at distance ≤ r.

## Why it works

CHECKED. A nonzero charge forces every vertex into $\rho\le\lfloor A/2\rfloor$. Otherwise a signed coordinate attaining the maximum remains strictly positive along the shorter arc to every vertex, so the polygon lies in a contractible half-plane missing 0. Reduce all labels to the least depth. A reverse edge now multiplies by the inverse twist. Moving all left steps past all right steps gives $wzg^m=z$, impossible by trace separation for $w^{-1}$. Transcendence makes the finite list of valuations finite. Two possible paths for a Rips edge differ by a loop of length ≤ $2r$, and a triangle costs $3r$.

## Limits

The detecting component can depend on r. For a coarse disjoint union isolate one such late component at each scale. CITED. The circle index pairing evaluates its cocycle on that boundary as 1. I did not rebuild analytic K-homology. Untwisted transport allows a unit-charge loop around the origin at bounded length.

## Tried on

- ARGUED · Yang–Mills (2026-12-26) · No pressure estimate. A winding obstruction survives with no information about the statistical weight of that winding. The deterministic twist also has no Wilson distribution.
