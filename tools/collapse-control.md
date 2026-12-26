---
name: Synthetic rival test for a scaling collapse
does: Tests whether normalization and response selection can make a known law look like a competing law.
use_when: An inferred critical exponent depends on a fitted amplitude and a narrow signal window.
kind: counterexample
field: Nonequilibrium statistical physics
status: tested-only
checked: Codex · Checked the rescaling and derived a local mimicry calculation. No map fit or experimental reproduction.
source: https://arxiv.org/abs/2612.39781 §§2 and 4, Fig. 2, Appendices A and D
found: 2026-12-26
---

## Statement

**ARGUED** diagnostic tested by the source. On the measured grid, with $t$ in ps and $r$ in micrometers, generate
\[
 G=\exp[-((0.2997985\,t^{0.48})^\alpha+(0.6371045\,r^{0.78})^\alpha)^{1/\alpha}/2],
 \qquad\alpha\simeq2.753.
\]
This is the paper's interpolated KPZ model. Keep $t>0$ and $0.025<G<0.20$, set $\kappa=3.364$, $X=r/\sqrt t$, $Y=-\log(\kappa G)/t$. Fit positive $a,b$ by unweighted least squares of $\log((a+bX^2)/2)$ against $\log Y$. The rival looks plausible on the selected band according to the authors. Freeze the fit and inspect $\log G_{\rm rival}-\log G$ on the entire grid, including points where the log plot is undefined, with $G_{\rm rival}=\kappa^{-1}e^{-(at+br^2)/2}$.

## Why it works

**CHECKED.** The vertical shift before taking the last logarithm is $-\log\kappa/t$. Indeed at $r=0$, $-\log G=Ct^p$ can match an affine rival $\log\kappa+at/2$ in value and slope at any $t_0>0$ by $a=2Cp t_0^{p-1}$ and $\log\kappa=C(1-p)t_0^p$. The curvature is still different when $0<p<1$.

## Limits

The calculation explains a local ambiguity. It does not prove the reported visual fit or decide the experimental universality class. Freeze both the mask rule and the measurement grid in the control.

## Tried on

- Yang–Mills (2026-12-26) — **ARGUED, open as a diagnostic.** Apply any proposed finite-range exponential fit to synthetic power-law correlations with identical cuts. A comparable fitted mass on the control kills the diagnostic. Even a successful distinction is not a uniform estimate.
