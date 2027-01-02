---
name: Tail transfer through a Gaussian endpoint
does: Convert conditional scaling limits at rare Gaussian endpoints into an unconditional tail equivalent with its constant.
use_when: A random conditional variance grows like exp(x²/2) divided by the endpoint magnitude.
kind: concentration
field: Probability and diffusion models
status: proved
checked: Assistant verified the change of variable, truncation and factor of two
source: https://arxiv.org/pdf/2612.36970 Appendix E, Thm E.1, especially (65)–(67) p. 36
found: 2026-12-29
---

## Statement

PROVED (argument extracted from the scalar example). Let \(X\) be standard normal and \(S\ge0\). Use a measurable conditional law given \(|X|=x\), \(x\ge0\). For \(x\ge1\) write \(C_x=xe^{-x^2/2}S\) under that law. Suppose \(C_x\Rightarrow C\) as \(x\to\infty\), \(0<EC<\infty\), and for some \(\theta>1\) the conditional \(\theta\)-moments of \(C_x\) for \(x\ge1\) and of \(S\) for \(x\le1\) are uniformly bounded. Then
\[
 \Pr(S>s)\sim \frac{EC}{\sqrt{2\pi}\,s\log s}.
\]
PROVED in the paper's scalar Gaussian limit with \(EC=2\sqrt{2\pi}\). CITED there, Breiman's lemma gives \(\Pr(|N|\sqrt S>u)\sim 1/(u^2\log u)\) in this example for independent standard normal \(N\).

## Why it works

CHECKED. Fix \(0<\epsilon<1\) and \(R=(1-\epsilon)\sqrt{2\log s}\). Below \(R\), Markov and the Gaussian density give \(O((1+R)s^{-\theta}e^{(\theta-1)R^2/2})=o(1/(s\log s))\). Above \(R\) substitute \(c=sxe^{-x^2/2}\). The density of \(|X|\) times \(dx\) is \(-2dc/(\sqrt{2\pi}s(x^2-1))\). For fixed \(c>0\), \(x^2\sim2\log s\). The scaled integrand is dominated by a constant times \(\min(1,c^{-\theta})\) and converges at continuity points to the limiting survival function times \(1/\sqrt{2\pi}\). Integrate to get the mean.

## Limits

ARGUED. Conditional weak convergence alone can miss rare large values. The moment estimate in (62) controls a whole rescaled time interval. I did not check the full bridge construction, Gaussian integral (63) or iterated-logarithm theorem.

## Tried on

- Yang–Mills (2026-12-29) — ARGUED, untested. For a proposed Gaussian approximation of a rare boundary amplitude, check normalized conditional moments in the far tail first. A diverging moment bound defeats this transfer. There is no identified Gaussian endpoint in the Wilson problem.
