---
name: Gap-weighted secants of coupled rotations
does: Compare finite differences of torus trajectories to free rotations uniformly as spectral gaps close.
use_when: Tiny component amplitudes make an inverse estimate in unweighted phase coordinates singular.
kind: comparison
field: Inverse spectral theory
status: proved
checked: Codex · derived the weighted equation and its column norm estimate
source: https://hexagonmath.org/2612.09417v1 §3, exact equations for a pair and uniform comparison
found: 2026-12-29
---

## Statement

PROVED · The following comparison isolates the argument of §3 with symbolic bounds. Two trajectories obey $\phi_j'=\omega_j(\mu)$, $\mu_j=c_j-\gamma_j\cos(\phi_j)/2$ for $j=1,2$, $\gamma_j>0$, real $C^1$ velocities on a neighborhood of the closed projection rectangle. Take any $\rho>0$. Put $X_j=\gamma_j(e^{i\phi_j^+}-e^{i\phi_j^-})/\rho$. For reference speeds $a_j$, let
$$b=\max_k\left(\sup|\omega_k-a_k|+\tfrac12\sum_j\gamma_j\sup|\partial_k\omega_j|\right)$$
on that rectangle. Then
$$\sum_j|X_j(t)-e^{ia_jt}X_j(0)|\le(e^{b|t|}-1)\sum_j|X_j(0)|.$$
The same right side controls the error for the normalized difference of $\sum\gamma_j\cos\phi_j$ against the real part of the free sum.

## Why it works

CHECKED · For arithmetic means denoted by bars, write $z_j=e^{i\phi_j}$ and average the Jacobian of $\omega$ over the straight chord in $\mu$ to obtain $M$. The exact equation is
$$X_j'=i\bar\omega_j X_j-i\gamma_j\bar z_j\sum_k M_{jk}\Re X_k/2.$$
The product difference rule is exact even at zero component difference. The real-linear perturbation has column bound $b$. Integrating in the rotating frame gives the inequality. The paper uses the free speeds 1 and 2, then tracks two competing extrema on the observation cube.

## Limits

CITED · The finite-gap coordinates come from inverse spectral theory. The comparison gives no lower bound if the free observation map loses rank. The computer-assisted angular covers and optimum were not replayed.

## Tried on

- ARGUED · Yang–Mills (2026-12-29) No direct application. A surrogate holonomy flow would first need closed phase equations with bounded weighted derivatives. Check at two coincident eigenangles before applying any inverse estimate. Untested.
