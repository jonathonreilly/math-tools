---
name: Removing a volume-scale mass from a determinant weight
does: Transfer rare-event bounds through fixed signed powers of determinants using a regularized conditional law and a lowest-eigenvalue tail.
use_when: One-coordinate perturbations cost bounded trace against the regularized inverse, while the unregularized inverse can be singular.
kind: comparison
field: Random operators and statistical mechanics
status: conditional
checked: CHECKED by Codex by hand as a new companion to plaquette-pinning. The cited manuscript motivates the periodic comparison only. No formal check of measure or operator steps.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/An-infinite-finitely-presented-residually-finite-2-group-October-5-2026/residually-finite-torsion.pdf §4, comparing periodic and truncated substitutions (motivation only) (https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/An-infinite-finitely-presented-residually-finite-2-group-October-5-2026/build/sections/shifts.tex#L150-L356)
found: 2026-12-28
---

## Statement

CHECKED reader derivation. Let a reference probability on finitely many coordinates of standard Borel spaces carry finitely many measurable positive semidefinite real matrices $A_i$ of fixed sizes at a given volume. Sizes may grow with the volume. Choose $\delta>0$, fixed real $\alpha_i$, and put $B_i=A_i+\delta I$. Assume that for all configurations
$$\delta\operatorname{Tr}B_i^{-1}\le C_i,\qquad
\operatorname{Tr}(B_i^{-1}(A'_i-A_i))\le J_i$$
whenever the prime changes one coordinate, in either order. Suppose $C=\sum_i 2|\alpha_i|C_i$ and $J=\sum_i|\alpha_i|J_i$ are uniformly bounded. The regularized probability $P_\delta$ has density proportional to $\prod_i\det(B_i)^{\alpha_i}$ relative to the reference. Each of its single-coordinate conditionals is bounded by $e^J$ times the corresponding reference conditional.

For $\lambda=\min_i\lambda_{\min}(A_i)$ suppose
$$P_\delta(\lambda<y\delta)\le\eta y^m,\qquad 0<y\le1,\quad \eta\le1/2,\quad m>2C.$$
Then the unregularized product $\prod_i\det(A_i)^{\alpha_i}$ defines a finite nonzero tilted probability $P_0$ after normalization, and for nonnegative measurable $F$
$$\mathbb E_0 F\le 2e^{2C}\left(1+\frac{2C\eta}{m-2C}\right)^{1/2}
(\mathbb E_\delta F^2)^{1/2}.$$
Use a uniform positive margin in $m-2C$ for a uniform estimate.

## Why it works

CHECKED. On conjugating by $B_i^{-1/2}$ the inequality $\log t\le t-1$ gives $\log\det B_i'-\log\det B_i\le J_i$. Reversing the change bounds the absolute value. Thus conditional oscillation of the log weight is at most $J$. At each fixed volume a finite path of coordinate changes also bounds the regularized weight above and below by positive constants. The tail excludes zeros almost surely for both $P_\delta$ and the reference.

For each eigenvalue $u>0$,
$$\log(1+\delta/u)\le \frac{2\delta}{u+\delta}\big(1+\log_+(\delta/\lambda)\big).$$
For $u\ge\delta$ use $\log(1+\delta/u)\le\delta/u$. Below $\delta$ use $\log(2\delta/u)$. Thus the weight ratio $W=\prod_i(\det A_i/\det B_i)^{\alpha_i}$ satisfies
$$|\log W|\le C(1+\log_+(\delta/\lambda)).$$
Its mean under $P_\delta$ is at least $e^{-C}/2$ on retaining only $\lambda\ge\delta$. Its second moment is at most $e^{2C}(1+2C\eta/(m-2C))$ by tail integration. Divide the Cauchy bound on $\mathbb E_\delta FW$ by the mean.

**CHECKED application.** Use the four-dimensional SU(2) law and $A_{jD}$ of [plaquette-pinning](plaquette-pinning.md) with $\delta=D^{-4}$ and finitely many fixed positive integer cover factors $j$. Each diagonal block of $B_j^{-1}$ has norm at most 17. Indeed integrate $e^{-\delta t}$ times the diagonal heat block norm, at most one through time one and at most $8((jD)^{-4}+t^{-2})$ thereafter by the return bound in that entry. Thus $C_j=51j^4$ works. Changing one base link changes $j^4$ edges. As forms each new edge energy minus the old one is bounded above by twice the squared norms at its two endpoints. Taking traces gives $J_j=204j^4$.

Now $H=\exp(204\sum_j|\alpha_j|j^4)$ is independent of $D$. For $\beta=O(D^{2/5})$, use (2) of that entry with fixed integer $m>2C+4$, $s=yD^{-4}$. The factor $\eta=D^4(HK C_m D^{-4})^m$ tends to zero. This justifies the singular tilt. For $F=e^{q|\Psi|}-1$ apply (3) under the **regularized** law with $2q$, since $F^2\le e^{2q|\Psi|}-1$. The stretched exponential persists with a smaller exponent constant. This reasoning uses only the single-coordinate version of (3) before deducing its tilt version.

In particular write $\mathbb E$ for unweighted Wilson probability at side $D$. For each fixed real $\alpha$ and all sufficiently large $D$,
$$\left|\log\frac{\mathbb E(\det A_{2D})^{\alpha/16}}{\mathbb E(\det A_D)^\alpha}\right|=O(e^{-cD^{4/5}}).$$
The ratio is the expectation of $\exp(\alpha\Psi/8)$ under the tilt by $(\det A_D)^\alpha$. Apply the exponential excess bound, then take the logarithm near one.

## Limits

Both trace hypotheses must hold under changes on the same sample space. A bound on the trace per site without the perturbation estimate does not control conditional probabilities. A common fixed null space forces $\lambda=0$ unless removed consistently. The constants can be large for large fixed powers. No uniform statement for growing powers, arbitrary covers in the weight or indefinite Hessians follows.

## Tried on

- Yang–Mills (2026-12-28) · CHECKED for the displayed ratio with both expectations on the same side-$D$ Wilson field. ARGUED · open for interacting integration. First compare a proposed factor to a positive covariant Laplacian and check its conditional variation after regularization. Replacing the numerator by a new independent field on side $2D$ breaks the walk cancellation.
- Lattice gauge theories with dynamical matter (2026-12-28) · ARGUED · untested beyond the stated operators. Test diagonal Green bounds and low-mode tails before using a massless determinant. A symmetry-protected zero mode kills the direct argument.
