---
name: Quadratic reserve for discrete signatures at every power
does: Convert smooth concavity with derivative control into two-step matrices with at most one positive eigenvalue uniformly down to power zero.
use_when: A continuous marginal is log-concave but discretization and entrywise exponentiation may change inertia.
kind: comparison
field: Convex geometry and discrete counting
status: proved
checked: CHECKED by Codex for a simplified sufficient inequality by integrating unit differences twice
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/An-FPRAS-for-Common-Integer-Polymatroid-Bases-with-Binary-Capacities-October-5-2026/polymatroid-fpras.pdf §5, derivatives after smoothing and block signatures at every power
found: 2026-12-22
---

## Statement

CHECKED · Sufficient conditions derived from the paper's block estimate without component penalties. Let $g$ be concave and $C^3$ on a convex neighborhood of the relevant two-step unit squares in $d$ coordinates, including doubled segments. Suppose $|g_{ij}|\le A_2,\ |g_{ijk}|\le A_3$. Take $\alpha>0$, $B=A_2+\alpha+4A_3\le1$ and
$$
 d(4A_3+2B^2)\le\alpha .
$$
For $F(u)=\exp(g(u)-\alpha\|u-c\|^2/2)$, $0\le s\le1,\ \sigma=\pm1$, put
$$
 Q_{ij}=\left(\frac{F(u)F(u+\sigma e_i+\sigma e_j)}
 {F(u+\sigma e_i)F(u+\sigma e_j)}\right)^s .
$$
Then $\mathbf1\mathbf1^t-Q\succeq0$. Thus the unnormalized two-step matrix of $F^s$ has at most one positive eigenvalue. Restrict to feasible single steps and zero invalid repeated steps **after** evaluating the formula.

## Why it works

CHECKED · The logarithmic difference before taking powers is $g_{ij}(u)-\alpha\delta_{ij}+e_{ij}$ with $|e_{ij}|\le4A_3$ by the integral Hessian formula. Entrywise exponential expansion leaves error at most $s(4A_3+2B^2)$ since $s^2\le s$. The operator norm is at most $d$ times this. The positive term $s\alpha I$ pays it and $-s\nabla^2g$ is positive semidefinite. At zero power the difference vanishes. Congruence by positive diagonal factors restores the raw entries.

PROVED · The paper first convolves a slowly varying log-concave integral with six independent uniform increments per coordinate. Derivatives can hit distinct factors, and subtraction of the unshifted value uses zero integral of each derivative. CITED · Prékopa preserves log concavity.

## Limits

ARGUED · Large curvature relative to a unit step can invalidate the small-error test. The Gaussian changes the count, with log cost $\alpha\|u-c\|^2/2$ at power one. I checked the sufficient criterion above, not every scale exponent or the additional component penalties in the paper.

## Tried on

- Yang–Mills (2026-12-22), ARGUED · Test on a blocked positive density in local coordinates. Stop if the Hessian has a positive direction or the necessary quadratic change has extensive cost in the two geometries. Compact angular coordinates do not give a global concave chart.
- Log concavity of lattice-point marginals, ARGUED · Most useful where the smoothing radius fits between the lattice step and the variation scale.
