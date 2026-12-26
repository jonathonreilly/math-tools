---
name: Independent refresh clocks for a conditional flow
does: A conditional-centering identity realizes a change of law by random edits on independently marked blocks.
use_when: A flow averages local terms and the observable is insensitive to edits away from pivotal blocks.
kind: comparison
field: Statistical mechanics
status: proved
checked: CHECKED by Codex — weak generator identity, edit probabilities and residual cost by duality, without the Ising trajectory construction.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/SLE3-universality-for-weak-finite-range-Ising-interactions-September-23-2026/build/sections/04-scale-flow.tex#L27-L98 §4, reverse generator | https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/SLE3-universality-for-weak-finite-range-Ising-interactions-September-23-2026/build/sections/04-scale-flow.tex#L790-L854 §4, marked squares | https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/SLE3-universality-for-weak-finite-range-Ising-interactions-September-23-2026/build/sections/05-bulk-stability.tex#L764-L830 §5, counting
found: 2026-12-22
---

## Statement

**PROVED.** Let \(\mu_t\), \(0\le t\le1\), be differentiable positive laws on a finite product space, \(P_{t,x}\) conditioning on the exterior of block \(I_x\). For a finite family of fixed functions \(|f_x|\le a\), \(c\ge0\), suppose
\[
 \dot\mu_t=\mu_t c\sum_x(P_{t,x}f_x-f_x).
\]
Start at \(\mu_1\). At time \(s\) use \(t=1-s\) and independent Poisson clocks of rate \(2ac\) per block. On a ring redraw its interior from the \(\mu_t\) conditional law times
\(1+(f_x-P_{t,x}f_x)/(2a)\), evaluated at the proposed configuration. This ends at \(\mu_0\). For \(a=0\) do nothing. The set of blocks ever rung consists of independent marks of probability \(1-e^{-2ac}\), independent of the start.

## Why it works

**CHECKED.** The new factor is between zero and two and has conditional mean one. For a test \(g\), integrating the generator against \(\mu_t\) gives \(c\sum_x E_t[\operatorname{Cov}_t(g,f_x\mid I_x^c)]\), exactly the negative derivative. Uniqueness of the finite forward equation suffices. If a signed error \(R_t\) of mass zero is added to the derivative, variation of constants and contraction of Markov kernels cost at most \(\int_0^1\frac12\sum|R_t|\,dt\) in endpoint TV (integrable error, absolutely continuous path).

**PROVED.** In the planar application \(c=s_k^{-2}\), \(a_k\lesssim\epsilon 2^{-k}\). Comparing tests against *all* possible edits in the marks avoids a dependence assumption on the replacement spins. A pivotal square of relative width \(b\le u\le v\le1\) costs a location factor \(uv/b^2\). Multiplying a passage bound \((b/u)^{p_4}(u/v)^{p_h}v^{p_1}\) leaves positive powers precisely for \(p_4>2,p_h>1,p_1>0\).

## Limits

**CHECKED.** The marks are independent, the output spins need not be. Adding a scalar to the log density changes no refresh. A normalized flow cannot recover that scalar.

## Tried on

- **ARGUED · SU(2) (2026-12-22), secondary only.** Couple blocked laws to bound changes in a bounded winding test. Kill the pressure application immediately if the flow omits scalar prefactors. Multiplying the box weight by \(e^b\) leaves every refresh unchanged and shifts the doubling defect by \(15b\) when the same constant is used on both boxes.
