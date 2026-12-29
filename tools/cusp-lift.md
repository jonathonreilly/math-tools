---
name: Polynomial lifting along a cusp
does: Parametrize a three-equation lift over a comaximal pair by one free variable, even over rings with zero divisors.
use_when: A parametrized cusp has been perturbed by multiples of a common parameter and division by that parameter loses a fibre.
kind: construction
field: Affine algebraic geometry
status: proved
checked: Codex checked the elimination, inverse composites and critical fibre by hand.
source: https://github.com/openai/math/blob/25d68c071b/preprints/An-explicit-noncoordinate-polynomial-with-affine-three-space-zero-fibre-September-24-2026/paper.pdf §§2–3 and Appendix A
found: 2026-12-26
---

## Statement

**PROVED.** In a commutative unital ring $B$ let $x^2+y^3=hs$ and $\alpha h+\beta y=1$. Form
\[
 S=2U^3V+3U^4W+h(V^2-3U^2W^2)+h^2W^3.
\]
Then
\[
 B[U,V,W]/(U^3+hV-x,-U^2+hW-y,S-s)=B[T],
 \qquad T=\alpha U+\beta(V+UW).
\]
Use the following inverse in the order written.
\[
 U=hT-\beta x,\quad G=yT+\alpha x,\quad
 A=y+U^2,\quad C=s-hG^2+2UyG,
\]
\[
 W=\alpha(1+\beta y)A+\beta^2 C,\qquad V=G-UW.
\]

## Why it works

**CHECKED.** Replacing $V$ by $G-UW$ modulo $hW=y+U^2$ gives $hG-yU=x$ and $S=hG^2-2UyG+y^2W$. Hence $W$ must solve $hW=A,\ y^2W=C$. The difference $y^2A-hC=(hG-yU)^2+y^3-hs$ vanishes. Weight the two equations by $\alpha(1+\beta y),\beta^2$ to get $W$ uniquely. Compatibility gives both equations back. The rows $(-y,h),(\alpha,\beta)$ have determinant $-1$, giving precisely the inverse above. No cancellation of $h$ occurs.

**PROVED — Example.** In $\mathbb C[h,U,V,W]$ set $x=U^3+hV,\ y=-U^2+hW,\ s=S$ and
$F=h-1+2s^2x-3sy^2+3s^3y$. On $F=0$, first present $h,x,y,s$ independently with $F=0,\ x^2+y^3=hs$. Translating $X=x+s^3,\ Y=y-s^2$ gives $s=X^2+Y^3$, so this base is a plane. Modulo $(h,y)$ one has $x^2=0$ and $2s^2x=1$, proving comaximality. The lift gives an affine three-space. **CHECKED.** In the ambient ring $X^2+Y^3=s(1+F)$. At $(2,0,-1/2,1/2)$ one has $(X,Y,s)=(0,0,1)$, so $F=-1$ and $dF=0$. Adding dummy variables preserves that obstruction to being a coordinate.

## Limits

At $h=y=x=s=0$ over a field the quotient has a nonzero nilpotent $U$ with $U^2=0$. Keeping $S=s$ matters even though the cusp identity follows after multiplication by $h$. No classification of embeddings has been checked.

## Tried on

- Yang–Mills (2026-12-26) — **ARGUED.** No direct use. Polynomial elimination gives no control of Haar densities or winding contributions.
- Abhyankar–Sathaye in ambient dimension three (2026-12-26) — **ARGUED, open.** A reduction would need a one-dimensional base and a lift in three independent ambient variables retaining an off-fibre critical point. Dropping one perturbation removes the free solution of the two linear equations.
