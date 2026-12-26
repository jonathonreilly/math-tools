---
name: Finite jet closure through coalescing sampling maps
does: Continue formal one-variable variations to a collision edge and eliminate them using a scaled stationary value.
use_when: A functional identity samples unknown profiles along distinct directions which merge at a singular boundary.
kind: rigidity
field: Analytic geometry and inverse problems
status: proved
checked: Author of this entry checked the Vandermonde symbol, constant-coordinate transport and power sums by hand.
source: §4 finite web lemma https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Rigidity-of-Smooth-Billiards-with-a-Continuous-Caustic-Collar-September-24-2026/build/sections/04-continuation.tex#L107-L215 | §4 line endpoint determination https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Rigidity-of-Smooth-Billiards-with-a-Continuous-Caustic-Collar-September-24-2026/build/sections/04-continuation.tex#L291-L485
found: 2026-12-22
---

## Statement

**PROVED.** On an open real rectangle \(I\times(0,\delta_*)\), let \(B,w_i,\psi_i\), \(1\le i\le m\), be analytic locally across the rectangle, \(\psi_i\) real on real points, \(w_i\ne0\), and \(d\psi_i\) nonzero with pairwise distinct directions everywhere. If formal one-variable germs \(f_i\) at the sampled values of one interior point satisfy
\[
 \sum_i w_i(a,\delta) f_i(\psi_i(a,\delta))=B(a,\delta)
\]
formally, they converge and continue along the rectangle. If the maps extend analytically to \(\delta=0\) with \(\psi_i=a+O(\delta)\), \(\partial_a\psi_i=1+O(\delta)\), each continued germ extends to the edge over compact subintervals of \(I\).

**PROVED, isolation step.** For \(k\ge2\), \(r\ne0\), \(f_i\in\mathbb C\), consider the formal stationary value at \(\sum z_i=1,\ z_i(0)=1/k\) of \(\sum_i(-r z_i^3/24+x f_i z_i)\). If the value is constant in \(x\), every \(f_i=0\).

## Why it works

**CHECKED.** Choose a local direction \(a\) transverse to all level curves. Apply the \(m\) derivatives \(\partial_a^{m-j}\partial_\delta^j,\ 0\le j<m\). The columns on \(f_i^{(m)}\) are \(w_i(\partial_a\psi_i)^m\) times the Vandermonde columns in \(\partial_\delta\psi_i/\partial_a\psi_i\). Thus jets below order \(m\) form a closed affine linear first-order system. Solve one analytic ODE on a section, then the transverse ODE with parameter. Formal compatibility forces the unused residual to vanish. Continue along overlapping rectangles. Near the edge hold \(\psi_i\) fixed and follow \(\partial_\delta-(\psi_{i,\delta}/\psi_{i,a})\partial_a\). This transports the value unchanged from a fixed positive section even if the system matrices blow up.

For the cubic model, invertibility of the restricted Hessian at equal steps gives the branch. Differentiating the constant critical value yields \(\sum f_i z_i=0\). The common multiplier \(-rz_i^2/8+xf_i\) equals three times the value, hence \(-r/(8k^2)\). Summing roots gives \(\sum_i\sqrt{1+8k^2xf_i/r}=k\). All positive power sums vanish, so Newton identities force the claim even for complex coefficients.

## Limits

**PROVED.** In the line problem a first deformation at order \(p\) is tested at parameter \(e\delta^{2/p}\), with value divided by \(\delta^3\). Higher deformations disappear since \(2j/p-2>0\) for \(j>p\). This is coefficientwise. **ARGUED.** The web lemma alone gives neither isolated solutions nor global single-valued continuation outside the rectangle. I did not audit the subsequent monodromy or impact variant, which also needs the area coefficient.

## Tried on

- ARGUED · Yang–Mills (2026-12-22) — No direct use seen. First test whether any proposed endpoint reduction leaves finitely many scalar profiles with distinct sampling directions. Arbitrary Wilson boundary functions do not have these data.
- ARGUED · Boundary rigidity of simple Riemannian manifolds — look for a finite family of broken-ray variations with an invertible principal symbol and a controlled coalescing limit. The one-variable hypothesis is restrictive. Untested.
