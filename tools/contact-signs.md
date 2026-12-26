---
name: Sign certificates at exact contacts and across unbounded gaps
does: Converts additive errors into quadratic errors at zeros and reduces a periodic barrier to endpoint tests.
use_when: A finite approximation misses the required double zeros by tiny amounts.
kind: computation-to-proof
field: Approximation theory
status: proved
checked: CHECKED by Codex · the derivative inequalities by hand and all barrier endpoints in two periods by a separate rational calculation.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/An-atomic-certificate-for-triangular-lattice-universal-optimality-September-26-2026/paper.pdf §6, deleted jets and sine-product lower bound | https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Universal-optimality-of-the-triangular-lattice-September-23-2026/paper.pdf §5, quotients and exponential supports | https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/A-sharp-Fourier-certificate-for-planar-circle-packing-September-23-2026/paper.pdf §4, Taylor quotients and unbounded region
found: 2026-12-22
---

## Statement

**PROVED.** On a half-gap $s=m+yx$, $0\le x\le1$, suppose $H\in C^\nu$ vanishes to order at least $\nu$ at $m$ with $\nu=1$ or $2$. Use $\nu=1$ only to the right, or include the sign of the displacement. For an approximation $J$ with $\|(H-J)^{(\nu)}\|_\infty\le E$ define
$$D_{m,\nu}J(s)=\frac{J(s)-\sum_{r<\nu}J^{(r)}(m)(s-m)^r/r!}{(s-m)^\nu}.$$
If a polynomial approximates this continuous quotient within $\delta$ and every Bernstein coefficient on $[0,1]$ exceeds $\delta+E/\nu!$, then $H(s)/(s-m)^\nu>0$ including its limiting value. Use $-H$ for the opposite sign.

For a periodic tail set $P(s)=\prod_{a\in I}(2\sin(\pi(s-a)/L))^2$ with nonempty distinct residues $I$. A uniform lower bound $P(s)\ge c\,\mathrm{dist}(s,L\mathbb Z+I)^2$ follows by checking $P''(m)/2$ at nodes and $4P((m+n)/2)/(n-m)^2$ at consecutive-node midpoints. Thus a term $\lambda P$, $\lambda>0$, absorbs a remainder with zero values and slopes at the relevant nodes and second derivative bounded below by $-2\lambda c$. A convex target after subtraction of its tangent can be kept on the favorable side.

## Why it works

**CHECKED.** Taylor's integral formula on the **difference** costs $E/\nu!$ independently of tiny $|s-m|$. Bernstein weights are nonnegative and sum to one. For a Taylor polynomial $\sum_{r=0}^d a_rx^r$ use coefficients $\sum_{r\le j}a_r\binom jr/\binom dr$. In the tail, $\log(P(s)/(s-m)^2)$ is concave on each half-gap. The removed factor contributes $2[(s-m)^{-2}-(\pi/L)^2\csc^2(\pi(s-m)/L)]\le0$ to the second derivative. All other contributions are negative.

**CHECKED.** For the residues of $u^2+uv+v^2$, the [calculation](../work/openai/b00/sine_bounds.py) and log give $c=0.68$ for period 12 and $c=0.054$ for period 36, improved to $3$ on $[14.5,23]$ for the latter. This check avoids the Fourier coefficient tables. Reflect sine arguments to $[0,\pi/2]$, use a lower bound for $\pi$ from $16\arctan(1/5)-4\arctan(1/239)$ by alternating partial sums, then use the sine polynomial through degree 15 from below. The printed millionths round down.

## Limits

**ARGUED.** Without exact vanishing, subtracting the jet changes the question. A uniform value error alone gives no curvature bound. This verifies the barriers, leaving the papers' finite interpolation and Bernstein arrays unchecked here.

## Tried on

- Yang–Mills (2026-12-22) · ARGUED, untested. Useful only after deriving a residual with exact Ward cancellations and derivative estimates uniform in lattice spacing. A surviving linear term at a two-sided contact kills this test.
- ARGUED (2026-12-22) · Untested. Sharp sphere-packing bounds in other dimensions, especially to certify a proposed sign at many simultaneous contacts.
