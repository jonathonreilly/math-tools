---
name: Ampleness from opposite relative Proj spaces
does: Reduce ampleness of a line bundle on a proper base to its restriction to the common failure-of-descent locus.
use_when: Two complementary linearizations multiply to a base square and only one quotient has known ampleness.
kind: local-to-global
field: Algebraic geometry
status: proved
checked: CHECKED the sign of the exceptional divisor and the top-intersection argument.
source: https://arxiv.org/pdf/2612.36353v1#page=5 PDF pp. 5–7 and 11–12, Preliminaries, lemma on opposite line bundles, and variation section, ampleness across a wall
found: 2026-12-28
---

## Statement

**PROVED.** Let $\pi:\mathcal X\to Y$ be a good moduli space map for a finite type complex algebraic stack with affine diagonal, $Y$ a proper algebraic space. In particular $\pi_*$ is exact on quasi-coherent sheaves and $\pi_*\mathcal O=\mathcal O_Y$. Suppose line bundles $\mathcal L_\pm$ satisfy $\mathcal L_+\otimes\mathcal L_-\simeq\pi^*L_0^2$. Both descend over $U=Y\setminus W$ for a closed $W$. Assume $R_\pm=\bigoplus_{j\ge0}\pi_*\mathcal L_\pm^j$ are generated in degree one. On $M_\pm=\operatorname{Proj}_Y R_\pm$ suppose $\mathcal O_+(1)$ is ample and $\mathcal O_-(1)$ nef. Then $L_0$ is ample iff $L_0|_W$ is ample.

## Why it works

**CHECKED.** For integral $V\subset Y$ of dimension $d>0$ meeting $U$, take the reduced closure of $V\cap U$ in $M_+\times_Y M_-$, with maps $h$ to $Y$ and $h_\pm$ to the factors. In additive notation put $A_\pm=h_\pm^*\mathcal O_\pm(1)$, $A=A_++A_-$ and $H=2h^*L_0$. The tensor of the two pulled-back degree-one pieces surjects onto $A$. Its multiplication into $H$ kills the kernel because this holds generically and $H$ is torsion free. Thus $H=A+D$ with $D$ effective over $W$. On $D$ both $H$ and $A$ are nef. Consequently
$$H^d-A^d=D\sum_{i=0}^{d-1} H^i A^{d-1-i}\ge0,\qquad A^d\ge A_+^d>0.$$
The last strict inequality uses birationality onto the image over $U$. Apply the projection formula and Nakai–Moishezon for proper algebraic spaces (CITED).

## Limits

Effectivity alone is insufficient without nefness on the exceptional divisor. The paper handles the exceptional locus via finite direct-sum maps. I did not check the entire moduli construction or the cited ampleness criterion.

## Tried on

- Yang–Mills (2026-12-28). ARGUED · No use seen for Wilson pressure. There is no identified algebraic wall crossing with complementary line bundles.
