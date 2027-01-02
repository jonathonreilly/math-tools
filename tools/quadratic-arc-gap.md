---
name: Sixth moment and uniform gap for a twisted discrete Gaussian
does: Keep the small normalization factor while suppressing products away from two quadratic resonances.
use_when: An exponentially small error alone is insufficient because the main term can shrink faster.
kind: bound
field: Discrete harmonic analysis
status: proved
checked: Codex checked the primitive-vector count, phase differencing and eight-factor allocation.
source: https://hexagonmath.org/2612.09434v1 §3 sixth moment and far-region bound, §4 parity proposition
found: 2026-12-29
---

## Statement

**PROVED.** Fix \(r_0,c_0>0\), \(r\ge r_0\). For a random integer K of law proportional to \(e^{-k^2/r^2}\), let \(f_\alpha(t)=\mathbb E e^{i(tK^2+\alpha K)}\), α real. Uniformly in α,
\[
 \int_{-\pi}^{\pi}|f_\alpha|^6\,dt/(2\pi)\lesssim r^{-2},\quad
 |f_\alpha(t)|\le1-c\quad(\mathrm{dist}(t,\pi\mathbb Z)\ge c_0/r).
\]
On this far set in \([-\pi,\pi]\), for d≥8 the integral of
\(\prod_{j=1}^d|f_{\alpha_j}(t)|(1+|1-e^{-1/r^2+it}|^{-1})\)
is \(O(r^{-2}e^{-c'd})\). Constants depend only on the fixed lower scale and separation.

## Why it works

**CHECKED.** The moment counts equal-length triples x,y. Write \(x-y=ga\) primitive in direction a. At \(\|a\|_\infty=m\) there are \(O(m^2)\) choices, \(O(R/m)\) multipliers and \(O(R^2/m)\) choices for x+y orthogonal to a inside radius 2R. The last count follows from m admissible residue pairs modulo m by primitivity. Sum to get \(O(R^4)\), then normalize by order \(r^6\) for large r.

Modulus tending to one forces nearly constant phases on the first \(\lfloor r\rfloor\) integers. The average of the consecutive phase ratios has modulus \(|\sin(Ls)|/(L\sin s)\), \(L=\lfloor r\rfloor,\ s=\mathrm{dist}(t,\pi\mathbb Z)\), bounded away from one for large r in this region. Bounded r uses compactness modulo \(2\pi\). Gaussian Poisson summation gives \(O(1/(r\sqrt{|t|})+\sqrt{|t|})\) there. Two factors pay the pole, six give the moment and the rest give the gap.

## Limits

Do not discard the π arc. Since \(K^2\equiv K\bmod2\), a linear parity twist moves the peak there. The paper's central-arc constants were not independently checked.

## Tried on

- Yang–Mills (2026-12-29) — ARGUED · No direct use. Character factors in Wilson theory are linked by shared edges. Test whether conditioning recovers independent phases with a uniform off-resonance fraction before applying any product estimate.
