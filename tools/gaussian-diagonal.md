---
name: Gaussian diagonal deficit for discrete energy
does: Forces an explicit loss for approximating a diffuse measure by atoms without restricting their locations.
use_when: A negative-type energy admits a Gaussian mixture and only the reference measure has a small-ball bound.
kind: bound
field: Geometric discrepancy
status: proved
checked: CHECKED by Codex by hand including the weighted diagonal variant. Partition result imported.
source: https://doi.org/10.5281/zenodo.25644274 §3 pp. 3–4
found: 2026-12-28
---

## Statement

**PROVED** for equal weights. **CHECKED** weighted form. Let $\sigma$ be uniform probability on the unit sphere in $\mathbb R^3$, $\mu=\sum w_i\delta_{x_i}$ a finite probability with nonnegative weights, $\int |x|^2d\mu=1$, and $h=\sum w_i^2$. Then
$$
4/3-\iint |x-y|d\mu(x)d\mu(y)
\ \ge\ \tfrac23\int (|x|-1)_+^3/|x|\,d\mu(x)+h^{3/2}/(4\sqrt\pi),
$$
using zero at the origin.

## Why it works

**CHECKED.** Angular integration gives the potential of $\sigma$ at radius $r$ as $1+r^2/3-(r-1)_+^3/(3r)$. Expanding at $\sigma$ leaves the displayed radial term plus
$(2\sqrt\pi)^{-1}\int_0^\infty s^{-3/2}J_s(\mu-\sigma)\,ds$,
where $J_s(\nu)=\iint e^{-s|x-y|^2}d\nu(x)d\nu(y)$. The constant kernel cancels by total mass. Gaussian positivity gives the reverse triangle inequality on square roots. $J_s(\mu)\ge h$, whereas $J_s(\sigma)=(1-e^{-4s})/(4s)$. Integrate the resulting lower bound $h/4$ over $s\ge1/h$ with the stated weight.

## Limits

**PROVED** with a **CITED** equal-area partition. For equal weights the order $N^{-3/2}$ is sharp by sampling once per cell of diameter $O(N^{-1/2})$. Only within-cell terms are lost in expectation. Signed weights would invalidate the diagonal bound.

## Tried on

- Yang–Mills (2026-12-28). **ARGUED.** A possible quadrature error floor only. No identification of this Euclidean energy with the Wilson pressure is available.
- Spherical discrepancy (2026-12-28). **ARGUED, open.** This controls a mean-square distance discrepancy. A supremum or sharp limiting constant needs additional information.
