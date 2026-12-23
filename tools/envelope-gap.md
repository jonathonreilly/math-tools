---
name: Convex envelope gap as a transport weight
does: Produces a nonnegative velocity variance and a gradient square without differentiating the moving contacts.
use_when: Large excursions of a potential need to supply dissipation in a transported norm.
kind: multiscale
field: Hamilton–Jacobi equations
status: proved
checked: CHECKED by Codex, fixed-chord differentiation and variance identity by hand
source: https://arxiv.org/pdf/2612.32945v1#page=35 (§6.4, equation (6.3), Appendix C.1, pp. 35–36)
found: 2026-12-22
---

## Statement

PROVED. Fix $h>0$, a compact interval $I$ and a $C^1$ real height $J(t,y)$ on a time rectangle with $y\in I$, $u=J_y$, $|u|\le V$ and $J_t+u^2/2=e$. Let $\Delta$ be $J+y^2/(2h)$ minus its lower convex envelope in $y$. Then $0\le\Delta\le hV^2/2$. At distance $>4hV$ from the ends of $I$, almost everywhere on a gap with nearest contacts $l<y<r$,
$$(\partial_t+u\partial_y)\Delta=e-e_c+\frac{(y-l)(r-y)}{2h^2}+\tfrac12|\Delta_y|^2,$$
where $e_c$ linearly interpolates $e$ at $l,r$. On the contact set put $e_c=e$ and the geometric term is zero.

## Why it works

CHECKED. In the chord formula the weighted mean square distance to the feet is $(y-l)(r-y)$. Its square root $z$ bounds the mean distance, giving the upper bound by maximizing $Vz-z^2/(2h)$. For a strict gap the exact mean distance $2z^2/(r-l)$ gives $r-l<4hV$. Tangency makes the endpoint velocities differ by $(r-l)/h$. At a time of differentiability, a fixed minimizing chord touches the envelope value from above in time, so their derivatives agree. Substitute the PDE, complete the square about the mean foot velocity, and use its weighted variance.

## Limits

Weighting by $\exp(-\theta\Delta/2)$ with $\theta>0$ reverses the sign of the two favorable terms. Variation of the weight in higher spatial derivatives and the source difference still cost energy. I did not check the shock-profile certificates.

## Tried on

- Yang–Mills (2026-12-22) — ARGUED, failed for applying this directly to $\log Z$ in the coupling. That function is convex by the action variance identity, so adding a positive parabola leaves zero envelope gap. A different dynamical potential would be required.
