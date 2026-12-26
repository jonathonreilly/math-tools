---
name: Bounded normalization from phase classes and a power remainder
does: Upgrade separate subpower normalizations to bounded positive factors by comparing moving edges within each phase class.
use_when: A cancellation-prone transfer sum has rational phases and defects concentrated near two receding ends.
kind: multiscale
field: Statistical mechanics and complex analysis
status: proved
checked: Codex checked the common-coordinate error estimate and exclusion of zero averages. Stability and phase classification in the full current transform were not checked.
source: 237.12 uniform analytic comparison https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Uniform-marked-polygon-estimates-and-sharp-finite-bridge-moments-September-26-2026/build/sections/uniform-nesting.tex#L181-L262 · 237.12 individual saturation https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Uniform-marked-polygon-estimates-and-sharp-finite-bridge-moments-September-26-2026/build/sections/saturation.tex#L1-L23
found: 2026-12-22
---

## Statement

**PROVED** (extracted comparison). Let \(A_m>0\), \(\log A_m=o(\log m)\), and \(A_m=\int F_m(\theta)\,d\nu\) with \(\nu\) a fixed probability. Suppose for every \(m'\ge m\) with \(m'\equiv m\bmod Q\) for fixed \(Q\), the two \(F\)'s, uniformly in \(\theta\), can be written as integrals on the same retained space plus errors \(O(e^{-cT_m})\), \(T_m\ge c'\log m\), \(c,c'>0\). Assume uniform absolute integral bounds there, and the retained integrand at \(m'\) equals the one at \(m\) times \(\exp(O((1+T_m)^2e^{-cT_m}))\), including any scalar correction. Then
\[
 A_m=a_{m\bmod Q}+O(m^{-\delta}),\qquad
 \delta>0,\quad \min_b a_b>0 .
\]
In 237.12 the normalizations are \(A_m(r)=e^{-Im^2}m^{-\sigma(r)}P_m(e^r)\), with common bulk coefficient \(I\), \(\sigma=3/8+2r^2/(3\pi^2)\), at \(0,i\pi/2\). Their ratio of unnormalized values is comparable to \(m^{1/6}\).

## Why it works

**PROVED** Multiply a holomorphic deformation by an exponential counterterm equal to one at its center. Take the circle mean to recover the unchanged center. Choose a period with real part \(T_m=2\log m/a_0+g\), \(g\) large and fixed, so \(m^2e^{-a_0 T_m}\) is fixed. Keep only particles close to either end, at most \(T_m\) of them, with the integer zero mode chosen to cancel the intervening charge. Express positions relative to their own ends. Only remote images and higher order tails change. Rational branch phases agree within finitely many residue classes.

**CHECKED** Each pair error \(O(e^{-cT_m})\) occurs at most \(T_m^2\) times. Using \(|e^z-1|\le |z|e^{|z|}\) gives a Cauchy error \(O(e^{-cT_m/2})\) after integration. Pass \(m'\) to infinity within each class. A zero average would force a power deficit there, contradicting saturation for that individual normalization.

## Limits

A mere \(o(1)\) Cauchy error permits \(A_m=1/\log m\). Saturation only of the ratio does not rule out two vanishing averages. Bounded factors leave the actual limiting constants undetermined.

## Tried on

- Yang–Mills (2026-12-22) — ARGUED, untested. On a common Wilson trajectory, try to compare the four normalized rectangular purity ratios across cutoffs after cancellation of the bulk. First check whether the retained edge integrals have an absolute bound independent of surface size and whether a central zero mode remains. Even if convergence holds, an independent estimate of the limiting constants at a fixed physical side is necessary.
