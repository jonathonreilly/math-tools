---
name: Multicolour rounding for bounded induced degree
does: Converts a fractional neighbourhood budget into a large subset of prescribed maximum degree with an edge-variation bonus.
use_when: Degree irregularity is lost by replacing vertex degrees by their mean.
kind: local-to-global
field: Extremal graph theory
status: proved
checked: CHECKED by Codex for the exchange argument, floor rounding and quadratic identity
source: https://arxiv.org/pdf/2612.41282#page=1 (§2, Lemma and Theorem 1, pp. 1–2)
found: 2026-12-26
---

## Statement

**PROVED.** Let $G=(V,E)$ be finite simple, $k\ge0$ an integer, $r=k+1$. If $x\in[0,1]^V$ satisfies $\sum_{u\sim v}x_u\le r(1-x_v)$ at each positive coordinate, some induced subgraph of maximum degree at most $k$ has size at least $\sum x_v$. Moreover, with $p_v=r/(d_v+r)$ the maximum such size is at least
$$\sum_v p_v+\frac1r\sum_{uv\in E}(p_u-p_v)^2.$$

## Why it works

**CHECKED.** Use $m$ colours and assign each vertex $\lfloor mx_v\rfloor=a_v$ distinct colours to minimize the total edge overlap. If a colour at $v$ is shared with at least $r$ neighbours, every unused colour there has at least that load by exchange. The total neighbour load would be at least $r(m-a_v+1)$, above $r(m-a_v)$. Take a largest colour class and let $m$ grow.

Maximize $F(x)=\sum_v(2x_v-x_v^2)-(2/r)\sum_{uv\in E}x_ux_v$ on the cube. A positive coordinate obeys the budget with equality by one-variable optimization. Multiplying by $x_v$ and summing gives $F(x)=\sum x_v$ at the maximum. Evaluate $F$ at $p$ using $2p_up_v=p_u^2+p_v^2-(p_u-p_v)^2$.

## Limits

The trial $p$ itself need not be feasible. Global concavity is unnecessary. This is an existence argument. I did not check the cited equality classification for $k=1$.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED, low priority. On a plaquette conflict graph it could select blocks with bounded overlap. Reject as an improvement on a regular periodic graph where the variation bonus is zero and overlap control alone has no coupling dependence.
