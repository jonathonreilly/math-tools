---
name: Antipodal Gram determinant bound in dimension three
does: Control the average volume of opposite perturbations by a trace cost and a signed quadratic saving.
use_when: Two positive Gram matrices sum to a fixed matrix and a local absolute bound loses cancellation.
kind: bound
field: Matrix inequalities
status: proved
checked: Reader derived the eigenvalue formula and checked both isotropic and trace-free test families
source: https://arxiv.org/pdf/2612.40804 Supplement Appendix C, (C19)–(C24), PDF p. 22
found: 2026-12-26
---

## Statement

PROVED. Let $H$ be real symmetric $3\times3$ with $-I\preceq H\preceq I$. Then
$$\frac{\sqrt{\det(I+H)}+\sqrt{\det(I-H)}}{2}
\le 1+\frac{(\mathrm{tr}H)^2}{8}-\frac{5\,\mathrm{tr}(H^2)}{24}.$$
Thus for a sign-symmetric random $H$ one can bound the expectation of either volume by averaging just two second moments. For a fixed positive definite midpoint $G$, normalize $G\pm D$ by $H=G^{-1/2}DG^{-1/2}$ and multiply the bound by $\sqrt{\det G}$.

## Why it works

CHECKED. Square the left side. The determinant sum is $2+(\mathrm{tr}H)^2-\mathrm{tr}(H^2)$ by the elementary symmetric functions. The cross term uses $\sqrt{\det(I-H^2)}\le (1-\mathrm{tr}(H^2)/3)^{3/2}\le1-\mathrm{tr}(H^2)/3$ by arithmetic versus geometric means. Divide by four and take the tangent line of square root at one. No small-perturbation expansion.

## Limits

CHECKED. $H=\mathrm{diag}(t,-t,0)$ gives $\sqrt{1-t^2}\le1-5t^2/12$. For $H=tI$ the paired mean is at least one by convexity. A saving requires $3\mathbb E(\mathrm{tr}H)^2<5\mathbb E\mathrm{tr}(H^2)$. The cubic cancellation does not remove even degrees above two in higher dimensions.

## Tried on

- Yang–Mills (2026-12-26), ARGUED. Test a pair of opposite deformations of a three-color SU(2) block Gram matrix before taking absolute values. First check the sign of the displayed second-moment difference and whether the actual factor is a positive half power. A Gaussian integral typically gives the inverse power, killing this direct implementation. No Wilson pressure identity established.
