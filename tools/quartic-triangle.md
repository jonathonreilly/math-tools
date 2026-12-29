---
name: Quartic dual slack for fractional triangle covers
does: Force an exact fractional decomposition by testing the completion count of each edge against both endpoint degrees.
use_when: Permitted triangles are irregular and only an edgewise lower bound is available.
kind: local-to-global
field: Graph decomposition
status: proved
checked: CHECKED by Codex by factoring the scalar tangent bound and summing the slack inequalities.
source: https://doi.org/10.5281/zenodo.25650754 Thm 1, Lemma 3 and §§2–4
found: 2026-12-26
---

## Statement

**PROVED.** For a finite simple graph $G=(V,E)$ with degrees $D_v$ and any family of permitted triangles let $k_{uv}$ count permitted completions of edge $uv$. If $3k_{uv}\ge2\max(D_u,D_v)$ for each edge, nonnegative triangle weights exist summing to one through each edge. The factor $2/3$ is best possible.

## Why it works

**PROVED.** For a dual edge function $c$ nonpositive in sum on each permitted triangle, maximize
$$
c\cdot x-\tfrac14\sum_v d_v^4,\qquad d_v=\sum_{e\ni v}x_e,\quad x\ge0.
$$
Coercivity gives a maximum. The slacks $s_{uv}=d_u^3+d_v^3-c_{uv}\ge0$ vanish wherever $x_{uv}>0$. Put $B_T=\sum_{v\in T}d_v^3$ and
$$
w_T=\frac{3}{4B_T}\sum_{uv\in T} x_{uv}(d_u^2+d_v^2)
$$
with zero for zero denominator. These are multipliers. Only edges of positive slack need total load at most one.

**CHECKED.** For an edge with $x_{uv}=0$ put $a=d_u,b=d_v$. For $a+b>0$ solve $\alpha^3+3a^2\alpha=2(a^3+b^3)$ and analogously for $\beta$ with $b$. The residual $2(a^3+b^3+t^3)-3\alpha(a^2+t^2)=(t-\alpha)^2(2t+\alpha)$ gives load at most $(a/\alpha+b/\beta)/2$. With $A(p)=2p^3/(1+3p^2)$ the ratios satisfy $A(p)+A(q)=1$ and $A(p)+A(2-p)-1=3(p-1)^4/[(1+3p^2)(1+3(2-p)^2)]$. Monotonicity gives $p+q\le2$. Both zero means zero load. Thus
$$
\sum s_e\ge\sum_T 2 B_T w_T
=\tfrac32\sum_{uv} k_{uv}x_{uv}(d_u^2+d_v^2)\ge\sum_v D_v d_v^3.
$$
This gives $\sum c_e\le0$ and cone separation finishes.

## Limits

Fractional only. In $K_{3q}$ forbid rainbow triangles across three equal classes. The limiting minimum ratio is $2/3$ from below. Cross edges outnumber twice the internal edges, yet every allowed triangle uses at most two cross edges per internal edge. The paper credits this construction. I did not replay its formal references.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED, no direct use. A plaquette is incident to four links and signed representation contractions are possible. Test for an exact positive three-incidence reduction before applying the multiplier.
- Nash–Williams triangle decomposition conjecture (2026-12-26) · ARGUED, the fractional stage works at minimum degree $3|V|/4$. Rounding with divisibility and no spare density remains a separate issue.
