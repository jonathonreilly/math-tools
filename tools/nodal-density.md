---
name: Splitting density at a multiple nodal crossing
does: Read a fractional or logarithmic response exponent from a homogeneous zero and a resonant weight.
use_when: An on-shell delta integral selects a narrow energy set where several nodal lines meet.
kind: other
field: Condensed matter theory
status: conditional
checked: CHECKED radial integration, angular integrability and the marginal logarithm by hand.
source: https://arxiv.org/pdf/2612.40403v1 equations (5)–(11) and Table I, pp. 2–3
found: 2026-12-26
---

## Statement

**CHECKED** exact local version of the paper's calculation. On a flat disc of radius $\Lambda>0$ take $f=A r^\ell\sin(\ell\theta)$, integer $\ell\ge2$, $A\ne0$, and $D(E)=\int\delta(E-|f|)\,r\,dr\,d\theta$ for $0<E<|A|\Lambda^\ell$. For $\ell>2$,
\[
D(E)\sim\frac{E^{2/\ell-1}}{\ell|A|^{2/\ell}}
  \int_0^{2\pi}|\sin(\ell\theta)|^{-2/\ell}\,d\theta .
\]
For $\ell=2$, $D(E)\sim 2|A|^{-1}\log(2|A|\Lambda^2/E)$. A response proportional to $E^2D(E)$ sampled at $E=cq$, fixed $c>0$, therefore scales as $q^{1+2/\ell}$ or $q^2\log(1/q)$ respectively as $q\downarrow0$.

## Why it works

**CHECKED.** Eliminate the radial delta. The first formula before taking the limit is exact with the angular integral restricted to $|\sin(\ell\theta)|\ge E/(|A|\Lambda^\ell)$. The singularities are locally integrable precisely for $\ell>2$. At $\ell=2$ the truncated integral is $4\log\cot(\tfrac12\arcsin(E/(|A|\Lambda^2)))$. This also checks the logarithmic coefficient. A smooth positive patch weight continuous at the origin leaves the leading power for $\ell>2$ by dominated convergence.

## Limits

**ARGUED** in the physical application. Linearization near the Fermi surface, a fixed nonzero relative wave speed on the patch and the quadratic matrix-element weight are physical inputs. If the relative speed vanishes at the crossing or the vertex has a different order of vanishing, redo the scaling. **CITED** the lattice and material calculations are numerical checks. I did not reproduce them.

## Tried on

- **ARGUED — Yang–Mills (2026-12-26).** Useful as a falsifier only. A matrix element vanishing to high order can suppress a gapless density at low energy while leaving positive weight in every interval. A small linewidth or a finite number of inverse moments cannot certify a spectral gap.
