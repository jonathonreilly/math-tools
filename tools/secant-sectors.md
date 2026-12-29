---
name: Matching tilted sectors by secants of a common boundary
does: Builds a finite cover with an explicit count and a certified second-order area saving.
use_when: Adjacent directional sectors must stay joined and two opposing families can cancel first-order displacement.
kind: counterexample
field: Convex geometry
status: proved
checked: Codex checked the crossing, radial identity, polynomial integral and remainder budget
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Finite-angular-cylinder-covers-below-the-half-area-bound-September-27-2026/main.pdf §§2–4 and §6, Quantitative coverage criterion and A vanishing radial margin
found: 2026-12-26
---

## Statement

**PROVED.** Put $H=\sqrt2$ and $K=\{(x,y,Ht):0\le t\le1,\ |y|\le t,\ |x|\le1-t\}$. Its minimum orthogonal shadow area is $H$. Choose $0<\tau<1$, integer $n$ with $\Delta=2/n\le\tau^2$, and $0\le\eta\le1/8$ with $2\eta-(2+2\eta)\tau-\tau^2/4\ge0$. For each consecutive pair $l,r$ of the grid $-1+j\Delta$ put
\[
 \alpha=(1+lr)/4,\quad \beta=(l+r)/4,\quad d(q)=q^2(1+q^2)/16,\quad
 T=1/2+\tau^2(\eta+\max_{[l,r]}d).
\]
Sweep $(0,qu,Hu)$ and $(qu,0,H(1-u))$, $l\le q\le r,\ 0\le u\le T$, along the full lines of directions $(1,\tau\alpha,H\tau\beta)$ and $(-\tau\alpha,1,H\tau\beta)$ respectively. These $2n$ cylinders cover $K$ and the total area $S$ of their perpendicular triangular bases satisfies
\[
 |S/H-1/2-(2\eta-1/240)\tau^2|\le2\tau^4.
\]
For example $\eta=1/1000,\ 0<\tau\le1/2000$ give a strict saving with $n=\lceil2/\tau^2\rceil$.

## Why it works

At either endpoint $q$, $\alpha-q\beta=(1-q^2)/4$. Thus the lines of neighboring sectors agree there. Bracket $y$ by the first crossing of the grid values $qt+\tau x(1-q^2)/4$. The intercept height $u=t-\tau x\beta$ is nonnegative even if the sequence is nonmonotone. Bracket $x$ in the reflected family to obtain $v=1-t+\tau y\beta'$.

**CHECKED.** If both miss, $u,v>1/2$, so $u,v\le1/2+\tau/2$. Write $y=qu+\tau x\alpha$, $x=pv-\tau y\alpha'$. With $a=u-1/2,b=v-1/2$,
\[
a(1-\tau xq)+b(1+\tau yp)=\tau^2(x^2\alpha+y^2\alpha')-\tau x(\beta-q/2)+\tau y(\beta'-p/2).
\]
The leading coefficient is bounded by $d(p)+d(q)+3\tau/2+\Delta/4$ since the exact surplus at $x=p/2,y=q/2$ with limiting coefficients is $(p^2-q^2)^2/16$. The remaining slope errors cost at most $\tau\Delta/4$, contradicting the margin. Projection gives $S/H=\sum\Delta T^2(1+\tau^2(\alpha^2+2\beta^2))^{-1/2}$. The integrals of $d$ and $(1+q^2)^2/16+q^2/2$ are $1/15$ and $17/30$, giving $-1/240$. Taylor and mesh errors cost at most $(59/64+1)\tau^4$.

## Limits

A shared plane alone does not imply shared radial coverage. The remainder estimate uses the weighted sum of interval lengths. The number of sectors diverges as tilt decreases. Choosing $\eta=25\tau/4$ and $n=\lceil8/\tau^2\rceil$ gives the cubic variant for $\tau\le1/50$, saving for $\tau\le1/4000$.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED. No use seen for the covering itself. A scalar cancellation between two orientations without controlling the second-order error in the trace would also hold for abelian fields.
- Optimal cylinder covering constant in three dimensions (2026-12-26) — ARGUED, open as an optimization direction. Vary the boundary function and minimize the projected cost subject to the joint radial inequality.
