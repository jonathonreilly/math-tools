---
name: Mass-preserving random choice across a separator
does: Construct unbiased vertex multipliers with fixed weighted mass and a linear bound on the sum of reciprocal pair moments.
use_when: A quadratic estimate allows a separate Young inequality parameter for every edge.
kind: bound
field: Extremal graph theory
status: proved
checked: Codex checked the four pair types, separator convexity and mass identity
source: https://hexagonmath.org/2612.05929v1 §3, Lemma 3.1 and §4, Claim 4.1
found: 2026-12-22
---

## Statement

PROVED. For integers $k,s\ge1$ let a finite simple graph on $n\ge k+1$ vertices contain no $(k+1)$-connected subgraph on more than $k+s$ vertices. Given any $w_i>0$ there are finitely supported jointly distributed $X_i\ge0$ with $EX_i=1,\ \sum w_iX_i=\sum w_i$ almost surely. On the set $\Omega$ of all ordered edges and all diagonals, $W_{ij}=E X_iX_j\ge1$ and
$$
\sum_{\Omega}1/W_{ij}\le k^2+2k(n-k)+s^2 .
$$

## Why it works

Use ones for $n\le k+s$. Otherwise separate into two nonempty shores $A,B$ with no cross edges and separator $S$ of size $k$. Pick shore $U$ with probability $p_U=w(U)/(w(A)+w(B))$. Recurse on $U\cup S$ with shore weights divided by $p_U$, then divide shore outputs by $p_U$ and set the other shore to zero. CHECKED. Total mass is fixed. Moments on a shore scale by $1/p_U$, mixed shore–separator moments stay unchanged, and separator moments are convex averages. Compared with the weighted child bounds the reciprocal excess is at most $2k\sum_U(1-p_U)|U|$, precisely the allowance needed.

Use $W_{ij}$ as Young parameters. For any vectors $v_i$, summing $w_iw_j W_{ij}(1-\langle v_i,v_j\rangle)$ over **all** pairs gives at most $(\sum w_i)^2-\|\sum w_iv_i\|^2$ by Jensen.

## Limits

No lower moment bound holds for arbitrary nonedges. The linear bound is useful only for small separators. I did not check all subsequent extremal constants.

## Tried on

- Yang–Mills mass gap (2026-12-22) · ARGUED. No direct gain on a four-dimensional box. Its balanced separators grow as the cross-sectional volume, so the linear estimate with fixed k does not survive refinement.
