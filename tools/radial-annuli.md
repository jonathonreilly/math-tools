---
name: From a diameter-weighted quadratic inequality to mean distance
does: Remove a global diameter loss by applying the bound to overlapping radial tent maps.
use_when: The inequality holds for every placement and rare distant pairs dominate the diameter.
kind: comparison
field: Metric geometry
status: proved
checked: Codex checked the active scales and derived an explicit constant
source: https://hexagonmath.org/2612.08386v1 Theorem 5.3, p. 12, last paragraph
found: 2026-12-26
---

## Statement

PROVED, constant made explicit here. Fix a finite vertex set, probability $\pi$ on it, nonnegative edge weights $w_{uv}$, $N>0$ and a CAT(0) space. Suppose every placement satisfies
$N\mathbb E_{\pi\otimes\pi}d^2\le C\operatorname{diam}\sum w_{uv}d(u,v)$.
Then for every placement $N\mathbb E d\le5120 C\sum w_{uv}d(u,v)$.

## Why it works

CHECKED. Take a support point $o$ with $\mathbb E r_i\le F=\mathbb E d$ for $r_i=d(o,i)$. Pairs with $d<\max(r_i,r_j)/4$ cost at most $F/2$. At each dyadic $s$ move along rays from $o$ to radius $r$ on $[s/2,2s]$, zero outside $[s/4,4s]$, linearly interpolating in the two gaps. The radius function is 2-Lipschitz and at most $r$. Bring both points to the lesser radius, contract by a common fraction and adjust the outer point. CAT(0) convexity gives Lipschitz constant at most four. Each vertex is active on at most five scales, so $\sum_s d_s(u,v)\le40d(u,v)$.

For each retained nonzero pair take $s\le r_{\max}<2s$. Both are fixed or the moved distance is at least $r_{\max}/2$, hence $d_s^2/s\ge d/8$ using $d\le2r_{\max}$. The hypothesis at each scale divided by $s$ has diameter factor at most eight. Summing gives $N F/16\le 8\cdot40 C\sum w_{uv}d(u,v)$.

## Limits

The premise must apply after the radial change. A single quadratic inequality for one configuration is insufficient. The network-specific premise and its external inputs were not verified here.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED, worth testing if gauge-invariant Hilbert-valued observables have a cutoff-uniform diameter-weighted second-moment estimate. Radial maps about a fixed value preserve invariance of already invariant functions. Reject if the assumption holds only for linear observables or the loss already occurs in $C$. The resulting first moment alone supplies no physical mass.
