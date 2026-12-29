---
name: Log-Sobolev control by plane susceptibility at increasing precision
does: Bound a slice entropy constant by the integrated excess susceptibility of its tilted laws.
use_when: Space-time estimates lose an inverse mesh factor on restriction to a time slice.
kind: decay-and-gaps
field: Constructive field theory
status: proved
checked: CHECKED entropy direction, Gaussian saturation and the constant-norm obstruction (assistant)
source: https://mathpreprints.org/PDZFK.HPTZD/v1.pdf §11.1 (11.1)–(11.4), Proposition 11.1 and Theorem 11.4
found: 2026-12-26
---

## Statement

PROVED in the paper's slice setting. CHECKED sufficient finite-dimensional form. Let $\pi\propto e^{-V}dx$ on Euclidean space, $V\in C^2$, Hessian $\ge-KI$, with all exponential moments. For every $s\ge0$ and every linear tilt $h$, assume the covariance of the law proportional to $e^{h\cdot x-s|x|^2/2}\pi(dx)$ is at most $\chi_s I$ in quadratic form. Take a nonnegative locally integrable bound with
$$A=\limsup_{t\to\infty} t^{-1}\exp\left(\int_0^t\chi_s\,ds\right)<\infty.$$
Then $\mathrm{Ent}_\pi(v^2)\le2A\int|\nabla v|^2d\pi$ for bounded smooth $v$ with bounded gradient. Uniformity requires a common bound on $A$, even if $K$ varies.

## Why it works

CITED filtering formula and Bakry–Émery. Observe $tX+B_t$ for independent Brownian motion. For $F=v^2+\epsilon$ the mean posterior entropy $e(t)$ obeys $-e'=\frac12 E[|\mathrm{Cov}_t(F,X)|^2/E_tF]$. The tilted log moment generating function has Hessian bounded by $\chi_t I$. Optimizing its quadratic bound in the entropy inequality gives $-e'\le\chi_t e$. Thus $e(0)\le e(t)\exp(\int_0^t\chi_s ds)$. The terminal curvature is at least $t-K$, giving $e(t)\le 2E|\nabla v|^2/(t-K)$. Take $t$ to infinity before removing regularization. CHECKED for Gaussian variance $bI$, $\chi_s=b/(1+bs)$ gives $A=b$.

## Limits

The Hamiltonian conclusion in the paper also needs its time evolution, normalization and reconstruction. The source already uses positive-mass input. I did not check the slab or continuum bounds. An integrable positive excess over $1/s$ at infinity suffices only with the small-precision integral controlled.

## Tried on

- Yang–Mills mass gap (2026-12-26) · ARGUED · Failed for raw SU(2) links. In unit quaternion coordinates the norm is fixed, so at zero tilt the quadratic term is constant. Even one Haar link retains covariance $I/4$ at every precision, forcing infinite $A$. Test a varying-norm gauge-invariant observable next. A uniform estimate for all tilts and a connection to the full transfer operator would still be needed.
