---
name: Concentrating forced lattice midpoints in one fiber
does: Build a mixed-integer convex body with smaller maximum halfspace depth than the cube times simplex example.
use_when: Parity forces additional fibers and you need their total mass large but every covering cut light.
kind: counterexample
field: Discrete convex geometry
status: proved
checked: CHECKED the hull constraint, triangular areas and mass comparison by hand.
source: https://arxiv.org/pdf/2612.36253v1#page=3 PDF pp. 3–6, §2, construction in dimension 18 and hull lemma
found: 2026-12-28
---

## Statement

**PROVED.** For a polytope $C\subset\mathbb R^{13}\times\mathbb R^5$, measure $S=C\cap(\mathbb Z^{13}\times\mathbb R^5)$ by summing fiber volumes. Depth at a point of $S$ is the least fraction of the mass in a closed halfspace containing it. The following $C$ has maximum depth
$$\frac{25000(5/6)^5}{2^{13}\cdot25000+32}.$$
Take $B=\operatorname{conv}(0,e_1,\ldots,e_5)$ with volume units giving $|B|=60$. Cycle indices $1,2,3$ in $g_j=3x_j-2x_{j+1}-x_{j+2}$. Put $T_j=B\cap\{g_i\le0:i\ne j\}$ and $U_j=T_j\cap\{x_{j+1}\le x_{j+2}\}$. Define $t(y,a,b)=(\sum y_i-4a-4b)\mathbf1+(0,a,b)$ with $y$ of length 11. Take the convex hull of these fibers.

* At zero place $3B$. For each nonzero binary vector of length 13 choose its sign so $t\ge0$ and place $5U_j$ for any $j$ with $t_j>0$.
* For 268 distinct binary $y$ of weight four place $T_1,T_2,T_3$ respectively at $(\mathbf1-y,1,1),(-y,-1,0),(-y,0,-1)$.

## Why it works

**CHECKED.** The three entries on a binary base differ by at most one and cannot all vanish except at zero. Added bases have images $-e_j$. A nonzero integer convex combination has a saturated coordinate, so all participating bases lie in one signed cube and coincide. The inequality $\sum x_i\le3+2\sum t_j$ protects zero. On the triangle of the first three vertices the cap fraction is $(3/5)(3/4)$, and the two parts of $T_j$ have fractions $(1/4)/3,(2/5)/3$ by splitting at the centroid. Coning preserves fractions. Thus $|T_j|=13$, $|U_j|=8$ and $U_j$ is a simplex. Each cut $g_j\ge20t_j$ sees $27\cdot3^5+268\cdot13=10045<25000(5/6)^5$. Together they cover the center and small fibers. Their combined fiber mass is $60\cdot3^5+3\cdot268\cdot13=25032$. Each large fiber is exposed, so tilt a barycentric cap by a sufficiently large exposing functional to miss every other fiber. Grünbaum's centroid inequality (CITED) gives equality there.

## Limits

Only depth at mixed-integer points is controlled. Changing the coefficients changes both area tests. I did not check the higher-dimensional extensions.

## Tried on

- Yang–Mills (2026-12-28). ARGUED · No use seen. The SU(2) holonomy variables do not have the exposed binary base structure.
- Weak Oertel conjecture (paper §1). ARGUED · To disprove an absolute lower bound $c\,2^{-n}$ for $n$ integer coordinates one needs a sequence with normalized depth tending to zero. Test an iterated construction first at the centroid of its largest fiber. By the CITED centroid inequality, if that fiber has mass fraction at least $c'2^{-n}$ for fixed $c'>0$, the required decay is impossible. The one example does not answer this question.
