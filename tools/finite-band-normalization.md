---
name: Finite counting series for a logarithmic covariance
does: Turns a signed spectral sum rule into an absolutely convergent series of weighted finite counts without knowing the mixing exponent.
use_when: A normalization lives in the infrared and direct infinite-volume differences lose angular cancellation.
kind: computation-to-proof
field: Planar statistical mechanics
status: proved
checked: CHECKED by Codex by Fourier inversion, summation of the two error indices and the factor of two between integer and odd heights. No numerical evaluation or effective tail bound.
source: https://github.com/openai/math/blob/25d68c071b/preprints/The-Gaussian-free-field-limit-of-integer-Lipschitz-heights-with-two-arc-boundary-data-October-6-2026/paper.pdf §§5–6, angular sum rule and finite-volume series
found: 2026-12-22
---

## Statement

**PROVED.** On the unit triangular lattice \(\mathbb T=\mathbb Z(1,0)+\mathbb Z(1/2,\sqrt3/2)\) let \(q\) be a smooth even cutoff equal to 1 on \([-1/2,1/2]\), zero outside \((-1,1)\), with \(0\le q\le1\). For integers \(j,s\ge0\) take
\[
 F_j(p)=q(4|p|)\cos(4\arg p)[q(2^j k)-q(2^{j+1} k)],\quad p=(k,l),
 \qquad R_{js}=2^{(j+s+4)^2}.
\]
Set \(F_j=0\) at zero and outside the disk of radius \(1/4\) on the reciprocal torus. Use \(d_{ju}=(\sqrt3/2)(2\pi)^{-2}\int F_j(p)e^{-ip\cdot u}dp\) over one reciprocal cell.

On the lattice graph ball of radius \(R=R_{js}\), average uniformly over all pairs of sign arrays \(B,W\) such that at most one sign changes on each edge, with free boundary. For each \(|u|\le\sqrt R\) use any path from 0 to \(u\) inside the ball. Put
\[
 b_{js}=\sum_{|u|\le\sqrt R} d_{ju}\,E_R\left(\sum_{xy\text{ on path}}\frac{W_x B_y-B_x W_y}{2}\right)^2 .
\]
Then
\[
 c_*=\pi^{-1}\left[\sum_{j\ge0} b_{j0}+
 \sum_{j,s\ge0}(b_{j,s+1}-b_{js})\right]>0
\]
with both series absolutely convergent as grouped. In the paper's odd-height law (uniform odd heights with edge differences 0 or \(\pm2\), boundary arcs \(+1,-1\)), the multiplier of a Dirichlet field with covariance \((-\Delta)^{-1}\) is \(4\pi\sqrt{c_*}\).

## Why it works

**CHECKED.** Each triangle has one constant color, so the path increment is curl free. The infinite-plane integer increment variance is \(V(u)=2\int(1-\cos(p\cdot u))C(dp)\). Since \(F_j(0)=0\), its weighted sum \(b_j=-2\int F_j dC\). The [angular argument](angular-dispersion.md) gives absolute summability of these **signed bands** and sum \(\pi c_*\). Indeed the horizontal brackets telescope to \(1-q(2^{J+1}k)\) on the support and the strip contribution is \(-\pi c_*/2\).

**PROVED.** Eight derivatives give \(|d_{ju}|\le C2^{Aj}(1+|u|)^{-8}\). The paper's local coupling gives \(|V_R(u)-V(u)|\le C|u|^2(|u|/R)^\alpha\) for \(|u|\le\sqrt R\), some \(0<\alpha\le1\). The omitted tail uses \(V(u)\lesssim|u|^2\). Thus \(|b_{js}-b_j|\lesssim2^{Aj}(R^{-\alpha}+R^{-2})\), summable in both indices without choosing a radius from an unknown exponent. Telescope only after retaining the differences. The integer multiplier is \(2\pi\sqrt{c_*}\) by Fourier convention. Odd height is twice integer height plus one.

## Limits

The weights require Fourier integration in addition to the finite counts. The radii already start at \(2^{16}\). Absolute convergence supplies no efficient certified truncation. Positivity comes separately from a variance lower bound. Summing the absolute values inside each Fourier band would lose the sign cancellation.

## Tried on

- **Yang–Mills (2026-12-22) · ARGUED, untested.** A possible bookkeeping device for a signed, absolutely summable expansion of the two-volume log defect. First test whether the error on band \(j\) decays in the outer volume after the **same** subtraction on both tori. An uncontrolled volume-proportional error kills it. There is no such expansion here.
