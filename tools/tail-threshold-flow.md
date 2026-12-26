---
name: Threshold closure by a rescaled survival argument
does: Update a three-parameter exceedance law exactly and compute its uniform distance to the limiting tail.
use_when: A bulk correction must survive rethresholding with the same tail shape.
kind: comparison
field: Extreme value statistics
status: proved
checked: Codex by hand, survival ratio, uniform expansion and maximizer
source: https://arxiv.org/pdf/2612.40688v1, Prop. 5, pp. 7 and 31, eqs. (19)–(20)
found: 2026-12-26
---

## Statement

PROVED. For σ,κ>0 and γ real put v(y)=(1+γy/σ)^(−1/γ) for y≥0 inside the support, with exponential limit at γ=0 and zero past −σ/γ when γ<0. Give Y survival tanh(κv(y)/2)/tanh(κ/2). For u≥0 with v(u)>0 the excess Y−u conditional on Y>u has the same form with σ′=σ+γu, κ′=κv(u) and unchanged γ. Its Kolmogorov distance from the generalized Pareto law with scale σ′ and shape γ is
$$\frac{(\kappa')^2}{18\sqrt3}+O((\kappa')^4)\qquad(\kappa'\to0).$$

## Why it works

CHECKED. Write v(u+y)=v(u)w(y) with w the updated Pareto survival. Dividing survivals cancels the old denominator. For k=κ′ the residual relative to w in absolute survival units is k²w(1−w²)/12+O(k⁴), uniformly on [0,1] since tanh(x)/x extends smoothly and is bounded away from zero near zero. The cubic peaks at w=1/√3. ARGUED extension. The exact update works for any strictly increasing continuous generator f with f(0)=0 in f(κv)/f(κ). The rate depends on its first nonlinear term.

## Limits

A freely chosen empirical tail need not have this closure. The expansion concerns a fixed conditional model. No regression fit, uncertainty estimate or simulation was reproduced.

## Tried on

- Yang–Mills (2026-12-26). ARGUED. No use seen. A threshold on a random variable differs from a change of lattice size. Even an exact scalar fit would leave spectral multiplicities uncontrolled. Untested.
