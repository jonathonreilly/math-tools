---
name: Gaussian contour for a latest endpoint
does: Turn a product of windowed oscillations into positive gap dampings and an outer frequency bounded by its decay rate.
use_when: The total frequency is controlled while individual frequencies are much larger and a product must remain in the original family.
kind: construction
field: Harmonic analysis
status: proved
checked: CHECKED here by contour deformation, a general arity bound and a divergence test at equality. The multiscale schedule was not checked.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Uniform-quasipolynomial-time-trace-reconstruction-October-5-2026/uniform-trace-reconstruction.pdf §3 Converting a balanced product to a feature, Gaussian contour and endpoint telescoping
found: 2026-12-22
---

## Statement

PROVED · The paper uses at most four factors and \(\rho=1/2.002\). CHECKED · The same identity works for any fixed integer \(m\ge1\), \(0<\rho<m^{-1/2}\), \(\sigma,b>0\), real \(x_1\le\cdots\le x_m\), and \(t_j\in\mathbb R\) with \(|\sum t_j|\le b\). Put
\[
 \Omega=\sum_{j=1}^m(u_j+t_j),\quad
 v_j=b+iu_j\ (j<m),\quad v_m=-mb-\rho|\Omega|+iu_m,
\]
\[
 d\nu(u)=\left(\frac{\sigma}{\sqrt{2\pi}}\right)^m
 e^{\sigma^2\sum_jv_j^2/2}(1+i\rho\,\operatorname{sgn}\Omega)\,du .
\]
Then
\[
 \prod_j e^{-x_j^2/(2\sigma^2)+it_jx_j}
 =\int e^{(-b-\rho|\Omega|+i\Omega)x_m}
 \prod_{j<m} e^{-(jb+i\sum_{l\le j}(u_l+t_l))(x_{j+1}-x_j)}d\nu(u).
\]
For \(L\ge0\), \(|\nu|\{\|u\|_\infty>L\}\le C\exp(C\sigma^2b^2-c\sigma^2L^2)\), with positive constants depending only on \(m,\rho\).

## Why it works

PROVED · Invert the Gaussian on the imaginary axis against \(e^{v_j x_j}\) with density \(\sigma e^{\sigma^2v_j^2/2}dv_j/(i\sqrt{2\pi})\). Move all but the last integration to vertical lines at \(b\). Fix those variables, then bend the last contour along the displayed graph. Its two slopes have absolute value below one, so horizontal connectors at large height have Gaussian decay even for negative \(x_m\). The last differential gives the complex factor in \(\nu\). Recenter at \(x_m\) and subtract each partial sum on its following gap. Ties cost nothing.

CHECKED · Write \(\delta=1-m\rho^2>0\). Using \(|\Omega|\le\sqrt m\|u\|_2+b\) and completing a square gives
\[
 \sum(\operatorname{Re}v_j)^2
 \le(1-\delta/2)\|u\|_2^2+
 \big[m-1+(m+\rho)^2(1+2m\rho^2/\delta)\big]b^2.
\]
This proves joint absolute convergence at fixed positions and the stated Gaussian tail. For \(x_m\ge0\) the entire position factor has modulus at most one. The paper cancels earlier endpoints by prefix agreement before using this uniform estimate. [Distinct gap assignments](gap-charging.md) then control merged tuples.

## Limits

At \(\rho=1/\sqrt m\), take \(t=0\) and \(u\) in a fixed-width tube about the positive diagonal ray. The quadratic decay along the ray cancels, leaving linear growth from \(mb\). This contour has infinite total variation there. The net frequency hypothesis controls variation. Individual inner angles may still be large. A uniform tail claim fails if arbitrarily large negative endpoints are admitted.

## Tried on

- Yang–Mills (2026-12-22) · ARGUED · No direct application. For smeared Euclidean time insertions test whether ordered positions can be restricted to a nonnegative latest time after subtracting vacuum terms, and whether \(\sigma b\) remains bounded in physical units. The created damping concerns auxiliary weights alone. Untested.
