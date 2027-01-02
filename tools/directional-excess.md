---
name: Trading angular and input logarithms by truncating the excess
does: Sum weak endpoint estimates over directions with an interpolated logarithmic loss.
use_when: Each point activates few scales but a weak L1 triangle inequality would be needed over a continuum.
kind: bound
field: Harmonic analysis
status: proved
checked: Codex rederived the layer integral, threshold sum and exponent by hand.
source: https://arxiv.org/pdf/2612.36484v1 §§3–4 pp. 8–9, Lemmas 3.1–3.2 and (4.2)
found: 2026-12-28
---

## Statement

PROVED in the intermediate-scale estimate. On \(\mathbb R^n\) fix a smooth compactly supported \(\phi\) on \((1/2,8)\), let \(D_{j,\theta}\) convolve along the unit direction \(\theta\) with \(2^{-j}\phi(2^{-j}r)\,dr\), and set
\[
 V_i^\theta u=\left(\sum_j |D_{j,\theta}(u\,1_{\{j\in J_i(\cdot)\}})|^2\right)^{1/2}.
\]
Assume measurable \(J_i(y)\subset\mathbb Z\) of cardinality at most \(S_i\ge1\), finite positive angular measures \(\mu_i\), \(1/2\le\alpha\le1\), and \(\sum_i S_i^\alpha\mu_i(\mathbb S^{n-1})\le1\). For \(\lambda>0\), \(0\le u_k\le 2^k\lambda\), \(k\ge0\), the measure where \(\sum_{i,k}\int V_i^\theta u_k\,d\mu_i>3\lambda\) is at most
\[
 C_\phi\lambda^{-1}\sum_k(1+k)^{2-2\alpha}\|u_k\|_1.
\]
Use dyadic input pieces at height \(\lambda\).

## Why it works

For \(S=S_i\) the strong \(L^1\), weak \(L^1\) and squared \(L^2\) costs are respectively \(S,\sqrt S,S\) up to kernel constants. Indeed the vector input has length at most \(\sqrt S u\), and the diagonal kernel has derivative bounded by \(C/r^2\) on each line. CHECKED clip each output at \(2^{-k}\sqrt S\lambda\). The clipped sum costs at most \(2\lambda\). Integrate the weak tail up to \(2^k\sqrt S\lambda\), then the squared tail using \(\|u_k\|_2^2\le2^k\lambda\|u_k\|_1\). The excess costs at most a constant times \(\min(S,\sqrt S(1+k))\|u_k\|_1\). Geometric interpolation with weight \(2-2\alpha\) on the second bound gives the claim.

## Limits

The angular mass condition matters even for a single scale. This treats the intermediate scales only. I did not verify the separate divergence construction.

## Tried on

- Yang–Mills (2026-12-28) — ARGUED no direct use. Counting all scales as active would already cost a power of the number of scales. No Wilson-specific cancellation is gained.
