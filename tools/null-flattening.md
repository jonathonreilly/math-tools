---
name: Flattening a quadratic constraint along a null ray
does: Turn a linear plus Lorentz-quadratic constraint into a plane while preserving null lines and parabolic widths locally.
use_when: Thin tubes follow null rays and a linear change would leave quadratic curvature.
kind: construction
field: Hyperbolic equations
status: proved
checked: CHECKED by Codex by substitution into the quadratic form and the inverse chart
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Critical-local-smoothing-for-the-three-dimensional-wave-equation-September-24-2026/paper.pdf §8, flattening a null hyperquadric and conformal wave transport
found: 2026-12-22
---

## Statement

**PROVED** (normal-form step). In coordinates $x=(t,b_1,b_2,y)$ let $q=ty-b_1^2-b_2^2$ and $F=b_2+\beta y+kq$ for real $\beta,k$. First replace $b_2$ by $b_2+\beta y$ and $t$ by $t+2\beta b_2+\beta^2y$, simultaneously. In the new coordinates still denoted $x$, put $v=(0,0,k,0)$ and
$$
 D=1+2\langle v,x\rangle_q+q(v)q(x),\qquad x'=(x+vq(x))/D
$$
with the symmetric polar form normalized by $\langle x,x\rangle_q=q(x)$. On $D\ne0$, $b'_2=F/D$, $q(x')=q(x)/D$, and the inverse of this second change uses $-v$. Null line segments away from poles map into null lines.

## Why it works

**CHECKED** The first change preserves $q$ by cancellation of both cross and square terms. Expanding $q(x+vq(x))$ gives $q(x)D$. The inverse denominator becomes $1/D$, proving inversion. The transform restricts to a fractional-linear map on a null line since $q$ is affine there. Polarization gives $q(x'-z')=q(x-z)/(D(x)D(z))$. In a bounded chart away from poles tangent errors of order $R$ in a null hyperplane therefore leave only order $R^2$ error in its normal covector by Taylor expansion.

## Limits

**ARGUED** Requires the displayed adapted coordinates and a buffer from poles. The paper separately reprojects a cut-off wave to a free solution and compares packet energies. A conformal identity alone does not preserve the time-slice norm. I did not check those operator errors.

## Tried on

- **ARGUED** Yang–Mills (2026-12-22), no direct use. The Euclidean torus has no real null directions. A local conformal chart does not respect both periodic identifications.
