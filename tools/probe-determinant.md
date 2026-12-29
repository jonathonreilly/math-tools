---
name: Packing dimension from a posterior covariance determinant
does: Converts a power saving in the log-scale average posterior determinant into almost sure upper local dimension at most one.
use_when: A planar conditional law looks nearly rank one on average but its preferred direction rotates between scales.
kind: bound
field: Probability and geometric measure theory
status: proved
checked: Codex checked the covariance drift, variance summation and dimension conversion by hand.
source: https://doi.org/10.5281/zenodo.25647343 §6.1, Lemma 8 and (38)–(40), pp. 14–16.
found: 2026-12-26
---

## Statement

PROVED. Let \(\mu\) be a random probability measure on \(\mathbb R^2\), \(U\mid\mu\sim\mu\) with all moments finite, and \(G\) an independent standard Gaussian vector. Put \(C_v=\operatorname{Cov}(G\mid\mu,U+e^{-v}G)\). If \(\int_1^V\mathbb E\det C_v\,dv=O(V^{1-c})\) for some \(c>0\), then almost surely for \(\mu\)-almost every \(u\),
\[
 \limsup_{r\downarrow0}\frac{\log\mu(B(u,r))}{\log r}\le1 .
\]
Thus \(\mu\) has a full-measure Borel carrier of packing dimension at most one. With just \(o(V)\) one gets the liminf and Hausdorff version.

## Why it works

CHECKED. Couple observations by \(Y_s=sU+B_s,\ s=e^{2v}\) with independent Brownian motion. Given the prior and observations up to \(s\), write \(\hat U_s\) for the posterior mean and \(C=s\operatorname{Cov}(U\mid Y_s,\mu)\). The posterior mean bracket is \((C/s)^2 ds\), giving drift \(2(\operatorname{tr} C-\operatorname{tr} C^2)dv\) for \(\operatorname{tr} C\). The identity \((\operatorname{tr} C)^2=\operatorname{tr} C^2+2\det C\) and Jensen bound the average trace by \(1+o(1)\) along \(V_j=j^p,\ p>\max(1,1/c)\). Martingale variance is \(O(V_j)\) by Gaussian comparison.

Replace trace by \(s|U-\hat U_s|^2\). The centred discrepancies at \(s<t\) have covariance \(O(\sqrt{s/t})\) by replacing \(U\) in the earlier error by \(\hat U_t\) and conditioning. This is integrable in log time. The posterior log likelihood at truth has this integrated error as drift and a sublinear martingale. Cutting its Gaussian normalizer outside \(B(U,2ve^{-v})\) gives mass at least \(\exp(-(1+o(1))v)\) at integer \(v\). Monotonicity fills gaps.

## Limits

With no power saving, a summable subsequence can be too sparse to interpolate. A small determinant at one scale says little. I did not verify all subsequent estimates producing the determinant bound for specific rotations.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED, untested. A pair of real holonomy observables might reveal a low-dimensional conditional law, but even a measure on a single line can support a slow mode. No gap inference.
