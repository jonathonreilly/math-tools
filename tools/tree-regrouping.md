---
name: Fourth-moment control of geodesic regrouping
does: Bounds movement of the root when two interpolation trees realize the same weighted leaves in a space with two-sided curvature bounds.
use_when: Changing parentheses alters a geometric average and summing per-join curvature errors would cost the depth.
kind: comparison
field: Metric geometry
status: proved
checked: Codex checked the fourth-moment potential, both telescopings and the small-variance corollary. The model triangle comparison is an input here.
source: https://github.com/fabricefoy/math/blob/d65daca5e8b490c75e4e24b9f5977c1b62060774/preprints/depth-stability/depth-stability.pdf §2, (1), (2), (C), pp. 2–3 and §9, (G), p. 8
found: 2026-12-28
---

## Statement

**PROVED.** In a geodesic space assume for every split $z=[x,y]_t,\ 0\le t\le1$, every $b$, and $R\ge\max(d(b,x),d(b,y))$, the drop
$$
\Delta f=(1-t)f(x)+tf(y)-f(z),\quad
h=t(1-t)d(x,y)^2
$$
satisfies $h\le\Delta d(b,\cdot)^2\le(1+KR^2/3)h$, $K\ge0$. The source derives this for CAT(0) spaces with curvature bounded below by $-K$ in the triangle comparison sense.

Give two finite binary interpolation trees the same law of leaf values $Y$, adding masses of repeated occurrences. A path mass is the product of the chosen child fractions $1-t,t$. For roots $q,q'$ write $r=d(q,\cdot),\ V=\mathbb E r(Y)^2,\ M=\mathbb E r(Y)^4,\ \ell=d(q,b)$. Then
$$
d(b,q')^2-d(q,q')^2-d(b,q)^2\le(4K/3)(\ell^2 V+2M).
$$
In particular if $4KV/3\le1$, then $d(q,q')^2\le8KM/3$.

## Why it works

**CHECKED.** Put $a=r(x),c=r(y),R_*=\max(a,c), A=(1-t)a^2+tc^2$. Since $A-r(z)^2\ge h$,
$$
\Delta r^4\ge hA+t(1-t)(a^2-c^2)^2\ge hR_*^2/2.
$$
Indeed $d(x,y)\le a+c$ and $A+(a-c)^2\ge R_*^2/2$. The Euclidean $h$ terms cancel in the drop of $f=d(b,\cdot)^2-r^2$. Its absolute value is at most $(K/3)(\ell+R_*)^2h$, paid for by the drop of $G=(2K/3)(\ell^2r^2+2r^4)$. In either tree $|\mathbb E f(Y)-f(\text{root})|\le\mathbb E G(Y)-G(\text{root})$. Add these inequalities, discard nonnegative root costs, then test at $b=q'$ for the corollary.

## Limits

A common leaf set without matching masses gives no cancellation. CAT(0) alone supplies only the lower drop bound. For $K=0$ the two roots agree. The small-variance consequence is weaker than the directed, short-segment test used to propagate the depth bound in §9. I did not replay that induction or its Lean development.

## Tried on

- Quantitative convex hull approximation (2026-12-28) · **PROVED** used in the source to change trees while controlling a target distance.
- Yang–Mills (2026-12-28) · **ARGUED, failed for direct group averaging.** The usual bi-invariant SU(2) metric is round up to scale. Opposite points have multiple midpoints, excluding CAT(0). A proposed substitute on positive operators would first need both inequalities with a cutoff-independent $K$ and a regrouping that preserves the leaf law.
