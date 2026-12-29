---
name: Removing a fixed pseudoeffective error at a prescribed character
does: An unbounded family of invariant twisted sections yields a positive untwisted power with the same specified linearization.
use_when: A determinant construction keeps one fixed unwanted line while powers of the target vary.
kind: construction
field: Complex algebraic geometry
status: proved
checked: CHECKED by Codex for the common field, degree cancellation, fixed ideal and interpolation at zero
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Invariant-anticanonical-indices-and-conversion-of-twisted-differentials-September-26-2026/build/source/sections/introduction.tex#L98-L127 (§ on error conversion) | https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Invariant-anticanonical-indices-and-conversion-of-twisted-differentials-September-26-2026/build/source/sections/conversion.tex#L331-L423 (§ on all exponents) | https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Cohomological-transfer-and-equivariant-anticanonical-sections-September-26-2026/build/source/sections/transfer.tex#L1-L209 (§ on character-sensitive transfer) | https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Bounded-anticanonical-metrics-on-klt-pairs-and-torus-quotients-September-26-2026/build/source/sections/criterion.tex#L142-L169 (§ on discrepancy rounding) | https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Bounded-anticanonical-metrics-on-klt-pairs-and-torus-quotients-September-26-2026/build/source/sections/criterion.tex#L220-L266 (§ on the small mixture)
found: 2026-12-26
---

## Statement

**PROVED.** On a smooth connected complex projective $X$ suppose $L=-K_X$ has a smooth semipositive Hermitian metric. Let an algebraic torus $T$ act, and let $P,M$ be linearized lines with underlying $P=L$ and $-M$ pseudoeffective. If $H^0(X,M+iP)^T\ne0$ for an unbounded set of positive integers, then $H^0(X,mP)^T\ne0$ for some integer $m>0$. A character shift on $P$ is allowed **on both sides**. With trivial $T$ this removes a fixed divisor error without requiring an Euler premise.

## Why it works

**PROVED.** Write $N_i=M+iP$. For each index take the field of ratios of invariant sections of equal positive multiples of $N_i$, allowing all such multiples. For available indices $p<q<b$,
$(b-p)N_q=(b-q)N_p+(q-p)N_b$ equivariantly. Multiplying numerator and denominator by common invariant sections puts both extreme ratio fields into the middle one. Using an earlier and a later index gives equality at all interior indices. Take the relative algebraic closure of that field for the base $Y$. The same identity makes horizontal orders affine in $i$, hence their slopes nonnegative. Divide out vertical minima on a normal equidimensional model. This gives an invariant map $f^*(kB)\to kP'$ on a resolution $\pi:V\to X$, $P'=\pi^*P$.

**CHECKED.** If two independent invariant sections $u_1,u_2$ of $E+jkP'$ on the generic fiber existed, with $E=K_{V/X}$ naturally linearized, clear base poles. Multiply $u_1^k,u_1^{k-1}u_2$ by $s_i^k\gamma^{b-i-jk}$, where $\gamma$ is the map above, $s_i$ the input and $b>i+jk$. Both have degree $kE+kN_b$ up to the same base twist. The ratio is unchanged. The ratio field dominates base twists by taking a common denominator of independent ratios and pulling back a big polarization. Clearing the twist and dropping $kE$ forces the ratio into the base field.

**PROVED.** Rank one yields a bounded semipositive metric on $kB$ by high fiber moments. At zero mix in a small horizontally positive metric upstairs using $-M$ pseudoeffective. The resulting strictly positive base metric on $-K_Y+D_*$ has multiplier ideal $\mathcal J$ containing $\mathcal O(-D_*)$ since multiplying the density by the local boundary equation squared makes it integrable. Its pullback correction is exceptional. Bounded twists preserve the ideal. Nadel vanishing (**CITED**) makes $\chi(\mathcal O(D_*)\mathcal J\otimes\mathcal O(jkB))$ equal to $h^0$ even at zero. There it is positive by the inclusion. One of $j=1,\ldots,\dim Y+1$ works. Lift and discard exceptional poles.

## Limits

No uniform bound on $k$. The singular direct-image and equivariant metric results were not reverified. A related **PROVED** version in the klt companion starts instead from a projective complex $\mathbb Q$-factorial klt pair $(W,D)$ with effective rational boundary, nef $P=-(K_W+D)$, and a smooth projective resolution with bounded semipositive pullback metric and nonzero structure-sheaf Euler characteristic. It yields a section of some positive Cartier multiple. There $R=K_S-\pi^*(K_W+D)$ is rounded up to an effective exceptional $E$. The fractional part $E-R$ has coefficients below one. A small fixed positive mixture preserves integrability by Hölder, and the integral divisor metric of the moving remainder $aH$ contributes exactly $\mathcal O(-aH)$, canceling it before Euler interpolation.

## Tried on

- **Yang–Mills (2026-12-26), ARGUED.** No direct use. Varying an integer replica exponent generally produces sums of exponentials. An identity at exponent zero cannot determine the positive exponents by polynomial interpolation.
- **Anticanonical nonvanishing for nef bundles (2026-12-26), ARGUED, open here.** First test whether one can keep the ideal fixed at zero and all positive twists without a smooth semipositive metric. Nefness alone does not provide the metric in this argument.
