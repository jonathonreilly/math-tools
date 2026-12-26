---
name: Tail transport with a freshly chosen logarithmic test
does: Small error in a weighted antiholomorphic derivative transports a small tail through a bounded parameter interval without differentiating the approximants.
use_when: The law moves, the test can be constructed separately at each parameter, and only one sign of its second derivative is controlled.
kind: comparison
field: Complex Monge–Ampère equations
status: proved
checked: CHECKED by Codex for the scalar differential identity, error weights, sign and parameter integration.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Conditional-good-minimal-models-for-compact-Kahler-fourfolds-October-6-2026/build/sections/minimal_metric.tex#L354-L408 (Transport form and energy) and https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Conditional-good-minimal-models-for-compact-Kahler-fourfolds-October-6-2026/build/sections/minimal_metric.tex#L530-L633 (Residual solution and extension) and https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Conditional-good-minimal-models-for-compact-Kahler-fourfolds-October-6-2026/build/sections/minimal_metric.tex#L634-L742 (Nonholomorphic logarithm and one-sided transport)
found: 2026-12-26
---

## Statement

**PROVED step with its estimates isolated.** On a compact complex \(n\)-manifold, \(n\ge1\), take smooth families of Kähler forms \(T\), probabilities \(\rho=T^n/V\) with \(V=\int T^n\), real functions \(H,h\), and a parameter \(c\in[0,C_0]\) of fixed finite range. Use \(dd^c=i\partial\bar\partial\). Assume
\[
 \partial_c H=-h,\quad h+C_*>0,\quad
 \partial_c\rho=-dd^c G,\qquad G=(h+C_*)nT^{n-1}/V
\]
for a fixed \(C_*>0\). For an approximation sequence let every bound below be uniform in \(c\), and allow the geometry to vary between members. Fix a smooth nondecreasing cutoff \(\chi\) from 0 to 1 on \([R,R+1]\), constant outside. Assume initial \(\rho(H>R)=o(1)\) and throughout \(\rho(R\le H\le R+1)=o(1)\).

For each \(c\) take a smooth Hermitian holomorphic line with local squared-norm weight \(e^{-d}\), a smooth section \(s\) of norm at most one, a \(W^{1,2}\) section \(w\), and a positive smooth weight \(W\) satisfying \(h+C_*\le C W\). Write \(\dot\rho=\partial_c\rho\), \(l=\dot\rho/\rho\), and use the indicated line metric and \(T\) for all norms. Require
\[
\begin{aligned}
 \int (|\partial h|^2+l^2)W^{-1}\rho &= O(1),\\
 \int \big(|w-s\chi(H)|^2+|\bar\partial w|^2\big)W\rho&=o(1),\\
 \int(h+C_*)|\operatorname{tr}_T dd^c d|\rho
       +\int(1-|s|^2)|\dot\rho|&=o(1).
\end{aligned}
\]
Then \(\rho(H>R+1)=o(1)\) at \(C_0\). No parameter regularity of the witnesses is required.

## Why it works

**PROVED.** For \(z=1+|w|^2\), \(A=\langle\bar\partial w,w\rangle/z\) with the pairing linear in the first argument, in a normal frame one has
\[
 dd^c\log z=i\partial A-i\bar\partial\bar A
 -\frac{|w|^2}{z}dd^c d+
 \frac{i}{z^2}\big(\partial w\wedge\bar\partial\bar w-
 \partial\bar w\wedge\bar\partial w\big).
\]
Pair with positive \(G\). Discard the positive square. The negative one and the curvature cost are small by hypothesis. Integrate the two exact terms by parts. Only \(h\) is differentiated spatially because \(T\) is closed. Their cost is bounded by a dimensional constant times
\((\int|\bar\partial w|^2W\rho\int|\partial h|^2W^{-1}\rho)^{1/2}\).
Smooth approximation works since the radial logarithm has bounded first and second derivatives. Thus \(\int\log z\,\dot\rho\le o(1)\).

**CHECKED.** The radial logarithm is 1-Lipschitz. Cauchy–Schwarz with the \(l^2\) bound permits replacing \(w\) by \(s\chi(H)\), then the last hypothesis permits discarding \(|s|^2\). Divide by \(\log 2\). For \(\eta=\log(1+\chi^2)/\log 2\), differentiating \(\int\eta(H)\rho\) now adds only \(-\int h\eta'(H)\rho\), bounded above by \(C_*\|\eta'\|_\infty\) times the shell mass. Integrate the upper bound from the small initial value.

## Limits

**CHECKED.** In a flat unit frame a holomorphic coordinate \(w=z_1\) gives a positive last square. For \(w=\bar z_1\), the exact terms contribute twice the positive square, offsetting the negative one. Dropping the exact terms without the energy bound would change the result. A diverging parameter range needs integrated errors. I did not verify the complete-metric Bochner construction of \(w\). The paper feeds the resulting tail into [same-set cancellation](same-set-capacity.md).

## Tried on

- **ARGUED · Yang–Mills (2026-12-26).** Test the freedom to choose a different witness at each coupling on a fixed physical interval. A discrete covariance version and an explicit inverse-cost failure appear in [the test note](../work/openai/b38/Swap-test.md). Open for Wilson data. A bound using an unproved uniform inverse for the whole dynamics would import a new mixing problem.
- **ARGUED · Kähler nonvanishing (2026-12-26).** Try when an adjoint estimate has only a small residual derivative. Check the absolute curvature cost first. Vanishing of the signed intersection number alone does not imply it.
