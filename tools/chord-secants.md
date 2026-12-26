---
name: Eliminating aligned radial errors by paired secants
does: Cancel a common target norm at two radii and rule out a nonzero maximal defect on aligned chords.
use_when: An invertible sphere map preserves endpoint distances but opposite radial errors might balance.
kind: rigidity
field: Banach space geometry
status: proved
checked: Codex checked the cancellation, the equality boundary and both chord regimes.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/A-positive-solution-to-Tingleys-problem-September-23-2026/paper.pdf §§3–5, especially §5, secant estimate and the two chord regimes
found: 2026-12-26
---

## Statement

PROVED. Suppose $f:S_X\to S_Y$ is a surjective isometry of real Banach unit spheres and
$$
 |D_q(a,c)|=\left|\|f(a)-q f(c)\|-\|a-qc\|\right|\le M
$$
for every pair of unit vectors and $0\le q\le1$. Take unit $y,v\in X,w\in Y$, $b=f(y)$, $0<t<1$, positive $p,r,s,u$, and sphere endpoints
$$
 x=ty+pv,\quad z=ty-rv,\qquad f(x)=tb+sw,\quad f(z)=tb-uw.
$$
If $s-p=r-u=M$, then $M=0$. Section 3 attains a hypothetical positive supremum by choosing its sign via inversion, freezing the radius by uniform 2-Lipschitz dependence and taking an ultrapower. Section 4 provides [alignment](support-return.md).

## Why it works

CHECKED. Suppose $M>0$. Write $d=p+r=s+u\le2,\ A=p/d,\ B=u/d,\ e=1-t$. Choose $h=\min(t/s,e/u)$, $\theta=hs/p$. In
$$
 uD_{t-sh}(x,y)-sD_{t+uh}(z,y)
 =us(\|(r/u)v+hy\|-\|(p/s)v+hy\|)
$$
one defect vanishes at an endpoint and $sr-up=Md$. Divide by $Md$ to get a secant slope K. Every norming functional $\phi$ of $v+\theta y$ satisfies
$$
 e/p\le\phi(v)\le K\le
 \begin{cases}1-B&B\le e,\\ B&B>e.\end{cases}
$$
Indeed $0<\theta\le t/p$. Comparing supports at these two parameters, the y-component increases and the v-component decreases as the parameter increases. At $t/p$ the v-component is at least $e/p$. The secant dominates the earlier support, and at $B=e$ both defects vanish.

PROVED. If $B>e$, then $pu/(de)\ge1$. Any support L at v has $B\ge\phi(v)\ge1+\theta(L(y)-1)$. Equality throughout would make L a support at the displaced vector too, forcing $1\le B$. Thus $1-L(y)>(1-B)/\theta=pu/(de)\ge1$. From $r-tL(y)\le1$ get $u<r<1$, hence $A>e$. Inverting and swapping endpoints exchanges A and B and replaces v by $-w$, giving the opposite support sign at w. For small positive $\eta$, $\|sw+\eta b\|>s$ while $\|pv+\eta y\|<p$ by compactness of supports on the two-dimensional span. This violates the bound at $t-\eta$.

If $A,B\le e$, the two secants give $e\le d\min(A(1-B),B(1-A))<1/2$, since $A+B<1$. Then $p/t<r/e,\ s/t\ge u/e$. Convexity gives $\|y+(r/e)v\|>1/t$ by extrapolation from 0 and $p/t$, but $\|b+(u/e)w\|\le1/t$ by interpolation. Multiplication by e gives equal sphere distances, impossible.

## Limits

The sign argument needs every support, the inverse and a bound at all radii. A defect controlled at one radius cannot be substituted. I did not kernel-check this proof.

## Tried on

- ARGUED · Yang–Mills (2026-12-26) · No use identified. The two partition functions lack an exact common norm and an inverse preserving endpoint data. Convexity in the coupling alone leaves the cancellation unproved.
