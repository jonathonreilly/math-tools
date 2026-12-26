---
name: Centered phase blocks with quadratic affinity loss
does: Predict a hidden tag accurately while spending arbitrarily little square-root affinity of the mixed law.
use_when: The observation can be designed conditionally on the tag and the current mixture is known.
kind: comparison
field: Ergodic theory and probability
status: proved
checked: Author of this entry checked the second moment, tag variance and cancellation of cross terms by hand.
source: §4 centering https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/A-smooth-three-torus-diffeomorphism-with-simple-Lebesgue-spectrum-September-23-2026/build/sections/04-blocks.tex#L121-L149 | §4 second moment and predictor https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/A-smooth-three-torus-diffeomorphism-with-simple-Lebesgue-spectrum-September-23-2026/build/sections/04-blocks.tex#L290-L435 | §4 iteration https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/A-smooth-three-torus-diffeomorphism-with-simple-Lebesgue-spectrum-September-23-2026/build/sections/04-blocks.tex#L442-L510
found: 2026-12-22
---

## Statement

**PROVED, product-phase step.** Let \(t_r\) be a finite probability vector, \(|b_r|\le1\) complex tags, \(\beta=\sum t_r b_r\), \(|q|\le2\), \(a_r=b_r-q\). Let \(0<\delta\le1/100\), \(n\ge1\) integer, \(\lambda>0,\ \delta/2\le n\lambda^2\le\delta\). Against independent uniform unit phases \(Z_j\), define
\[
 H_r=\prod_{j=1}^n(1+2\lambda\operatorname{Re}(a_r\bar Z_j)),\quad
 R=\sum t_r H_r,\qquad D=q+(n\lambda)^{-1}\sum Z_j.
\]
These are probability densities \(H_r,R\). Under \(H_r\), \(D\) is unbiased for \(b_r\) with mean square error at most \(2/\delta\). Under the reference law,
\[
 1-\mathbb E\sqrt R\le\mathbb E(R-1)^2
 \le2\delta|\beta-q|^2+162e^{18\delta}\delta^2 .
\]

## Why it works

**CHECKED.** Each factor is at least \(1-6\lambda>0\). Its first moment of \(Z\) is \(\lambda a_r\), so the variance of \(D\) is \((1-\lambda^2|a_r|^2)/(n\lambda^2)\). Integrating two products gives \((1+2\lambda^2\operatorname{Re}(a_r\bar a_s))^n\). The linear term after mixing is \(2n\lambda^2|\beta-q|^2\). The rest is bounded by \((18\delta)^2e^{18\delta}/2\). For affinity use \(2(1-\mathbb E\sqrt R)=\mathbb E(\sqrt R-1)^2\le\mathbb E(R-1)^2\).

**CHECKED.** For repeated conditional experiments choose \(q\) equal to the current posterior mean and keep it fixed within a block. Given the tag and previous observations each new estimation error has mean zero. Averaging \(K\) blocks costs at most \(2/(K\delta)\) in mean square. Integrating the conditional affinity against the square root of the previous likelihood loses at most \(162e^{18\delta}K\delta^2\) in total. For example \(K=\lceil\delta^{-3/2}\rceil\) makes both errors vanish.

**PROVED.** The paper implements the product tests by rapidly separated Fourier frequencies. Only finitely many Laurent polynomial integrals must be matched. A polynomial lower bound for the square root makes this possible.

## Limits

**ARGUED.** A nearly unchanged mixture can hide almost complete tag recovery. This construction requires control of the experiment. It gives no information bound for a fixed channel in reverse. The dynamical realization and smooth diagonal limit were not independently certified.

## Tried on

- ARGUED · Yang–Mills (2026-12-22) — Worked as a warning. A Wilson estimate controlling only a mixed endpoint law cannot by itself rule out a hidden pairing signal. Test the two tags \(+1,-1\) with equal prior and one phase. The mixture is exactly uniform, yet the first moment conditional on the sign is nonzero. A genuine upper bound must control the conditional experiment.
