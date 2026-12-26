---
name: Singular marks of a binary trilinear form
does: Four triples with small coordinate fibers force a tensor to vanish from its partial contractions.
use_when: Each slot has dimension two and restrictions to coordinate lines must vanish at several marks.
kind: rigidity
field: Multilinear algebra and algebraic geometry
status: proved
checked: CHECKED by Codex, rank cases, multiplicities and sharp example.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Weil-classes-and-Hodge-classes-on-abelian-powers-October-6-2026/paper.pdf §4.2.1 (singular marked points and the elliptic star)
found: 2026-12-26
---

## Statement

PROVED. Over a field of characteristic zero let $T$ be nonzero in $V_1\otimes V_2\otimes V_3$ with $\dim V_i=2$. In an indexed list in $\prod_i\mathbb P(V_i^*)$, each value in each coordinate occurs at most twice. At most three indices satisfy
\[
 T(-,y,z)=T(x,-,z)=T(x,y,-)=0 .
\]
Repeated triples count with multiplicity.

PROVED application. Take elliptic curves $E_i$ over $\mathbb C$, degree-two lines $D_i$, and a subgroup of their product of order at least four projecting injectively to each curve. No nonzero section of $\boxtimes D_i$ vanishes on the translates by this subgroup of the union of the three coordinate axes. The same holds for every thickening of that union of translates.

## Why it works

PROVED. Write $T=y^t(x_0 A+x_1 B)z=y^t Mz$. At a marked singularity the adjugate is zero or proportional to $zy^t$. Both derivatives of $\det M$ vanish by the contraction in $x$. A nonzero binary quadratic has at most one singular projective point, costing at most two indices. For an identically singular pencil, factor any independent generators as $uv^t,u'v'^t$. The determinant of their sum is $\det[u,u']\det[v,v']$, so one factor is shared. The one-dimensional pencil already splits completely. Up to permutation $T=l(x)q(y,z)$. Rank two of $q$ forces $l=0$ at a mark. Rank one requires two of three linear factors to vanish. There are at most six incidences and each index consumes at least two.

PROVED. Degree-two evaluation on each elliptic curve gives a basepoint-free map of degree two to a projective line. Axis restrictions give precisely the three contractions. Passing to a thickening only shrinks the space of sections.

## Limits

CHECKED. The three permutations of $(a,a,b)$, where $a=[0:1]$ and $b=[1:0]$, attain the bound for $T=x_0y_0z_0$. The incidence argument also gives at most $\lfloor 3m/2\rfloor$ with each fiber bounded by $m$. This gives no uniform estimate for nearly coincident marks. The subsequent smoothing argument is outside this check.

## Tried on

- Yang–Mills (2026-12-26). CHECKED failure of a quantitative version using only multiplicity. In three fundamental slots take four triples $(a_i,a_i,a_i)$ with $a_i=[i\varepsilon:1]$, $1\le i\le4$. For the unit monomial above all normalized contractions go to zero quadratically even though each coordinate is injective. A uniform lower singular value needs separation. No claim of a gauge invariant trivalent fundamental vertex.
- ARGUED. For interpolation by sections on degenerating abelian varieties, test the fiber sizes of the limit evaluation maps before attempting a smoothing argument. The elliptic example works in the paper.
