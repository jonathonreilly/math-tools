---
name: Projective realization of a surface blowdown
does: Remove a point blowup from an embedded surface while preserving its homomorphism on fundamental groups.
use_when: A surface construction gives a blown-up model and its ambient fundamental group image must survive contraction.
kind: construction
field: Complex projective geometry
status: proved
checked: Codex checked the residual blowup charts, normal degree change and section restrictions.
source: [Manuscript](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/A-projective-fourfold-with-large-fundamental-group-and-non-Stein-universal-cover-October-5-2026/large-fundamental-group-non-stein.pdf) §7, realization of a surface blowdown [TeX lines 134–418](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/A-projective-fourfold-with-large-fundamental-group-and-non-Stein-universal-cover-October-5-2026/build/sections/07-projective.tex#L134-L418)
found: 2026-12-22
---

## Statement

PROVED. Suppose $Y_1\subset S$ is a smooth connected projective surface embedded in a smooth connected complex projective variety. Let $b:Y_1\to Y_0$ contract a single $(-1)$-curve $E$ to a smooth point of a smooth projective surface. There is a smooth connected projective ambient $S_0$ containing $Y_0$ and an isomorphism $\theta:\pi_1 S\to\pi_1 S_0$ with $\theta i_{1*}=i_{0*}b_*$ up to choice of base paths.

## Why it works

PROVED. Embed by the graph of $b$ followed by a projective embedding, retaining the nef hyperplane pullback $Q$. Take sufficiently ample successive cuts through the surface to dimension four. Conormal rank loss has codimension at least three there. A last general cut has isolated nodes away from $E$. Locally $xu+yv=0,\ Y_1=(x=y=0)$. Blow up the residual divisor to the surface in a general Cartier cut containing it, locally the ideal $(x,v)$. Lefschetz and van Kampen with simply connected links and local fillings preserve the group (CITED inputs).

CHECKED. The charts are $x=tv,y=-tu$ and $v=sx,u=-sy$. The surface has strict transform $t=0$ in the first, hence remains unchanged. A high last degree makes its normal line on $E$ of degree $-m\le-1$. Blowing up $E$ adds one to this degree since $-E\cdot E=1$. After $m-1$ steps the normal bundle of $E$ splits as two copies of $\mathcal O(-1)$ by $H^1(\mathbf P^1,\mathcal O)=0$. Blow up once more. The exceptional quadric $G$ has normal $(-1,-1)$, the surface cuts it in a first ruling, and $Q|_G$ is trivial.

PROVED. From ample $H_0$ obtain ample $H=H_0+k\widehat Y+lQ$ with restriction $(\alpha,\beta)$, $\beta>\alpha>0$. The surface adds only to the second degree. Large $l$ makes the restriction ample on the surface since the degree on $E$ remains positive. Nakai–Moishezon gives ambient ampleness. Put $D=H+\alpha G$. Then
$$
 (nD-jG)|_G=\mathcal O(j,n(\beta-\alpha)+j).
$$
Descend in $j$ from $n\alpha$ using Serre vanishing and zero $H^1$ on the quadric. Restrictions for $j=0,1$ give the second projection and two normal coefficients spanning $\mathcal O(1)$ on a contracted ruling. Their ratio recovers the blowup coordinate. This identifies the local image with the smooth blowdown and contracts exactly $E$ on the surface.

## Limits

This changes the ambient space. Simply performing a local analytic contraction would not ensure projectivity. I did not independently establish global jet generation or all neighborhood identifications.

## Tried on

- Yang–Mills (2026-12-22) — ARGUED no evident use. Fundamental group preservation alone controls no measure.
- Shafarevich-type questions for projective threefolds — ARGUED, untested for preserving additional conditions such as largeness. The lemma preserves just the specified group data.
