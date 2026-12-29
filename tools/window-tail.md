---
name: From flat annuli to one limiting amplitude
does: Combine compactness on fixed scale windows with one comparison to the entire remaining tail, avoiding infinite multiplication of errors.
use_when: All blow-ups have constant amplitude but the constant may depend on the subsequence.
kind: multiscale
field: Nonlocal elliptic equations
status: proved
checked: CHECKED by the reader, order of limits and a slowly drifting counterexample.
source: https://arxiv.org/pdf/2612.40283 §5, Proposition 5.5, Lemma 5.6 and Theorem 1.4, pp. 48–52
found: 2026-12-26
---

## Statement

**PROVED** (abstracted). Let $f$ be bounded between fixed positive constants near zero on punctured Euclidean space. Suppose the ratio of its supremum to infimum on each $a\rho\le|x|\le b\rho$, $0<a<b<\infty$, tends to one as $\rho\downarrow0$. For every sufficiently small fixed $\theta>0$ assume for all sufficiently small $\rho$ that
\[
\sup_{0<|x|<\theta\rho} f\le\frac{\sup_W f}{1-\eta(\theta)},\qquad
\inf_{0<|x|<\theta\rho} f\ge\frac{\inf_W f}{1+\eta(\theta)},\qquad
W=\{\theta\rho/2\le |x|\le2\rho\}
\]
where $0\le\eta(\theta)<1$ tends to zero. Then $f$ has a single positive limit. Invert radii for infinity.

## Why it works

**CHECKED** Divide the bounds and take $\rho\downarrow0$ at fixed $\theta$. The ratio of upper and lower limits is at most $(1+\eta)/(1-\eta)$. Only now send $\theta$ to zero. No summability is needed.

**PROVED** In the paper compactness and homogeneous rigidity flatten normalized solutions on every fixed annulus. Two perturbations of a pure power with a second power give oppositely signed operator errors that dominate the cost of gluing in the exterior values. The perturbation depends on the desired window ratio.

## Limits

**CHECKED** $f(x)=2+\sin(\log\log(1/|x|))$ near zero has flat fixed annuli by the mean value theorem but no limit. A comparison just to the next annulus loses the conclusion. I did not check the full two-power barrier estimates.

## Tried on

- **ARGUED** Yang–Mills (2026-12-26) — Apply to a positive normalized sequence of pressure defects on a common trajectory only if one can compare a finite window to all later cutoffs. The drifting example kills adjacent-ratio control. Even convergence needs a separate test against $1/100$. Open.
