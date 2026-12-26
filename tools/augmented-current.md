---
name: Gaussian completion of a stiffness deficit
does: Convert an upper bound on random cell Hessians into an exact variance identity and a variational improvement.
use_when: Cell stiffness can be negative and a noncommuting symmetry rotates the current.
kind: bound
field: Nonlinear sigma models
status: proved
checked: CHECKED covariance, conditional change of variables and adjoint identity here. No verification of the entire Fourier band analysis.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Sharp-mass-bounds-for-the-two-dimensional-O4-model-September-23-2026/paper.pdf §3.3–3.8, Gaussian augmentation and variance gain | https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/The-canonical-massive-continuum-limit-of-the-two-dimensional-O3-model-October-4-2026/massive-continuum-o3.pdf §2.2–2.3, stiffness decrease and initial reduction
found: 2026-12-22
---

## Statement

**PROVED.** Here is the finite-dimensional form. Given boundary data \(\omega\), write the stiffness in fixed real coordinates as
\(H=E\sum_c w_c^2 H_c-\operatorname{Cov}(j)\), with \(\sum w_c^2=1\), integrable symmetric cell Hessians \(H_c(\omega)\le hI\), and square-integrable conditional current \(j(\omega)\). This decomposition follows by differentiating a product of conditional partition functions with linear twist weights \(w_c\). Choose \(v>h\), an orthogonal projection \(P\), \(0<c_0<v-h\). For independent standard Gaussian vectors \(n_c,m_c\), independent also of \(\omega\), put
\[
 C_c=vI-H_c-c_0P,\qquad
 J=j+\sum_c w_c(\sqrt{C_c}n_c+\sqrt{c_0}Pm_c).
\]
Then \(H=vI-\operatorname{Cov}(J)\). Suppose the joint law has conditional coordinates \(p\) with smooth density proportional to \(e^{-V(p)}\) and commuting constant derivatives \(\partial_i\). Take real \(F=A\cdot J\) and real smooth \(Y_i\) with two integrable integrations by parts and no boundary terms (e.g. polynomial growth of derivatives through order two, Gaussian tails and polynomial growth of the derivatives of \(V\)). For positive denominator,
\[
 A^THA\le v|A|^2-
 \frac{(\sum_i E\,Y_i\partial_i F)^2}
 {E\sum_{ij}[(\partial_jY_i)(\partial_iY_j)+Y_iY_j\partial_i\partial_jV]}.
\]

## Why it works

**CHECKED.** The added conditional covariance is \(vI-\sum w_c^2H_c\). For \(S=\sum(-\partial_i+\partial_i V)Y_i\), \(E(S\mid\text{base})=0\). Commuting a derivative across the adjoint gives the Hessian term and one further integration by parts gives the crossed derivative term. The denominator is \(E S^2\) and \(E FS\) is the numerator before squaring. Cauchy–Schwarz yields the result.

**PROVED · Choice that makes the estimate useful.** On \(L^2\) square cells \(w_c=1/L\). For a unit \(3\times2\) test \(A\), choose a unit imaginary quaternion \(a\) perpendicular to both columns, \(A'=-a\times A\). Reserve \(P\) for the color \(a\). Project its Gaussian onto gradients of boundary-zero modes \(f\) with Gram matrix \(G=L^{-2}\sum\nabla f\nabla f^T>0\). The potential \(\theta=p\cdot f\) has coefficient covariance \((c_0G)^{-1}\). Remove its rotation from all rings and the matching Gaussian drift from the noises. Conditional on \(p\) the rotations preserve Haar measure, then the residual Gaussian change is orthogonal followed by translation. This order avoids differentiating a spurious determinant.

Test the adjoint with reciprocal-frequency weighted currents in the \(A'\) direction of the phase-shifted modes. The bracket supplies a factor two. For frequencies \(k+l=n\ne0\), use
\[
 |\sin\angle(k,n)\sin\angle(l,n)|\le\min(1,\min(|k|,|l|)/|n|).
\]
Indeed the larger frequency has transverse component at most the smaller one's magnitude. This eliminates the extra logarithm in the transverse convolution. The paper gets variance gain at least \(\log L/\pi-C_J(\log B+(\log L)^2/v)\) in its long band (\(B\) the large coupling envelope), then chooses \(\log L\) near \(\sqrt{h\log B}\). That rate needs the other band and pin estimates of §3.

## Limits

Gaussian completion by itself gives no saving. The numerator must pay for \(v-h\) and all derivative errors. Taking absolute squares of the whole derivative array early loses the crossed cancellation. Perpendicularity is special to the two columns. In the O(3) companion a different first step uses a one-site Hessian upper bound \(aI\) on \(S^2\) to force \(M=E(v_0\cdot q)^2\) for a unit \(v_0\) to satisfy \((1-3M)^2\le M(a+6)\). This follows by integrating along \(\nabla(v_0\cdot q)\) twice. It buys a strict improvement before iteration.

## Tried on

- **ARGUED · Yang–Mills (2026-12-22), open, high priority.** Condition on cell faces and use the Hessian of a physical boundary flux. Start with two adjacent blocks. Compute the pairing \(E\,Y\partial F\) after enforcing Gauss invariance. Pure gauge variations annihilate invariant observables. Reject if the surviving pairing vanishes, if the color rank prevents a transverse test, or if the excess over \(v-h\) shrinks in physical units. Repeat the pairing with U(1), where a gain explicitly proportional to the bracket must disappear. The [opposite-slice test](../work/openai/b03/wilson.md) identifies a related conditional force and the extra functional inequality needed to control the pressure.
