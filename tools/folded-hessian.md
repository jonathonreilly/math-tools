---
name: Folded Gaussian kernels for a path Hessian
does: Ordering absolute values gives a supporting field for a nested log-cosh integral and certifies its entropy dual.
use_when: Linear variation in a covariance path produces hidden derivatives of the normalized kernels.
kind: bound
field: Ising spin glasses and perceptrons
status: proved
checked: CHECKED by Codex — derived the normalized score contribution, the boundary of the cone and the flat-interval requirement. No check of the finite-volume cavity approximation.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/The-free-energy-of-the-Ising-random-perceptron-September-24-2026/build/sections/model.tex#L17-L77 §2, recursion | https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/The-free-energy-of-the-Ising-random-perceptron-September-24-2026/build/sections/variational.tex#L233-L448 §3, folded transition and Hessian | https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/The-free-energy-of-the-Ising-random-perceptron-September-24-2026/build/sections/cavity.tex#L317-L441 §7, attainment by exchangeability
found: 2026-12-22
---

## Statement

**PROVED, with prior concavity results CITED.** On \(0=\zeta_0<\cdots<\zeta_k=1\), put \(w_i=\zeta_{i+1}-\zeta_i\). Take \(0=h_{-1}\le h_0\le\cdots\le h_{k-1}<\infty\). Start with \(U_{k-1}(x)=\log\cosh x-h_{k-1}/2\). For \(i=k-1,\ldots,0\) put \(Y=x+\sqrt{h_i-h_{i-1}}G\) with standard normal \(G\), and
\[
 U_{i-1}(x)=\zeta_i^{-1}\log E e^{\zeta_i U_i(Y)},\qquad
 K_i F(x)=E[F(Y)e^{\zeta_i(U_i(Y)-U_{i-1}(x))}]
\]
using \(EU_i(Y)\) at coefficient zero. Write \(\ell(h)=U_{-1}(0)\), \(\rho_i=K_0\cdots K_i\bigl[(U_i')^2\bigr]\, (0)\). For any other nonnegative nondecreasing step field \(h'\) on a common refinement,
\[
 \ell(h')\le\ell(h)-\tfrac12\sum_i w_i(h'_i-h_i)\rho_i .
\]
Consequently the supremum of \(\ell(h')+\frac12\int h'\rho\) over all such fields is attained at \(h\). Concavity is along linear interpolation of paths.

## Why it works

**PROVED.** In the strict cone the derivative in level \(i\) is \(-w_i\rho_i/2\) by Gaussian differentiation of the two adjacent variances, including the terminal subtraction. For variance \(s>0\) and \(x\ge0\) the density after folding to \(y=|Y|\) is proportional to \(e^{-y^2/(2s)}\cosh(xy/s)e^{\zeta_i U_i(y)}\). The ratio for larger to smaller starts increases in \(y\) since \(x\tanh(xy/s)\) increases in \(x\). Thus the kernels preserve both senses of monotonicity in absolute value.

**CHECKED.** The transforms preserve convexity and evenness by Hölder and reflection. For \(l\le i<j\), \(A_l=\partial_{h_j}U_l=-w_j K_{l+1}\cdots K_j[(U_j')^2]/2\) is nonincreasing as the radius grows. Thus \(2U_i'A_i'\le0\). Differentiating each earlier normalized transition adds \(\zeta_l\) times the conditional covariance between \(A_l\) and the propagated squared derivative. Opposite monotonicities make every term nonpositive. Adding a common constant to all levels changes only the starting Gaussian variance and additive shifts. The squared response therefore increases. Hence \(M_{ij}=w_i\partial_{h_j}\rho_i=-2\ell_{ij}\) is symmetric with off-diagonal entries nonpositive and row sums nonnegative. Its quadratic form is the sum of row sums times \(v_i^2\) and \((-M_{ij})(v_i-v_j)^2\) over \(i<j\). Add \(\epsilon(i+1)\) to both paths then take the limit for ties.

## Limits

**PROVED.** To identify an unknown overlap \(p\), coordinate exchangeability tests the response against functions of \(p\). This gives only \(E[\rho\mid p]=p\) on the path parameter space. Row 10 rounds without splitting flat intervals of \(p\), so each rounded response and its \(L^1\) limit are measurable in \(p\). This yields equality. A constant \(p=1/2\) and an increasing zero-one step with that mean show why the measurability matters. The argument uses a centered terminal spin law.

## Tried on

- **ARGUED · SU(2) (2026-12-22), no direct use.** Test first whether folding a proposed radial kernel preserves likelihood order after conditioning. Even a positive answer leaves the derivative of the normalized law and the row-sum direction to check. There is no log-cosh hierarchy for the Wilson pressure here.
