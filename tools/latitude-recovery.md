---
name: Latitude reconstruction from one heat lag
does: Identifies a marked round sphere up to isometry from a complete scalar pair law.
use_when: Near the peak the reference level sets are caps and longitude profiles share a monotone meridian.
kind: rigidity
field: Inverse problems on spheres
status: proved
checked: CHECKED by Codex by differentiating cap averages and verifying the common-translate argument.
source: https://hexagonmath.org/2612.08188v1, Section One-lag rigidity on a round two-sphere, Marked-sphere rigidity and Latitude value laws
found: 2026-12-26
---

## Statement

PROVED. Observe a continuous real sensor at times $0,\tau>0$ of stationary Brownian motion (generator half the Laplace–Beltrami operator) on a round two-sphere of unknown radius $R$. On unit directions write $z$ for height relative to a pole. Assume a unique maximum $H$ there and $\{h>u\}=\{z>c(u)\}$ for $u_0<u<H$, where $c:(u_0,H)\to(c_0,1)$ is an increasing homeomorphism, $-1<c_0<1$. Assume at every interior height the longitude profile is even and nonincreasing on $[0,\pi]$ about the same meridian. Any continuous competitor on a round two-sphere with unique maximum and the same joint pair law has the same radius and agrees after one orthogonal transformation. Without the meridian assumption the latitude value distributions still agree after pole alignment.

## Why it works

The ratio of the probability of two near-peak observations to the squared one-point probability tends to $\sum_{\ell\ge0}(2\ell+1)e^{-\tau\ell(\ell+1)/(2R^2)}$, strictly increasing in $R$. CITED strict spherical rearrangement aligns the top caps using mixed tests. For each polynomial of the sensor, the difference of its two longitude averages has heat evolution integrating to zero over every top cap. CHECKED differentiating in cap height gives zero on an interval. Gaussian degree damping makes the Legendre expansion entire, so injectivity of heat gives equality at all heights. Polynomial moments determine the latitude laws.

CITED circle rearrangement gives nonnegative interaction deficits for each pair of latitudes. Their integral vanishes. CHECKED one nonconstant latitude chosen by Fubini fixes the translate for almost all others, since a proper intermediate superlevel arc has a unique center. Constant latitudes need no orientation. Continuity finishes.

## Limits

The observations comprise an entire pair distribution. The continuation is a uniqueness step without a stability constant. Unique maxima alone do not imply roundness. The two strict rearrangement theorems were not rederived.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED no current use. A gauge-invariant maximum typically has a whole orbit of maximizers before reduction, and the required round geometry and equality cases are absent.
