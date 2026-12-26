---
name: Cancellation of inverse viscosity in a weighted Hessian
does: Trade singular second derivatives of a log density for cubic first derivatives multiplied by derivatives of a trial field.
use_when: The same log density produces both the transport velocity and the integration weight in an index form.
kind: bound
field: Viscous transport on metric measure spaces
status: proved
checked: CHECKED by Codex by independent integration by parts on a closed smooth manifold and a direct moment bound.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Giglis-distributional-curvature-characterization-of-Alexandrov-spaces-September-24-2026/main.pdf §4.3, acceleration error and inverse viscosity cancellation (heat-index.tex)
found: 2026-12-22
---

## Statement

PROVED in a rough heat-flow setting. Here is the smooth identity isolated from that proof. Take a closed Riemannian manifold with volume $dm$, smooth $\rho>0$, $c>0$, $b=c\log\rho$, $w=\nabla b$, a smooth gradient field $Y$, $\alpha=Yb$, $D=\operatorname{div}Y$, $A=\nabla_Y Y$. Use $\Delta=\operatorname{div}\nabla$. Then
$$
 \int\rho(\alpha^2\Delta b-|w|^2\operatorname{Hess}b(Y,Y))\,dm
 =\int\rho(-2\alpha\langle w,\nabla_wY\rangle+
 |w|^2\alpha D+|w|^2\langle w,A\rangle)\,dm.
$$
CHECKED. If $Y$ and its first derivative are uniformly bounded, $\int\rho |w|^4/c^2=O(1)$ and $\int\rho |w|^2=o(1)$, the left side divided by $c$ tends to zero. The integrals may include time on a common interval with the same bounds.

## Why it works

Move $\Delta b$ onto $\rho\alpha^2$. This gives $-\rho\alpha^2|w|^2/c$ and $-2\rho\alpha(\operatorname{Hess}b(w,Y)+\langle w,\nabla_wY\rangle)$. Write the other Hessian as $Y\alpha-\langle w,A\rangle$. Moving $Y$ off $\alpha$ supplies the opposite two singular terms because $\nabla\rho=\rho w/c$ and $Y|w|^2=2\operatorname{Hess}b(Y,w)$. The remainder divided by $c$ costs at most a fixed multiple of $\int \rho (|w|^2/c)|w|$, controlled by Cauchy–Schwarz.

## Limits

Absolute values before the two integrations lose the cancellation. Boundary terms need their own treatment. In the source, rough coefficients require weighted estimates and the singular Bochner part is kept as a positive measure paired with a one-sided Laplacian bound. I did not verify those estimates or the terminal trace.

## Tried on

- Yang–Mills (2026-12-22) — ARGUED, no current use. Haar integration permits the identity on finite products of compact Lie groups. The moment scaling is decisive. For a normalized local Gaussian of variance $c$, $w=-x$ and $\int \rho|w|^4/c^2=d(d+2)$ in dimension $d$. Using all links loses uniformity before any nonabelian gain.
