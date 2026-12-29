---
name: Absolute work from an amplitude-factored energy derivative
does: Convert a uniform paired-column expansion into a leading absolute switching cost without dividing errors by a small pulse.
use_when: A drive switches off flatly at its ends and final energy misses backflow.
kind: bound
field: Quantum field theory
status: proved
checked: CHECKED by Codex (reconstructing the distributional cancellation and integrating the low-frequency error).
source: https://hexagonmath.org/2612.07467v1 §§4–7, (8), (12)–(15) and leading coefficient
found: 2026-12-27
---

## Statement

PROVED (abstracted stop-time step). Let $f\in C^1[0,1]$ vanish at both ends and be positive inside. Suppose the continuous charge $\kappa(0)=0$ and free energy $\mathcal E$ satisfy
$(\mathcal E+f\kappa)'=f'\kappa$, $\mathcal E'=f\mathcal J$ distributionally. Set $T=d/8,\ \mu=mT$, $m>0$ fixed. Assume
$$\mathcal J(s)=\frac1{4\pi}\int_\mathbb R \frac{b(s,k)}{\sqrt{k^2+\mu^2}}\,dk,$$
where for $0<\mu\le1/2$, uniformly in $s$, the measurable real integrand numerator is $a(s)+O((k^2+\mu^2)^{1/4})$ on $|k|\le1/2$, $a$ bounded and independent of $d$, and $\int_{|k|>1/2}|b(s,k)|/|k|\,dk=O(1)$. Then
$$
T^{-1}\int_0^1|f'\kappa|\,ds=
\frac{4}{\pi d}\log(1/(md))\int_0^1\left|f'(s)\int_0^s a(u)\,du\right|ds+O(d^{-1}).
$$

## Why it works

CHECKED. Divide $f(\kappa'+\mathcal J)=0$ only on compact interior intervals. Continuity determines the primitive from the left endpoint. The integrated error is bounded by a multiple of $\int_0^{1/2} k^{-1/2}dk$, and the constant term integrates to $2a\,\mathrm{arsinh}(1/(2\mu))$. Taking absolute values after integration loses at most the uniform remainder times $\|f'\|_1$. In the source $b$ pairs an energy column with a commutator. The transport correction cancels the linear dispersion term at high frequency. At low frequency skewness and Plancherel reduce the coefficient to the two spatial transitions.

## Limits

No lower bound follows if the primitive vanishes on the switching region. An uncontrolled additive residual in $\mathcal E'$ could blow up upon division. The field evolution, removal of cutoffs and nonzero endpoint estimate were not independently checked.

## Tried on

- Yang–Mills (2026-12-27). ARGUED, no direct use. An interpolation of torus couplings would need an exact factor and a uniform estimate for the paired difference. Two separate extensive energy bounds already fail this test.
