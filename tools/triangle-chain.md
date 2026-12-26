---
name: Local triangle tests for slope-ordered chains
does: Replace a globally ordered simplex integral by adjacent triangle indicators that telescope when the apex moves.
use_when: Two positive edge lists sum to one each and the ratios must increase along a planar chain.
kind: local-to-global
field: Higher-spin theory and convex geometry
status: proved
checked: CHECKED by a discrete maximum principle and determinant expansion, including a degenerate counterexample.
source: https://arxiv.org/pdf/2612.39813v1 §5.3.1 (5.63)–(5.73) and §5.3 (5.92)–(5.93), pp. 48–54
found: 2026-12-26
---

## Statement

PROVED in the paper with a pictorial step near (5.73). Set $P_0=(0,0)$, $P_{m+1}=(1,1)$, $B=(0,1)$ and $P_i-P_{i-1}=(u_i,v_i)$ for $1\le i\le m+1$. Each $P_i$, $1\le i\le m$, lies strictly inside the triangle of $P_{i-1},B,P_{i+1}$ iff all $u_i,v_i>0$ and $u_i/v_i$ strictly increase. Under an invertible affine map, the change from the first $m$ edge pairs to the $m$ image points has absolute Jacobian $|\det L|^m$ for linear part $L$.

## Why it works

CHECKED independently. Each $x_i$ is a strict convex average of the two neighboring abscissae and 0. The minimum principle and propagation from the right give $x_i>0$. Hence $x_{i+1}>x_i$ by induction starting at 0. Apply the same argument backwards to $1-y_i$. The strict turn toward $B$ gives $u_i v_{i+1}-v_i u_{i+1}<0$. Conversely this turn puts $P_i$ on the apex side of the neighbor chord. Strict increase of both coordinates puts it inside the two remaining sides (take determinants against the rays from $B$). The Jacobian is block triangular.

For fixed test point $P$, let $[a,b,c]$ be the signed indicator of its inclusion in the oriented triangle, away from edges. Then $[a,b,d]-[a,c,d]=[a,b,c]-[b,c,d]$ by winding-number addition. To subtract products at two apices, change one factor at a time and apply this formula with $P=P_i,\ a=P_{i+1},\ d=P_{i-1}$. Each replacement disconnects one neighbor, yielding the two possible cuts.

## Limits

Boundary sets are null for Lebesgue integration. CHECKED. With successive edges $(3/4,1/4),(0,0),(1/4,3/4)$ adjacent weak minors vanish but the first and last are reversed. In the closure retain all pairwise inequalities. No check of the entire higher-spin action.

## Tried on

- Yang–Mills mass gap (2026-12-26) — ARGUED. No direct use for arbitrary plaquette surfaces. A path folding back in either ordered coordinate fails the first local test. A separate decomposition into ordered sectors with controlled multiplicity would be necessary.
