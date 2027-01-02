---
name: Moving an inscribed ball toward lattice contacts
does: Convert a lattice-free interior into quadratic exclusion tests on low-dimensional projections.
use_when: A covering radius bound just misses and a few known boundary points could move the center into a better lattice fiber.
kind: bound
field: Discrete convex geometry
status: proved
checked: CHECKED the rescaling, strict inequality and minimization on the nonnegative quadrant by hand. The finite box covers were not rerun.
source: https://hexagonmath.org/2612.09673v1 §§8.2–8.3, projection and interpolation with contacts
found: 2026-12-29
---

## Statement

PROVED. Let convex $C$ have no interior point of a full lattice $\Lambda$ and contain a closed unit ball in its interior. Let $\pi$ be an orthogonal projection with lattice image $\pi\Lambda$ and with covering radius of $\Lambda\cap\ker\pi$ in the kernel at most $\sqrt R$. Denote by $c$ the projected center and by $w,z$ projections of two points of $C$, possibly equal. Then for $a\in\pi\Lambda$, $u,v\ge0$,
$$|c-a+u(w-a)+v(z-a)|^2+R(1+u+v)^2>1.$$
Thus a single violation excludes the proposed geometry.

## Why it works

Take the convex average of the ball and two points with weights proportional to $1,u,v$. The new closed ball stays interior and has radius $1/(1+u+v)$. A non-strict reverse inequality leaves a closed ball of radius at least $\sqrt R$ in the fiber over $a$. The lattice there is a translate of the kernel lattice, a contradiction.

CHECKED. In one extra coordinate set $b=(c-a,\sqrt R)$ and take columns $D=((w-a,\sqrt R),(z-a,\sqrt R))$. Minimize $|b+Dt|^2$ over $t\ge0$. Check the vertex, both rays and a feasible solution of $D^tDt=-D^tb$. If singular, any interior minimizer can move in a null direction to a ray. No search over mixing parameters is necessary.

## Limits

If the original ball only touches the boundary one must revisit strictness. Contacts need not be lattice points, but $a$ must be a projected lattice point.

## Tried on

- Yang–Mills (2026-12-29) · ARGUED. No direct gauge application. There is no known empty convex body for the transfer spectrum here.
- Higher-dimensional flatness bounds (2026-12-29) · After projecting along short dual forms, try two contacts before using a finer lattice covering. Open.
