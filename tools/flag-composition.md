---
name: Nonvanishing on the Cartan summand by flag degeneration
does: Glues nonzero matrix coefficients along a Bruhat chain to prove that a composed intertwiner survives projection to the Cartan summand.
use_when: Individual tensor couplings exist but their composition could vanish on the highest-weight component of the inputs.
kind: algebraic
field: Representation theory
status: proved
checked: Codex by hand, order of the unipotent bridge, cancellation of torus factors and limiting projection
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Tensor-Saturation-for-Even-Spin-Groups-September-24-2026/Tensor-Saturation-for-Even-Spin-Groups-September-24-2026.pdf §2.2, flag composition lemma, applied in §5
found: 2026-12-22
---

## Statement

**PROVED.** Let \(G\) be a simply connected complex semisimple group, \(B\) a positive Borel containing a maximal torus, \(U^\pm\) the opposite unipotent radicals, \(W\) the Weyl group. Use \(u\ge v\) when \(vB\in\overline{BuB/B}\). Let \(a(t)=\exp(t\rho)\) for regular dominant real Cartan generator \(\rho\). For dominant integral \(h_0,\ldots,h_s,\theta_1,\ldots,\theta_s\), take intertwiners
\[
 T_j: V(h_{j-1})\otimes V(\theta_j)\longrightarrow V(h_j).
\]
At a flag \(b_j=g_jB\), take \(z_j\) on the line \(g_j\mathbb C v_{\theta_j}\), where \(v_\lambda\) is a highest vector. Require the highest coordinate of \(T_j(v_{h_{j-1}}\otimes z_j)\) to be nonzero. Write \(u_j,v_j'\) for the fixed flags approached by \(a(t)b_j\) at \(-\infty,+\infty\). If \(v_j'\ge u_{j+1}\) for all adjacent pairs, the sequential composition is nonzero on
\(V(h_0)\otimes V(\sum_j\theta_j)\), the second factor embedded as the Cartan summand of \(\bigotimes V(\theta_j)\).

## Why it works

**PROVED.** For \(v\ge u\) the intersection \(U^+v\cap U^-u\) supplies a connecting flag. Indeed points of \(U^+v\) approach \(u\) and near \(u\) a small positive factor can be removed in the local \(U^+U^-\) chart. For a common fixed flag \(p\) join \(n^-p\) to \(n^+p\) using \(n^-a(-t)n^+a(t)p\). This approaches the first flag, while its image after time \(t\) approaches the second. The remaining negative factor preserves the future cell. Repeatedly increase the gaps to approximate all flags, in order, along one orbit.

**CHECKED.** Choose input vectors \(z_j^0\) at the common starting flag and times \(t_j\). Put \(F_j(x)=T_j(x\otimes a(t_j)z_j^0)\), \(C_z\) the composition at the untranslated inputs. Equivariance telescopes to
\[
 F_s a(t_s-t_{s-1}) F_{s-1}\cdots a(t_2-t_1)F_1
 = a(t_s)C_z a(-t_1).
\]
Rescale the translated vectors to approach the chosen representatives. Divide the intermediate torus factors by their largest eigenvalues. Strict dominance leaves only the highest lines in the limit. The resulting highest coordinate tends to the nonzero product of the individual coefficients. At a finite stage the outer factors cannot change nonvanishing. All inputs on a common flag are the simultaneous translate of the highest tensor, which lies in the Cartan summand.

## Limits

**CHECKED.** Without the order condition, separate nonzero coefficients do not preclude cancellation. No uniform matrix-element estimate follows because normalization may be arbitrarily large. I did not audit every exterior-column flag choice in §5.

## Tried on

- **ARGUED • Yang–Mills (2026-12-22, open for support only).** Apply to a specified sequence of spin couplings to test whether their highest-weight channel persists. For SU(2) test the two possible fixed-flag orders, then the actual normalized coefficient. A nonzero but vanishingly small coefficient cannot supply a mass estimate.
- **ARGUED • Exceptional-type tensor saturation (2026-12-22, exploratory).** Try to build fundamental intertwiners at compatible flags without first constructing a saturated path chain. One forbidden adjacent Bruhat comparison blocks this certificate.
