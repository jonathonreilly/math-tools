---
name: Integral descent and a persistent lower bound on ray degrees
does: A cohomological descent criterion preserves fixed denominators through arbitrarily many given birational steps.
use_when: The linear combination is real, individual summands have rational integral lifts, and clearing denominators anew at each step loses uniformity.
kind: bound
field: Analytic birational geometry
status: proved
checked: CHECKED by Codex for the exponential sequence, adjacent powers, transport on curves and the cutoff.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Log-abundance-for-compact-Kahler-spaces-under-logarithmic-Iitaka-subadditivity-October-6-2026/build/sections/03c-restricted-induction.tex#L65-L221 (Integral degree-two descent and fixed grid) and https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Log-abundance-for-compact-Kahler-spaces-under-logarithmic-Iitaka-subadditivity-October-6-2026/build/sections/03-programs.tex#L243-L278 (Descent without changing a Cartier exponent)
found: 2026-12-26
---

## Statement

**PROVED.** Suppose \(f:X\to Z\) is a projective surjection of normal complex analytic spaces with connected fibres, \(f_*\mathcal O_X=\mathcal O_Z\) and \(R^i f_*\mathcal O_X=0\) for \(i>0\). Locally on the base assume a Kawamata log terminal (klt) pair on the inverse image with relatively ample negative adjoint. Then \(f^*:H^2(Z,\mathbb Z)\to H^2(X,\mathbb Z)\) is injective with image precisely the classes of degree zero on every contracted compact curve.

On a compact Kähler space start with \(\alpha=\sum_{j=1}^r a_j\gamma_j\), \(r\ge1,\ a_j>0\), \(\gamma_j\in H^2(X,\mathbb Q)\) nonnegative on compact curves and \(m_j\gamma_j\) integral for fixed integers \(m_j>0\). Along given projective birational steps \(X_i\to Z_i\leftarrow X_{i+1}\) with the first map as above and \(\alpha_i\) zero on all its contracted curves, descend each summand then pull it back. At every step
\[
 \alpha_i\cdot C>0\quad\Longrightarrow\quad
 \alpha_i\cdot C\ge\delta=\min_j a_j/m_j
\]
for integral compact curves \(C\). On klt \(d\)-folds with \(\alpha_i\) nef and the ordinary canonical ray length bound \(2d\), one choice \(t>2d/\delta\) makes every \((K+t\alpha_i)\)-negative extremal ray \(\alpha_i\)-trivial.

## Why it works

**PROVED.** The exponential sequence gives \(R^1 f_*\mathbb Z=0\) and \(R^2 f_*\mathbb Z\simeq R^1 f_*\mathcal O_X^*\). Thus even a class not globally a Chern class has its edge germ represented by a line after shrinking. Its fibre degrees vanish. **CITED.** Analytic relative base point freeness gives generation for *all* large powers. The maps of powers \(m,m+1\) are constant on connected projective fibres since their degrees vanish. They factor over the normal base. Divide the two descended lines to kill the original edge germ. Integral Leray proves both assertions.

**CHECKED.** Positivity forces each summand to annihilate every contracted curve. To test a surviving curve downstairs, lift a multisection, whose positive degree preserves the sign. The integral lifts persist. A positive integer pairing in any one summand pays at least \(\delta\), so the bounded negative canonical term cannot compensate it for the stated \(t\).

## Limits

**CHECKED.** Descent of only powers divisible by \(m\) would leave an \(m\)-torsion obstruction. Allowing signed summands also breaks the argument, since positive real differences of integral multiples need not stay away from zero. The lemma asserts neither existence nor termination of a program. I did not audit the cited relative generation theorem.

## Tried on

- **ARGUED · Yang–Mills (2026-12-26).** No use seen for Wilson energies. Continuous small changes of links already lack this fixed integral spacing. Representation labels alone do not quantize the transfer eigenvalues.
- **ARGUED · Termination of flips (2026-12-26).** Use to freeze a nef class during a scaling argument. A sequence of steps not annihilating the class fails the first transport test. Even a fixed grid does not bound the number of zero steps.
