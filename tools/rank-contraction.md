---
name: Preserving a generic adjoint line under contraction
does: A generic invariant section and one-dimensional adjoint spaces propagate to a smaller base unless a global section exists.
use_when: Contracting a rational fibration might enlarge its generic section space and break induction.
kind: local-to-global
field: Birational geometry
status: proved
checked: CHECKED by Codex for the degree-zero injection, pole criterion and two-sided degree comparison
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Metric-descent-and-rank-preserving-contractions-September-26-2026/build/source/sections/contraction.tex#L13-L150 (§ on rank-preserving contraction) | https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Metric-descent-and-rank-preserving-contractions-September-26-2026/build/source/sections/contraction.tex#L518-L717 (§ on horizontal slopes and recovery of rank)
found: 2026-12-26
---

## Statement

**PROVED.** Let $X$ be smooth connected complex projective with no nonzero holomorphic $q$-forms for $q>0$. Give $L=-K_X$ a smooth semipositive metric and the natural linearization of an algebraic torus $T$. Let $X\dashrightarrow Z$ be dominant and invariant with $Z$ smooth connected projective and $\mathbb C(Z)$ relatively algebraically closed in $\mathbb C(X)$. On a smooth projective resolution $\pi:Y\to X$ of the map, with generic fiber $F$ over $Z$, set $E=K_{Y/X}$, $L'=\pi^*L$. Suppose
$$H^0(F,pL')^T\ne0,\qquad
 \dim_{\mathbb C(Z)}H^0(F,E+mL')^T=1\quad(m\in a\mathbb Z_{>0})$$
for integers $p,a>0$. Either some positive power of $L$ has a nonzero invariant section, or there is a dominant rational $Z\dashrightarrow W$ with $W$ smooth connected projective of strictly smaller dimension. The composite satisfies the same assumptions, possibly with different $p,a$.

## Why it works

**CHECKED.** Multiply by a power of the first section into a common positive multiple. This injects the degree-zero adjoints into a line, and the Jacobian supplies the other inequality.

**PROVED.** On the normal equidimensional model write the section divisor divided by $p$ as $H+f^*V$ using minimum vertical orders divided by multiplicities. Let $G$ consist of base primes where *all minimizing components* are exceptional over $X$. Small $V+\delta G$ lifts if effective because $H$ absorbs the cost on nonexceptional components. Otherwise the density and slope arguments give a nonzero movable class $\beta$ annihilating $V,G$ and effective zero-degree divisors in unbounded twists of $V$ by one fixed class. Maximize image dimension among zero-degree systems, then take Stein factorization. Multiplying systems puts every such ratio in $\mathbb C(W)$. Interpolation makes horizontal orders affine with nonnegative slope, producing a section on the larger fiber.

**CHECKED.** Spread two new adjoints by the same ample base twist. Divide by the Jacobian and normalized old section powers. Old rank one puts the results on the old base. Off $G$ a minimizing nonexceptional component detects any pole, since both divisors divided out have zero order there. Add a common multiple of $G$. The ample twist from $W$ pushes to an effective class bounded above by a multiple of the original maximal system in effective order, hence has zero $\beta$-degree as well. The ratio is therefore in $\mathbb C(W)$, restoring rank one.

## Limits

A component that minimizes the section order but carries a positive Jacobian order does not detect poles. I did not verify the global supporting-class and cotangent-slope arguments or toroidalization (**CITED** in the paper).

## Tried on

- **Yang–Mills (2026-12-26), ARGUED.** No direct use. Exact generic rank one in algebraic section spaces gives no small second singular value for a blocked transfer kernel.
