---
name: Harnack transport of a norming deficit
does: Control distances between interpolated unit vectors by transporting one scalar pairing to a Hilbert fiber.
use_when: An analytic family has unit lifts and analytic dual witnesses with exact contact.
kind: comparison
field: Banach space geometry
status: proved
checked: Codex derived the two Hilbert endpoint constants and checked the squared-pairing trick by hand. No independent reconstruction of the boundary normalization.
source: https://arxiv.org/pdf/2612.37423v1 Theorem 3.2, Proposition 3.3, Theorems 4.3 and 5.4, PDF pp. 14–16 and 19–22
found: 2026-12-29
---

## Statement

PROVED · Core estimate of Proposition 3.3, with the analytic inputs explicit. On the strip \(0<\Re z<2\) take normed fibers \(X_z\) with \(X_1\) Hilbert. Fix \(0<\theta<1\). Suppose two sections \(F,G\) have unit norm everywhere, and a dual section \(U\) has norm one, \(U(G)=1\) and \(h=U(F)\) holomorphic. Set \(X=X_\theta\), \(t=\|F(\theta)-G(\theta)\|\), \(c=\cot(\pi\theta/4)\). Then
\[
4\delta_X(t)/c \le \|F(1)-G(1)\|^2 \le 4c\min(t/2,\rho_X(t)).
\]
Here \(\delta_X(t)\) is the infimum of \(1-\|(x+y)/2\|\) over unit pairs at distance at least \(t\), and \(\rho_X(t)\) the supremum of \((\|x+ty\|+\|x-ty\|)/2-1\) over unit pairs.

PROVED · In particular, let \(X\) be complex \(n\)-dimensional, isometric to the center of a complex interpolation family of measurable norms on \(\mathbb C^n\) on the disk boundary. Assume upper and lower Euclidean comparison factors with integrable logarithms, and Hilbert norms on the arc \(e^{2\pi i t},0<t<\theta\). Its unit sphere admits a homeomorphism onto the Euclidean unit sphere with forward exponent \(1/(2-\theta)\), constant \(\sqrt{2(2-\theta)c}\), inverse exponent \(\theta\), constant \(2(c/(2\theta))^{\theta/2}\).

## Why it works

CHECKED · For \(x=F(\theta),y=G(\theta)\), \(u=1-\Re h\) is nonnegative harmonic. Testing the midpoint against \(U\) gives \(u(\theta)\ge2\delta_X(t)\). Testing \(2y-x\) gives \(u(\theta)\le2\rho_X(t)\), and duality gives \(u(\theta)\le t\). At 1 the Riesz vector must equal \(G(1)\), so the square distance equals \(2u(1)\). Strip Harnack in both directions gives the claim. A dual lift norming the midpoint instead gives \(k\) pairing with \((F+G)/2\). Use \(1-\Re(k^2)\) to bound the squared distance at 1 by \(4c(1-\|(x+y)/2\|^2)\).

PROVED · Normalize the Hilbert boundary and reflect the opposite family by antiduality. CITED · Interpolation duality and reiteration. The middle line is its own polar in fixed Euclidean coordinates, hence Euclidean. Unique extremal lifts give inverse evaluations. Substitute \(\delta(t)\ge(\theta/2)(t/2)^{2/\theta}\), \(\rho(t)\le t^{2/(2-\theta)}(2-\theta)/2\).

## Limits

The strip distance matters. The constant diverges at the left boundary. Analyticity of a normalized vector or of a real-valued energy does not follow from analytic dependence of its unnormalized numerator.

## Tried on

- ARGUED · Yang–Mills (2026-12-29) — Try transporting a small replica deficit between couplings. First check whether a bounded analytic pairing exists in a common strip. If a nonnegative harmonic deficit vanishes at an interior decoupled point, it vanishes identically by the minimum principle. This kills a naive continuation from zero coupling. A shrinking strip also loses uniformity. Outcome failed for that continuation.
- ARGUED · Uniform homeomorphism of spheres of uniformly convex spaces (2026-12-29) — extending the lift construction beyond interpolation families is the missing input.
