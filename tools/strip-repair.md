---
name: Shortened beams with a separately covered residual strip
does: Obtains a negative second variation of covering cost by changing the axis family on the uncovered strip.
use_when: Extending two opposed coverings until they overlap is expensive and the gap has a thin preferred direction.
kind: construction
field: Convex geometry
status: proved
checked: Codex checked the mixed-term elimination and both integrals for the net coefficient
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Finite-triangular-approximation-of-radial-sweeps-September-27-2026/main.pdf §4, Shorter beams and the strip between them
found: 2026-12-26
---

## Statement

**PROVED.** Put $\beta=1/\sqrt2$, $P(x,y,t)=(\beta x,\beta y,t)$ and $K=\{P(x,y,t): |t|\le1,\ |x|\le1-t,\ |y|\le1+t\}$. Measure perpendicular area in units $\beta^2/\sqrt2$, so half the minimum shadow costs 4. For $0<a<1/2$ set $R=2-a,\ v(p)=(1,-1)+aR(-p^2,(1-p)^2)$. Use the beam
\[
P((-1,-1)+h(p,1-p)+t v(p),t),\qquad 0\le p\le1,\ 0\le h\le R,\ |t|\le1
\]
and its reflection in both horizontal coordinates. All points missed lie in
\[
|x+y+(2at-2a^2t^3)(x-y)/2|\le
W(t)=[a(1-2t^2)+a^2t^2(1+(1-|t|)^2+t^2)+25a^3]_+ .
\]
For every $\zeta>0$ there is a finite cover of normalized cost at most
\[
 R^2\int_0^1\frac{\sqrt2\,dp}{\sqrt{1+\beta^2\|v(p)\|^2}}+
 2\sqrt2\int_{-1}^1\frac{W(t)\,dt}{\sqrt{1+(at-a^2t^3)^2}}+\zeta .
\]
The first two terms sum to $4-(\sqrt2/2-19/30)a^2+O(a^3)$.

## Why it works

For an interior miss solve $(x+1-t)/p-(y+1+t)/(1-p)=-aRt$ by monotonicity. Then $h>R$. Write $s=x+y,l=(x-y)/2,b=R(2p-1)/2,d=h-R$. The beam gives $s=-a-2atb+d$, $l=t+b+d(2p-1)/2-atQ$ with $Q=R/4+b^2/R$. Apply also to $(-s,-l)$. These give $|s|\le3a,d\le6a$ and $|Q-(1+(l-t)^2)/2|\le10a$. In $s+2atl$ the $d$ term has favorable sign. **CHECKED** subtracting $2a^2t^3l$ removes the mixed terms in both inequalities. Use $|l|\le1-|t|+3a/2$ and close the set.

Freeze the beams into triangular cylinders since $v'=-2aR(p,1-p)$. For each small height interval freeze the horizontal normal $w=(1+at-a^2t^3,1-at+a^2t^3)$ at $w_0$ and use a perpendicular rectangle of half-width $\beta(\max W+3\max\|w-w_0\|)/\|w_0\|$ spanning that interval. **CHECKED** the beam expansion gives $4-8a/3-11a^2/10$. Integrating the strip through $|t|=1/\sqrt2$ gives $8a/3+(26/15-\sqrt2/2)a^2$, to cubic error in both cases.

## Limits

The leading strip width changes sign at simple zeros. Moving integration endpoints costs $O(a^3)$ because the changed region has length $O(a)$ and integrand $O(a^2)$. For multiple zeros this estimate can fail. Fix the tilt before choosing the finite approximation tolerance below its saving.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED. No direct use seen. Geometric width of an omitted sector does not bound its Gibbs weight.
- Optimal cylinder covering constant (2026-12-26) — ARGUED, open. Optimize the strip direction under the two opposite enclosure inequalities, charging it only where the residual width is positive.
