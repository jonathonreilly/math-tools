---
name: Quadratic inverse test for critical finite variance
does: Extracts criticality and a finite second moment of a block law from a one-sided singularity of its composite series.
use_when: A positive recursive specification is available but the block series may be singular at the evaluation point.
kind: bound
field: Analytic combinatorics
status: proved
checked: CHECKED here by differentiating the inverse twice and testing the binary block law.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Brownian-continuum-random-tree-limits-of-finite-Fortuin-Kasteleyn-maps-above-four-September-24-2026/main.pdf — §§3–4, ladder counting and the quadratic inverse criterion
found: 2026-12-22
---

## Statement

**PROVED.** Let $T(z)=\sum a_nz^n$ and $\Phi(y)=\sum b_my^m$ have nonnegative coefficients and constant terms one. Suppose $T(z)=\Phi(zT(z)^2)$ as formal series, $u>0$, $\tau=T(u)<\infty$, and for real $x<1$ close enough to one,
$$\sum_{n\ge1} n a_n u^n x^n\ge c(1-x)^{-1/2},\qquad c>0.$$
For $v=u\tau^2$, $\Phi(v)=\tau$, $2v\Phi'(v)=\tau$ and $\Phi''(v)<\infty$, using monotone endpoint values. Thus $\Pr(\xi=2m)=b_mv^m/\tau$ has mean one and variance $1+4v^2\Phi''(v)/\tau$.

## Why it works

**CHECKED.** Integrating with $dx/x$ gives $\tau-T(z)\gtrsim\sqrt{u-z}$. Nonnegative substitution gives the endpoint identity. The increasing $y=zT(z)^2$ has inverse $f=y/\Phi^2$. Its derivative $(\Phi-2y\Phi')/\Phi^3\ge0$ bounds $\Phi'$ at the endpoint. As $v-y\gtrsim\tau-T(z)$, $0\le u-f(y)\lesssim(v-y)^2$, forcing $f'(v-)=0$. Now
$$f''=-4\Phi'/\Phi^3-2y\Phi''/\Phi^3+6y(\Phi')^2/\Phi^4.$$
An infinite second derivative would make $f''<-K$ eventually for arbitrary $K$, contradicting the quadratic upper bound after two integrations. For $\Phi=1+y$ the critical values $v=1,u=1/4$ give equal masses at zero and two and variance one.

**PROVED** the paper gets the premise by counting intervals across a seam in a stationary word. Height-$h$ first hits on either side give distinct intervals. Uniform matching probability $\delta$ and a length cutoff $Ah^2$ losing at most $\delta/2$ yield $\gtrsim(1-x)^{-1/2}$ successful weighted intervals by taking $h\le(1-x)^{-1/2}$. There are $2n-1$ possible intervals of length $2n$. Long ladder pieces need no finite mean.

## Limits

The seam matching bound needs strict type drift and stationary cuts, not checked here in full. An upper singularity bound in place of the lower one does not imply criticality. No analytic continuation is needed.

## Tried on

- **ARGUED · Yang–Mills (2026-12-22), untested.** No direct use. Look first for a positive exact block substitution. Shared boundary holonomies prevent scalar multiplication even for adjacent plaquette patches. A signed diagram count cannot invoke this test.
