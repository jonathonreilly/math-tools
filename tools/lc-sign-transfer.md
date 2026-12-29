---
name: Transporting a valuation inequality by perturbing a common boundary
does: An exact initial grading transports a universal sign test in both directions between a germ and its cone.
use_when: The test has unbounded possible degree but only finitely many equations must survive at a time.
kind: comparison
field: Birational geometry
status: proved
checked: CHECKED by Codex for the sign, coefficient reserve and use on opposite ratios
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Uniform-Cartier-sections-for-Fano-type-contractions-September-25-2026/build/sections/F-degeneration.tex#L1-L34 (§ on degeneration, setup) | https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Uniform-Cartier-sections-for-Fano-type-contractions-September-25-2026/build/sections/E-lc-slices.tex#L537-L575 (§ on slice boundaries) | https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Uniform-Cartier-sections-for-Fano-type-contractions-September-25-2026/build/sections/F-degeneration.tex#L308-L429 (§ on sign transfer) | https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Uniform-Cartier-sections-for-Fano-type-contractions-September-25-2026/build/sections/G-pinning.tex#L301-L380 (§ on non-cancellation)
found: 2026-12-26
---

## Statement

**PROVED.** Let $(S,x)$ be a complex klt germ with a rational top form $\omega$ of divisor zero, $0\ne h$ regular and $(S,H=\operatorname{div}h)$ log canonical. A finite cyclic group fixing $x$ acts étale in codimension one and $h,\omega$ have the same character. Take finitely many invariant $f_j=F_j/h^{m_j}$ with nonzero regular numerators and $m_j>0$ integral. Let $Q$ consist of quasi-monomial valuations with center closure containing $x$, log discrepancy $A_S(q)=q(h)=1$, and $q(f_j)\ge0$.

Suppose $w\in Q$ is invariant, centered at $x$, $w(f_j)=0$ for all $j$, and its associated graded ring is finitely generated, normal and klt. Define $Q^0$ by the same conditions at the cone vertex using the initial symbols (take ratios of initials). For $g=U/h^b$ with $U$ nonzero regular, $b$ positive integral and $w(g)=0$,
$$
 (\forall q\in Q,\ q(g)\le0)\iff(\forall q^0\in Q^0,\ q^0(\bar g)\le0).
$$

## Why it works

**PROVED.** Choose general $\lambda_j$ and positive rational $\theta_j$ of sum less than one. Replace $\sum\theta_j H$ inside $H$ by $\sum(\theta_j/m_j)\operatorname{div}(h^{m_j}+\lambda_jF_j)$. Resolving the pencils gives discrepancy $A-q(h)+\sum\theta_j(q(h)-q(F_j)/m_j)_+$ on the old skeleton. The general moving parts add no lc strata. The coefficient left on $H$ permits the perturbation $\delta(\operatorname{div}U-bH)$.

**CHECKED.** At old zero rays the new discrepancy is $-\delta q(g)$. On a fixed resolution strict inequalities persist for small $\delta$. At $w$ equality is preserved. The paper degenerates this boundary and uses inversion of adjunction (**CITED**) for the reverse direction. On the cone the pencil order on common tests is at least $m_jq^0(\bar h)$, which gives the needed *upper* bound on discrepancy. To rule out cancellation in a tied sum, multiply by factors of opposite values to make every term value zero. A nonzero initial algebraic over a field trivial on the tests has value zero, so transport supplies the upper bound and the valuation inequality supplies the lower.

## Limits

The perturbation can depend on the tested polynomial. No uniform size follows. The proof needs finite presentation, canonical compatibility of the Rees family and exact ties at $w$. I did not reprove the canonical comparison or the high-scale construction of opposite pairs.

## Tried on

- **Yang–Mills (2026-12-26), ARGUED.** No direct use. A sign on log discrepancies has no identified implication for the sign of a difference of log partition functions.
