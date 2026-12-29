---
name: Triangular approximation of an aligned radial sweep
does: Freezes varying segment directions with only quadratic transverse error per angular interval.
use_when: The derivative of the direction is parallel to the current intercept ray, even at a common tip.
kind: local-to-global
field: Geometric measure theory
status: proved
checked: Codex checked the signed radial collar, projected area and squeeze for true footprints
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Finite-triangular-approximation-of-radial-sweeps-September-27-2026/main.pdf §§1–2, A triangle around each frozen intercept
found: 2026-12-26
---

## Statement

**PROVED.** In $\mathbb R^3$ let $P$ be a linear plane with unit normal $e$, $a,b\in P$ independent, $p_0\in P$, $L>0$, $J$ a compact nontrivial interval. Let $R:J\to[0,\infty)$ and $\lambda:J\to\mathbb R$ be continuous and $w:J\to P$ be $C^1$ with $w'(t)=\lambda(t)(a+tb)$. For every tagged partition of $J$ one cylinder per interval covers
\[
\{p_0+\rho(a+tb)+s(e+w(t)):0\le\rho\le R(t),\ t\in J,\ |s|\le L\}.
\]
Use axis $e+w(c)$ at tag $c$. With $\kappa=|\det_P(a,b)|$, both the constructed nondegenerate triangular perpendicular bases and the actual projected sweep pieces have total area tending uniformly over tags to
$\kappa\int_J R(t)^2/(2\sqrt{1+\|w(t)\|^2})\,dt$ as mesh tends to zero.

## Why it works

For interval length $d$, midpoint $m$, set $A=L\|\lambda\|_\infty,\ C=3A+1,\ R_I=\max_I R$. The frozen intercept $p_0+ua+vb$ satisfies
\[
 u=\rho+s\int_c^t\lambda,\qquad v-tu=s\int_c^t(\xi-t)\lambda(\xi)\,d\xi.
\]
Hence $u\ge-Ad$ and $|v-mu|\le d|u|/2+Ad^2/2$. Project the triangle $-Cd\le u\le R_I+Ad,\ |v-mu|\le d(u+Cd)/2$. **CHECKED** at $u<0$ the spare half-width is $du+Cd^2/2\ge (C/2-A)d^2$, enough even at the tip. Its projected area equals $\kappa d(R_I+(A+C)d)^2/(2\sqrt{1+\|w(c)\|^2})$. Summing excesses uses $\sum d^2\le |J|\max d$. The actual projected piece lies inside and contains the projection of the $s=0$ sector, giving the same limit.

## Limits

Without alignment the transverse integral can be first order, causing a nonvanishing total cost. Uniform convergence does not imply a linear rate for continuous $R$. Vanishing $R$ and sign changes of $\lambda$ are allowed. The closed triangles cover the apex without singling out an angular derivative there.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED, untested as an approximation lemma. For an angular gauge parametrization test whether the derivative of the transport lies in the direction already being integrated. A first-order transverse component or a number of independent seams that grows faster than the mesh gain kills the transfer. No direct use for the gap seen.
