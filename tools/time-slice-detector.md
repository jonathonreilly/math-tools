---
name: A scalar derivative that detects thin time factors
does: Rule out product tangents invisible to heat-gradient tests by integrating out the spatial directions.
use_when: An anisotropic kernel vanishes at simultaneous times or misses a low-dimensional factor.
kind: rigidity
field: Harmonic analysis
status: proved
checked: CHECKED by Codex by differentiating the scaled integral and estimating the cutoff slice
source: https://mathpreprints.org/KSNDK.MJXGM/ v1 Lemma 4.2 pp. 9–10 and §7 p. 19
found: 2026-12-26
---

## Statement

**PROVED.** Use \(d(p,q)=\rho(p-q)\), \(\rho(x,t)=(|x|^4+16t^2)^{1/4}\). Let a positive Radon measure have \(c r^s\le\mu B(p,r)\le C r^s\), \(s>0\), at support centers on a patch for all small radii. Suppose the integral operators with kernel
\(Q_s=\partial_t(t\rho^{-s})=\rho^{-s}(1-8st^2/\rho^4)\)
cut to \(a<d<b\) are uniformly \(L^2(\mu)\)-bounded there. Then no open neighborhood of a support point is supported on a single time or agrees with spatial \(j\)-plane volume times a time measure if \(j\le s<j+2\).

## Why it works

**CHECKED.** In one time slice the positive kernel adds a fixed amount on each sufficiently separated annulus. For a product, boxes force time growth \(h^\gamma,\ \gamma=(s-j)/2\). At zero exponent points are atoms of uniformly positive mass. Otherwise integrate first on the whole spatial plane. Scaling \(x=\sqrt{|t|}z\) gives
\(\int Q_s(x,t)dx=C_{j,s}(1-\gamma)|t|^{-\gamma}\), strictly positive. In the interior of a fixed test box deleting the spatial tail costs \(O(1)\). For \(|t|\le a^2\) the absolute truncated contribution is \(O(a^{j-s}a^{2\gamma})=O(1)\). The remaining time annuli give logarithmic divergence on a smaller box of positive measure. Test the box indicator.

## Limits

At full time dimension the coefficient vanishes. The argument needs uniform truncation bounds. The paper also treats translated isotropic subgroups. I did not audit the subsequent square-function packing proof.

## Tried on

- Yang–Mills (2026-12-26) — **ARGUED, no direct use.** Detecting thin time support does not bound a positive energy threshold.
- Higher codimension singular-integral criteria for rectifiability (2026-12-26) — **ARGUED, untested.** Integrate over candidate flat factors first. A zero coefficient reveals a blind spot before any compactness argument.
