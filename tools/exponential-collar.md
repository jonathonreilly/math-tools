---
name: Conformal collar with an exact mean-curvature correction
does: Turn a constant-curvature boundary into a minimal one with strict interior barriers and small first derivative cost.
use_when: An exhaustion has small boundary mean curvature but no uniform second fundamental form bound.
kind: construction
field: Geometric measure theory
status: proved
checked: CHECKED by Codex by computing the conformal shape trace and metric errors
source: https://mathpreprints.org/JBPDB.TGNMH/ v1 §4.1 Proposition 4.1 pp. 80–81
found: 2026-12-26
---

## Statement

**PROVED** in hypersurface dimension \(n=7\). **CHECKED** for any \(n\ge1\) given the slice bound. Take smooth inward distance \(t\) on a normal collar through width \(\tau>0\). Define \(H=\mathrm{tr}_{T\Sigma_t}\nabla\partial_t\), \(H(0)=c>0,\ H(t)\ge c-Mt,\ M\tau\le c/2\). Choose smooth \(0\le\psi(u)\le1-u\) on \([0,1]\), \(\psi(0)=1\), zero smoothly for \(u\ge1\). Put
\[
 \phi(t)=\exp[-(c/n)\int_0^t\psi(s/\tau)\,ds],\quad \tilde g=\phi^2 g
\]
and extend by constant scaling deeper inside. Then \(\tilde H(0)=0,\ \tilde H(t)\ge ct/(2\tau)\) for \(0<t\le\tau\). In operator norm relative to \(g\), the metric difference is at most \(2c\tau/n\) and its covariant derivative at most \(2c/n\).

## Why it works

**CHECKED.** Rescale the normal and orthonormal frame by \(\phi^{-1}\). Each principal curvature gains \(\partial_t\log\phi\) before division by \(\phi\). Hence \(\phi\tilde H=H-c\psi\ge(c/\tau-M)t\). Differentiate the factor for the norm bounds. Choose width after bounding the slice derivative, using the Riccati equation separately for each smooth member.

## Limits

No uniform second derivative bound follows. A singular boundary needs a smooth exhaustion first. I did not check the forced-flow construction, multiplicity analysis or all min-max compactness arguments.

## Tried on

- Yang–Mills (2026-12-26) — **ARGUED, no use seen.** Deforming the metric changes the observable in the periodic comparison.
- Yau's hypersurface problem above dimension eight (2026-12-26) — **ARGUED, open.** First test whether a smooth exhaustion exists near a positive-dimensional singular set.
