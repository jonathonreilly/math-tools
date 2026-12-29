---
name: Bounding monomial pushforward densities at simultaneous degenerations
does: A positive logarithmic exponent margin on every source coordinate controls density uniformly over translated fibers.
use_when: Separate estimates near each generic face do not cover corners of a discriminant.
kind: bound
field: Complex geometry and analysis
status: proved
checked: CHECKED by Codex by integrating over translated planes and the product-map example
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Metric-descent-and-rank-preserving-contractions-September-26-2026/build/source/sections/contraction.tex#L181-L319 (§ on toroidal densities) | https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Integrable-metrics-and-effectivity-with-controlled-boundary-September-26-2026/build/source/sections/smooth-coarea.tex#L149-L201 (§ on the smooth coarea estimate)
found: 2026-12-26
---

## Statement

**PROVED, local form.** Work on finitely many relatively compact complex monomial charts, off the coordinate divisors. Cut arguments into bounded sectors. Assume a fixed full-row-rank integer matrix on the log coordinates, with unit coordinates bounded away from zero and infinity. Write $b_{ij}\ge0$ for orders of vanishing target coordinates $y_i$ along vanishing source coordinates $x_j$. Suppose the input density in ordinary volume is at most $C\prod |x_j|^{2(a_j-1)}$, $a_j>0$. If $a_j\ge\sum_i c_i b_{ij}$ for every $j$, then for every $\eta>0$ the pushforward density in ordinary volume satisfies
$$\rho(y)\le C_\eta\prod_i|y_i|^{-2(1-c_i+\eta)}.$$
At a generic power chart $y_1=x_1^b$ with other base coordinates unchanged, two-sided comparable density and a fixed patch of free variables give the matching lower exponent with $c_1=a_1/b$ and $\eta=0$.

## Why it works

**CHECKED.** In logarithms the Jacobians replace $a_j-1$ by $a_j$ and add the analogous factor on the base. After weighting the output the remaining exponents are $2(a_j-\sum_i(c_i-\eta)b_{ij})>0$. Integrate a bound $C e^{-\delta\|u\|}$ on the affine fiber $v+\ker A$. Choosing $v$ orthogonal to the kernel bounds this integral by its value at translation zero. The factor includes the inverse coarea Jacobian and a kernel integral of order $\delta^{-\dim_{\mathbb R}\ker A}$. For $y=x_1x_2$ on unit discs with planar Lebesgue densities, direct integration gives $2\pi\log(1/|y|)$, so taking $\eta=0$ can fail even when $c_1=1$.

**PROVED.** In the toroidal application a single effective logarithmic Jacobian divisor pulls back to give the joint inequalities on new rays as well. Formal units can be made analytic by solving the logarithmic linear system with a right inverse and correcting the first jets in its kernel.

## Limits

Chart count, angles, Jacobian and decay margin all matter. For a general smooth projective surjection the companion instead gives some $L^{1+\eta}$ control by integrating the inverse real coarea Jacobian to power $\eta$ upstairs and using bounded regular fiber volumes. Neither argument makes $\eta$ uniform across maps. I did not verify the global choice of models.

## Tried on

- **Yang–Mills (2026-12-26), ARGUED, untested.** Test a block map at simultaneous commuting-holonomy degeneracies. A chart with zero exponent margin in a growing kernel dimension defeats a direct uniform bound. Even success would need a comparison that cancels extensive costs. No Wilson charts supplied.
