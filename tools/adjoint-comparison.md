---
name: Adjoint comparison for a perturbed raising operator
does: Preserve a coercive difference of squares through a perturbation controlled only in commutator form.
use_when: A principal perturbation is too costly in norm but its leading commutators cancel.
kind: bound
field: Elliptic systems and tensor tomography
status: proved
checked: CHECKED by Codex by expanding the two ordered products and testing the finite trace obstruction. Angular symbol estimates not replayed.
source: https://github.com/openai/math/blob/25d68c071b/preprints/Smooth-Anisotropic-Uniqueness-in-the-Calderon-Problem-from-One-Boundary-Patch-September-24-2026/paper.pdf §5.2–5.5, raising estimate and coercivity proof | https://github.com/openai/math/blob/25d68c071b/preprints/Determination-of-a-metric-and-a-unitary-connection-from-one-boundary-patch-October-5-2026/paper.pdf §5.3–5.5, scalar and system coercivity
found: 2026-12-22
---

## Statement

**PROVED · Abstract step extracted from the scalar proof.** Work on a common invariant test domain for $T,U,Z$ and their adjoints in a Hilbert space (finite matrices suffice). Set $B=T^*+Z$, $P=2T+U+J$. On a test subspace assume
\[
 \|Tv\|^2-\|Bv\|^2\ge cN(v)^2,\qquad
 |\langle Ev,v\rangle|\le e N(v)^2,\qquad \|Jv\|\le jN(v),
\]
where $N$ is a norm there, $0\le e<4c$, $0\le j<\sqrt{4c-e}$, $[A,B]=AB-BA$ and
\[
 E=2[T^*,U]+2[U^*,T]+[U^*,U]-2\{UZ+(UZ)^*\}.
\]
Then $\|Pv\|\ge(\sqrt{4c-e}-j)N(v)$. The estimates need only hold on the indicated subspace. The operators may map it out of itself.

## Why it works

**CHECKED** Subtract $\|(2B+U^*)v\|^2$ from $\|(2T+U)v\|^2$. The mixed terms from the second are $2U B+2B^*U^*$ as quadratic forms. The difference is exactly four times the original difference plus $\langle Ev,v\rangle$. Discard the auxiliary nonnegative square and subtract the norm cost of $J$. No bound on $\|Uv\|/N(v)$ occurs.

**PROVED · Application.** On mean-zero angular functions, $T$ raises the spherical harmonic degree and $B$ lowers it, with $Z$ the correction for the one-degree shift in the weight. A concave log-radius supplies the positive Hessian term of size $k^3\beta$ at degree $k\ge1$, $\beta$ the magnitude of its gradient. Splitting the negative divergence square, using a fraction of order $1/\beta$ of a second pointwise bound, retains a derivative cost $k/\beta$ even for $k\gg\beta$. The norm squared includes
\[
 \int \|\nabla v\|_0^2+\beta^2\|v\|_1^2+
       \beta^{-1}\|\nabla v\|_{1/2}^2+\beta\|v\|_{3/2}^2
\]
with fiber Sobolev norms. In $U$ the two-base-derivative coefficient is a real scalar independent of angle. Scalar principal commutators lose one order and $[U^*,U]=[U^*-U,U]$ loses the third base derivative. Remaining terms have base orders $2,1,0$, angular orders at most $1,2,3$ and small coefficients times $\beta^{-1},1,\beta$ respectively. Integrate once for base order two. In the matrix paper only the scalar principal part gets this treatment. The matrix remainder is bounded separately by first angular derivatives and radius times first base derivatives.

## Limits

Noncommuting top symbols can leave a fourth-order error. A fiber constant must be treated separately. **CHECKED** For finite square matrices on the full space with $Z=0$, the sum of $\|Te_i\|^2-\|T^*e_i\|^2$ over an orthonormal basis vanishes. Positive coercivity then requires a restriction, a boundary contribution or a modified comparison.

## Tried on

- **ARGUED · Yang–Mills (2026-12-22), open, worth testing.** Try the raising and lowering parts of multiplication by a fundamental SU(2) character on a gauge-invariant cut. First test the trace obstruction with a finite representation cutoff and track the discarded top spin. In the one-character chain $\chi_1\chi_j=\chi_{j+1}+\chi_{j-1}$ in integer highest-weight notation, raising is a unilateral shift. **CHECKED** The norm difference with its adjoint is zero on every $j\ge1$. This kills the bare comparison, leaving weighted, interacting couplings to test. A bilateral U(1) shift gives zero everywhere. Any repair must retain a uniform physical-scale margin and connect to a transfer bound.
- **ARGUED · Tensor tomography with conjugate points (2026-12-22), untested.** Try retaining the top perturbation in a weighted Pestov estimate. Check the principal commutator before estimating lower orders.
