---
name: Certifying a polynomial identity by symmetric slices
does: Partial bilinear relations yield a small higher-degree linear kernel whose rational witnesses certify a nonlinear obstruction.
use_when: Some linear coordinates factor through the same vector and direct nonlinear elimination is too large.
kind: computation-to-proof
field: Fano manifolds and exact linear algebra
status: proved
checked: CHECKED by Codex using independent rational elimination and direct modular reduction at 65537, with only the minor and factorization arithmetic in Lean
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/The-Campana-Peternell-conjecture-in-dimension-six-September-25-2026/build/sections/04-characteristic-classes.tex#L274-L388 (§ on linear constraints) | https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/The-Campana-Peternell-conjecture-in-dimension-six-September-25-2026/build/sections/05-arithmetic.tex#L1-L213 (§ on the numerical constraint) | https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/The-Campana-Peternell-conjecture-in-dimension-six-September-25-2026/build/sections/06-grassmannian.tex#L74-L111 (§ on recognition)
found: 2026-12-26
---

## Statement

**PROVED, general certificate.** Let $C_1\subset I\times J$ be finite, $N$ a rational matrix on these coordinates, and $N(x_i y_j)_{C_1}=0$. For $d\ge2$ form $C_d$ by appending any multiset $a$ of $d-1$ indices in $J$ to $j$, sorting the resulting multiset and merging equal coordinates at fixed $i$. Impose $N$ on every slice $(v_{i,\{j\}\uplus a})_{C_1}$. Let $M_d$ stack those equations.

If a prime avoiding all denominators gives rank at least $|C_d|-b$, and $b$ independent rational columns killed by $M_d$ are also killed by a rational row $\ell$, then $\sum_{(i,z)\in C_d}\ell_{i,z}x_i\prod_{j\in z}y_j=0$ over any characteristic-zero field. There is no product requirement on the witnesses. Coordinates known to equal one can lower the resulting polynomial degree.

## Why it works

**CHECKED.** A nonzero modular minor survives over the rationals, so the witnesses span. Each slice of the product vector is a scalar multiple of the original solution. To save space one can glue solution bases $Z,B$ on sets $S,T$ by solving $Z_{S\cap T}a=B_{S\cap T}b$, retaining $Za$ and only the new rows of $Bb$. The resulting parametrization is injective because zero restricts to zero on both sets. Apply the modular comparison to the original stacked matrix.

**PROVED in the application.** Integration over two fibrations gives a linear system on characteristic numbers. Projection to products with one-dimensional pushforwards produces $N$. At $d=3$ three product and three sparse columns suffice. The reported row is $32v_{0,000}-20v_{0,001}+3v_{0,011}$. With $x_0=y_0=1$ this forces $(u-4)(3u-8)=0$ for $u=y_1$.

**CHECKED computationally.** I rebuilt the polynomial rows from the recurrences, eliminating unwanted coordinates first over $\mathbb Q$. The 1,785 by 581 matrix had rank 516 and gave 69 independent projected constraints. Direct streaming elimination modulo 65,537 gave ranks 977 of 1,140 and 6,814 of 6,820 at levels two and three. All six witnesses passed rational substitution. The [Lean file](../work/Checks.lean) checks the scaled block determinants and polynomial factorization. The [elimination log](../work/sixfold.log) records the separate rank check. The six-row minor factors as $(-8/15)\cdot6=-16/5$. This differs from the paper's slice-merging implementation at 10,007.

## Limits

A modular nullity alone gives no desired rational identity. Failure at one degree is inconclusive. No formal rank proof or verification of the geometric hypotheses here.

## Tried on

- **Yang–Mills (2026-12-26), ARGUED, untested.** Try exact loop relations for a single finite boundary truncation with known products on disjoint replicas. Test whether the target survives projection after allowing every omitted representation independently. If so the relaxation cannot prove it at that degree. No uniform closure supplied.
- **Campana–Peternell in higher dimensions (2026-12-26), ARGUED, open here.** Look for fiber degrees with one-dimensional pushforward before enlarging the intersection matrix.
