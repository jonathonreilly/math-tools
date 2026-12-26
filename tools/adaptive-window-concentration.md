---
name: Shift averaging for adaptively ordered spatial tests
does: Converts conditional one-test bounds into Gaussian concentration of a spatial integral without conditioning on the visit order.
use_when: Each spatial test ends before a sufficiently distant test can start.
kind: concentration
field: Stochastic geometry
status: proved
checked: Codex checked adaptive enumeration, shift normalization and the two-variable recurrence by hand.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/An-explicit-exact-Hausdorff-gauge-for-SLE-September-26-2026/An-explicit-exact-Hausdorff-gauge-for-SLE-September-26-2026.pdf §4, disjoint-window lemma and the case above four
found: 2026-12-22
---

## Statement

**PROVED.** Let $D\subset B(0,1)$ be planar Borel, $0<r\le R\le1/3$. A continuous adapted path starts each test $z\in D$ at a stopping time $\sigma_z$ at distance $r$ from $z$ and stays inside $B(z,R)$ until a stopping time $\tau_z\ge\sigma_z$. Allow infinite times. The output $0\le Y_z\le K$ is known at $\tau_z$, zero if it never ends. A bounded nonnegative upper mean $m_z$ is known at $\sigma_z$ with $E[Y_z\mid\mathcal F_{\sigma_z}]\le m_z$ at finite starts. Both are jointly measurable and vanish when $\sigma_z=\infty$. Then for $K,b>0$,
\[
 P\left\{\int_D(Y_z-m_z)\,dA(z)>b\right\}\le
 \exp[-c b^2/(K^2R^2)]
\]
with absolute $c>0$. This also holds conditional on any initial information preserving the hypotheses.

## Why it works

**CHECKED.** Fix a translate of the grid of step $a=3R$. Its $O(a^{-2})$ possible tests cannot overlap in time, by the triangle inequality. Wait for the minimum remaining start and select its index then. Apply conditional Hoeffding to the output, with exponent $\lambda a^2$, charging at most $K^2\lambda^2a^4/8$ in log moment. Iterate and pad absent tests with zeros. An infinite running test has nonpositive increment and prevents subsequent starts. Average $a^2\sum(Y_z-m_z)$ over a uniform grid shift to get the spatial integral exactly. Jensen on the exponential gives the claimed scale. Conditioning on the final permutation would not justify the one-test inequalities.

**PROVED** use above $\kappa=4$. Test the next approach, its normalized density and escape alive separately. With density total $S_j$ and scaled hit area $A_j$ this gives
$S_{j+1}\le S_j+\alpha_j A_j+e_j$ and $A_{j+1}\le C S_j+\alpha_j A_j+e_j$. For summable nonnegative errors with $\alpha_j\le1/2$, $\Lambda\ge\max(1,2C)$, the maximum of $S_j,A_j/\Lambda$ stays below $(\max(S_0,A_0/\Lambda)+\sum e_j)\exp(\Lambda\sum\alpha_j)$. Enlarging the window by $q^{-\epsilon j}$ at the $j$th refinement, $0<q<1$, yields summable escape coefficients while retaining concentration when $\epsilon<1-p$ for $p=1-\kappa/8$.

## Limits

A deterministic output bound and a conditional mean at the actual start are essential. Spatial separation alone does not give temporal exclusion. I did not verify all the swallowing and rough-boundary estimates furnishing the escape probability.

## Tried on

- **ARGUED · Yang–Mills (2026-12-22) · untested.** Expose separated blocks sequentially with a predictable exploration rule. Check the one-block conditional excess under histories including a winding flux. A large bias forced by earlier blocks cannot be subtracted using an ordinary unconditional mean. Concentration by itself leaves the mean of the pressure difference open.
