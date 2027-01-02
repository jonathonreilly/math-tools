---
name: Reverse regression for partially identified logit noise
does: Parameterize every latent scale and noise pair compatible with a variance and an approximate calibration slope.
use_when: A noisy predictor may also have an unknown multiplicative distortion.
kind: counterexample
field: Statistical learning
status: conditional
checked: CHECKED the parametrization, converse and minimum by hand under the assumed link.
source: https://arxiv.org/pdf/2612.36237v1#page=8 PDF pp. 8–10, Section on limits of identification, proposition on the identified set
found: 2026-12-28
---

## Statement

**PROVED under an approximation.** Let $X$ be Gaussian with variance $s^2>0$ and let $Y=\alpha X+\delta+\epsilon$ with $\alpha>0$, arbitrary constant $\delta$ and independent centered Gaussian noise of variance $\tau^2\ge0$. Treat the slope of the logistic fit to $E[\operatorname{logistic}(X)\mid Y]$ as exactly $a=\beta/\sqrt{1+cu}$ with $c=\pi/8$, $\beta=\operatorname{Cov}(X,Y)/V$, $u=\operatorname{Var}(X\mid Y)$ and $V=\operatorname{Var}Y$. For given $V,a>0$ the full set is
$$u\ge0,\quad \beta=a\sqrt{1+cu},\quad s^2=u+\beta^2 V,\quad\alpha=\beta V/s^2,\quad\tau^2=Vu/s^2.$$
In particular $0<\alpha\le1/a$. The variance of $Y-X$ is $f(u)=V(1-\beta)^2+u$, unbounded above. Its minimum occurs at zero iff $cVa(1-a)\le1$.

## Why it works

**CHECKED.** Gaussian regression gives the variance decomposition for $X$. Substituting the displayed values recovers $\alpha^2 s^2+\tau^2=V$ and $\alpha s^2=\beta V$. Also $1/\alpha=\beta+u/(\beta V)$ increases from $a$ to infinity. The derivative $1+cVa^2-cVa/\sqrt{1+cu}$ increases, giving the boundary test.

## Limits

This is identification from two summaries with the smoothing approximation imposed. Curvature of the exact logistic integral is extra information. No empirical fits checked.

## Tried on

- Yang–Mills (2026-12-28). ARGUED · No direct use. An unidentified noise scale in a calibration model gives no relation between the Wilson volumes.
