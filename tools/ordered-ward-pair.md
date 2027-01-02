---
name: Ordered double integration by parts for noncommuting currents
does: Bounds a current variance from below using pairs of derivatives with the higher frequency acting twice.
use_when: A single integration by parts leaves three uncontrolled currents and interchanging rotations adds commutators.
kind: bound
field: Principal chiral models
status: proved
checked: CHECKED by the reader for the adjoint order, frequency loss and a four-dimensional plaquette test.
source: https://github.com/david44hello/paper_one_loop_mass_gap_2d_principal_chiral_models/blob/963aec77aed55fe6f1dec7e6d8babb24d2b82cf4/one_loop_mass_gap_2d_principal_chiral_models_v3.pdf §§2.3–2.4 pp. 8–11, (5)–(16) and Proposition 2.3 p. 7
found: 2026-12-26
---

## Statement

PROVED (score step). Work on a probability space with a real algebra of tests stable under derivations $D_u$ satisfying $\mathbb E D_u F=\mathbb E Z_u F$. Require the scores and all products and derivatives used below in that domain with finite expectations, $J$ and $S$ square integrable. For finitely many ordered pairs set
\[
s_i=Z_{f_i} Z_{g_i}-D_{f_i}Z_{g_i},\qquad S=\sum_i s_i.
\]
Then $ES=0$, $E SJ=\sum_i E D_{g_i}D_{f_i}J$, and for $E S^2>0$,
\[
\operatorname{Var}J\ge\frac{(\sum_i E D_{g_i}D_{f_i}J)^2}{E S^2}.
\]
For each unordered pair in the denominator apply the identity to the index of **higher** frequency, so both derivatives hit the lower-frequency $s_j$. Count off-diagonal terms twice. Complex modes may be paired by conjugation to give real sums.

## Why it works

CHECKED. In $E D_f(Z_gJ)$ remove the derivative of $Z_g$, leaving $E Z_g D_fJ$. The second adjoint gives $E D_gD_fJ$ without commuting anything. When estimating $E D_gD_f(Z_uZ_w-D_uZ_w)$ this gives two products of first derivatives, two terms with a second derivative and one third derivative.

PROVED application. For a constant unit Lie algebra valued one-form $A$ in two dimensions take opposite carriers with amplitudes $a/|k|$ and $i[A\hat k,a]/|k|^2$, the same real boundary cutoff, all orthonormal colours $a$. The Casimir sum and quarter-turn average give $c_G/2$ where $\sum_a|[X,a]|^2=c_G|X|^2$. For $p=|k|\ge q=|l|\ge M$, summing $p^{-3}q^{-1}$ over the annulus costs one logarithm because the inner sum is $O(p)$. Reversing the powers can cost the ratio of the radii.

## Limits

The score identity alone gives no bound on the denominator. I did not verify all cutoff errors or the CITED two-colour estimate. The two-dimensional frequency count cannot be imported into four dimensions. Complements the library's stiffness-completion and augmented-current.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED. Worked for a local test, open for the gap. The [four-dimensional calculation](../work/2026-12-23/b00/transfer.md) uses adjacent links and a spectator holonomy. The mixed response disappears for nonoverlapping supports or commuting colour algebra. CHECKED in §3 there that strictly internal adjoint scores disappear on conditioning in the [slab test](slab-force-covariance.md). A derivative on retained links would have to survive that projection and pay its contact cost.
