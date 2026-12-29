---
name: Finite Taylor extraction after singular normalization
does: A bound on one complex open set gives polynomial limits on every bounded box and unimodular recentering limits.
use_when: Anisotropic scalings shrink by powers and the left and right normalizers have bounded pole orders.
kind: multiscale
field: Subanalytic geometry and holomorphic limits
status: proved
checked: CHECKED by Codex for the degree cutoff, determinant quotient and a failure at exceptional centers.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Semialgebraic-universal-covers-of-normal-projective-varieties-September-24-2026/build/sections/windows.tex#L371-L481 (§4, finite Taylor extraction and Siegel normalization)
found: 2026-12-26
---

## Statement

**PROVED.** Work locally in real centers \(x\). After one substitution \(t=v^q\), suppose \(R_t=v^a A(v,x)\), \(a>0\) integral, \(A\) jointly analytic, and the matrices \(L_t,M_t,B_t\) have joint Laurent expansions with finite principal parts and analytic coefficients (convergent on a common neighbourhood after clearing poles). Let \(c\ge0\) bound the sum of pole orders of the two multipliers. For a fixed holomorphic \(f\) near the centers, if
\[
 L_tf(x+R_tz)M_t-B_t
\]
is locally bounded as \(t\downarrow0\) on one nonempty complex open set of \(z\), it converges on all bounded boxes with every \(z\)-derivative to a polynomial of degree at most \(\lfloor c/a\rfloor\). Apply at each center where boundedness holds. On an open set of such centers convergence is locally analytic in the centers.

If \(R_t\) is square invertible and its inverse likewise has finite pole order, boundedness of \(R_t(x)^{-1}R_t(x+R_t(x)u)\) on real bounded boxes gives a polynomial limit with determinant one at generic centers and hence a polynomial inverse.

## Why it works

**CHECKED.** Taylor-expand through \(m=\lfloor c/a\rfloor\). On each bounded box the multiplied remainder is \(O(v^{a(m+1)-c})\). A first surviving negative Laurent coefficient would be a polynomial nonzero somewhere on the test open set. The same argument works on a real open box by polynomial uniqueness. The constant Laurent coefficient remains. Cauchy estimates on larger boxes give derivative convergence. For the ratio, expand the analytic factor of the second \(R_t\). Where \(\det R_t=v^k(d(x)+O(v))\) with \(d(x)\ne0\) and locally constant leading order, moving \(x\) by \(o(1)\) leaves the leading determinant ratio one.

**PROVED.** For a symmetric holomorphic matrix with positive imaginary part on the rescaled domains, subtract its real part at an interior seed and conjugate by the inverse square root of the seed imaginary part. The Cayley transform is bounded and zero at the seed, giving the local bound on the connected interior limit. Apply extraction. Scalar testing and the harmonic minimum principle retain strict positivity there.

## Limits

**CHECKED.** Take \(R_t(x)=\operatorname{diag}(t,t(x_1^2+t^2))\). At \(x=0\) the recentering ratio has determinant \(1+u_1^2\). The inverse has a pole of finite order at each fixed real center but no joint Laurent expansion there. I did not verify the generic preparation of inverse square roots in the full induction.

## Tried on

- **ARGUED · Yang–Mills (2026-12-26).** No direct use. A bare-coupling expansion with exponential scales or logarithms is outside these hypotheses. Test for a common finite pole order before any transfer.
- **ARGUED · Boundary scaling (2026-12-26).** Use when period matrices degenerate at different rates. Failure of common ramification blocks the argument. Untested elsewhere.
