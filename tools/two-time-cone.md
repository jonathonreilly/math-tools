---
name: A Mellin test for two choices of Euclidean time
does: Converts two spectral representations of one reflected correlation into the sharp cone |p| ≤ energy.
use_when: There is positive time evolution both along an axis and along a diagonal, without continuous rotations.
kind: bound
field: Constructive quantum field theory
status: proved
checked: Codex checked the two transforms, signs and angular separation. Reconstruction of the two Hilbert spaces is an input.
source: https://hexagonmath.org/pdf/2611.00321v2 §15.4 pp. 165–167, Theorem 15.8 and Lemmas 15.9–11.
found: 2026-12-22
---

## Statement

**PROVED** Suppose finite positive $\nu$ and finite complex $\rho$ on $[0,\infty)\times\mathbb R$ give the same kernel for all $s,s'\ge b=\max(0,s_0)$, where $s_0$ is fixed real and $z=(E-ip)/\sqrt2$, so that
\[
 \int e^{-sz-s'\bar z}\,d\nu(E,p)
 =\int e^{-(s-s_0)u+is'v}\,d\rho(u,v).
\]
Then $\nu$ is supported on $E\ge |p|$. In the reflection-positive setting take $n=(e_t+e_x)/\sqrt2$, $n'=(e_t-e_x)/\sqrt2$. The first kernel pairs two copies of a localized positive-time observable translated by $sn,s'n$. Reflecting one turns the separation into $sn+s'n'$. In the $n$ quantization this is time plus space translation between two generally different vectors. A fixed translation clears both supports, giving the shift $s_0$.

## Why it works

**CHECKED** Integrate against $h(s)\overline{h(s')}$ and put $H(w)=\int_b^\infty h(s)e^{-sw}ds$. Then
\[
 \int |H(z)|^2\,d\nu\le\|\rho\|_{\rm TV}
 \sup_{u\ge0}e^{s_0u}|H(u)|\sup_{v\in\mathbb R}|H(iv)|.
\]
For $h(b+r)=r^{-ik}e^{-\epsilon r}$, $r,\epsilon>0$, the transform is $e^{-bw}\Gamma(1-ik)(w+\epsilon)^{-1+ik}$. After removing the gamma factors the right side is at most $\|\rho\|_{\rm TV}\epsilon^{-2} e^{|k|\pi/2}$. The left contains $e^{-2k\arg(z+\epsilon)}$. Any positive mass on a compact region strictly outside the cone and away from zero beats the right side for sufficiently small fixed $\epsilon$, the correct sign of $k$ and $|k|\to\infty$. Exhaust the exterior by such regions.

## Limits

**CHECKED** Positivity is needed on the first side. The second measure only needs finite variation. A two-point argument controls the full spectrum only on a dense family of vectors. This excludes no energy at zero momentum.

## Tried on

- **ARGUED · Yang–Mills reconstruction (2026-12-22), open.** Test a dense family of gauge-invariant slab observables for the second representation. A diagonal symmetry without diagonal reflection positivity will not do. LANE o4-two-point.md already pursues the rotation problem. No direct gain for the box estimate.
