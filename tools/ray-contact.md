---
name: Propagating contact by logarithmic ray integrals
does: Force a nonnegative homogeneous defect to vanish everywhere from one zero and relative agreement of directional integrals.
use_when: One can compare marginal energy drops along different coordinates but cannot differentiate at contact.
kind: rigidity
field: Tensor geometry and analysis
status: proved
checked: Codex checked the interior argument including the scale anomaly, Fatou bound and endpoint derivatives.
source: "[Tripod defect and comparison](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/The-matrix-multiplication-exponent-is-nine-fourths-November-24-2026/build/contact.tex#L418-L504) · [Strong minimum principle](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/The-matrix-multiplication-exponent-is-nine-fourths-November-24-2026/build/contact.tex#L588-L681)"
found: 2026-12-26
---

## Statement

PROVED in three variables. CHECKED extension to any finite $k\ge2$. On the positive orthant suppose $0\le f(x)\le C/\sum_i x_i$, $f(rx)=f(x)/r$, and $f$ is locally Lipschitz and locally semiconvex (add a suitable quadratic on each small ball to get convexity). Assume locally uniformly in $x$ that
$$|f(x+(t+h)e_i)-f(x+te_i)|\le C_x h/t^2\quad(t\ge1,\ 0<h<1).$$
Set $J_i(x)=\int_0^\infty [f(x+te_i)-1_{t\le1}f(x)]\,dt/t$. Suppose $|J_i-J_j|\le C_x f(x)$ with constants locally bounded. One interior zero implies $f\equiv0$.

## Why it works

CHECKED. At a zero $v$ all $J_i(v)$ equal $J\ge0$. Dilation gives $J_i(rv) = J/r$ there (at other points a logarithmic correction remains). Dilate one coordinate at a time, $v^i=v+\epsilon\sum_{j\le i}v_j e_j$. In $S=\sum_i[J_i(v^i)-J_i(v^{i-1})]$ the cost to change directions is bounded by $C\max_i f(v^i)$. Thus $S/\epsilon$ is bounded. With $g_i(t)=f(v+te_i)$,
$$\liminf S/\epsilon\ \ge\ \sum_i v_i\int_0^\infty g_i'(t)\,dt/t.$$
Indeed the subtractions telescope to zero. Near zero compare each shifted increment to its own unshifted one, losing at most $C\epsilon t$ by semiconvexity. The tail assumption controls infinity. Slopes on the moving segments converge a.e. by sandwiching between adjoining fixed-length slopes of the convexified function, then shrinking that length. Fatou now applies.

Any positive $g_i'(0+)$ would give a divergent positive integral, and the negative part near zero is bounded after division by $t$ by semiconvexity. All these derivatives vanish. The directional derivative at a minimum is nonnegative and sublinear here, so $f(v^i)=o(\epsilon)$ and $S/\epsilon\to-J$. Integration by parts gives $-J\ge\sum_i v_i\int g_i(t)\,dt/t^2\ge0$. Hence every positive coordinate ray from $v$ consists of zeros. Iterate and dilate.

## Limits

The hard input is relative comparison, including at contact. In the paper $x_i$ are reciprocal arm lengths and $f$ is the excess over $\sum_i 1/x_i-1/\sum_i x_i$. I did not rederive the tensor energy comparison or include its separate face argument. An additive error in comparing directions destroys the switching estimate.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED, untested for limiting anisotropic defects. Test rescaling first. A physical mass scale violates exact homogeneity of a generic finite-volume correction. Even a homogeneous limit needs a zero and a comparison carrying nonabelian information. Axis permutation gives agreement only at equal lengths.
- Sharp geometric inequalities (2026-12-26) · ARGUED, open for equality classifications with a reciprocal length law. Test a boundary zero separately.
