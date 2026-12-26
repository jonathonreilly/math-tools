---
name: Endpoint-normalized bridge scores
does: Splits a likelihood derivative into compensated terms from opposite ends and products of lower orders.
use_when: Naive absolute derivatives of long reversible histories grow like powers of the duration.
kind: comparison
field: Markov paths and universality
status: proved
checked: Codex checked reversal, coefficients at orders one and two and the order of conditioning by hand.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Universality-of-critical-quench-autocorrelations-in-the-Sherrington-Kirkpatrick-model-October-5-2026/main.pdf §8, raw reversal, last ring and midpoint identity, applied in §9
found: 2026-12-22
---

## Statement

**PROVED** for heat-bath marked paths. **CHECKED** the following exact form. On a finite state space take reversible path laws at base and parameter $u$ with common support and analytic likelihoods near zero. Assume unnormalized reversible masses change by $1+u q(x)>0$, and at fixed start path likelihoods $L^\to_I$ multiply on adjacent segments. Reversal includes all marks. Assume bridge expectations allow coefficient extraction, and base interiors of the two halves are independent given endpoints $x,y$ and midpoint $z$. Define
\[
 R_I(u)=E^{x,y}_0[L^\to_I(u)/(1+u q(y))].
\]
With the second half read backwards and base midpoint law $\pi^{x,y}$,
\[
 R_I(u)=E_{\pi^{x,y}}\big[(1+u q(z))R_-(u)R_+(u)\big].
\]
The same holds for fixed interior weights preserving this disintegration and reversal, using the corresponding base expectations. For $\ell\ge2$, if $R_{\pm,a}$ are coefficients and $c_{\pm,\ell}$ the raw conditional likelihood coefficients, the coefficient inside this expectation equals
\[
 c_{-,\ell}+c_{+,\ell}
 +\sum_{a+b=\ell,\ a,b\ge1}R_{-,a}R_{+,b}
 +q(z)\sum_{a+b=\ell-1,\ a,b\ge1}R_{-,a}R_{+,b}.
\]

## Why it works

**CHECKED.** Divide the perturbed path detailed balance identity by the base version. This gives $L^\to/(1+u q(y))=L^\leftarrow/(1+u q(x))$. At the shared endpoint precisely one linear factor remains. At order one the raw sum needs a subtraction of $q(z)$, while at order two only the product of normalized first coefficients supplements the raw sum.

**PROVED** use. Integrate the midpoint out of each raw linear contribution before taking norms. For marked point intensities $r$ changed to $rb$, the last ring of order $h$ has a mark coefficient $\gamma_h$ centered under $r$. Predictable compensation replaces its sum by the integral of the earlier coefficient times $\sum r(b-1)\gamma_h$. For large $b$ charge total mass to $(\sqrt b-1)^2$, reserving a square estimate for $b\le2$. Average over the other endpoint of the interaction to turn squared integrals into time-overlap kernels.

## Limits

Future tests must enter through the changed law, or be predictable. Conditioning prematurely on a future midpoint changes the compensator. Nonlinear changes of reversible mass yield extra midpoint coefficients. I did not check the full history truncation, derivatives of the truncation weights or tightness transfer.

## Tried on

- **ARGUED · Yang–Mills (2026-12-22) · open as a comparison device.** Expand a single local factor as $1+u q$ before gluing two transfer slabs. Test whether the change of the ground-state normalization introduces a second-order boundary coefficient. It generally can. Work with unnormalized kernels and track boundary factors explicitly. A leftover cost per seam plaquette invalidates a fixed-size bound.
