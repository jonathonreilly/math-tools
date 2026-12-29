---
name: Realizing phase polynomials by oscillator averaging
does: Represent any rational phase-space polynomial as a time average of a position polynomial with two reference coordinates.
use_when: A desired interaction depends on momenta but only a position potential may be varied.
kind: construction
field: Hamiltonian dynamics and semiclassical analysis
status: proved
checked: Codex checked frequency injectivity, rationality, parity and convex stabilization by hand.
source: https://doi.org/10.5281/zenodo.25646749 §6.1–6.3, pp. 12–14, Lemma 6.1
found: 2026-12-26
---

## Statement

PROVED. For \(F\in\mathbb Q[q_1,p_1,\ldots,q_r,p_r]\), \(r\ge1\), let \(D\ge\max(2,\deg F)\), \(M>2D+1\) integers, \(\omega_i=2M^{i-1}\) and \(X_i=q_i\cos\omega_it+(p_i/\omega_i)\sin\omega_it\). For any even \(W\ge 2D+D\omega_r+8\) there is a rational polynomial \(P(x,u,v)\), homogeneous of weight \(W\) with weights \(2,1,1\) on the three blocks, with
\[
 \frac1{2\pi}\int_0^{2\pi}P(X(t),\cos t,\sin t)\,dt=F(q,p).
\]
For sufficiently small rational \(\gamma>0\), adding \(\gamma P+\|(x,u,v)\|^{2W+2}\) to the oscillator potential \((\sum_i\omega_i^2 x_i^2+u^2+v^2)/2\) preserves Hessian at least \(I/2\).

## Why it works

CHECKED. At fixed multidegree \(\beta\) in the pairs, expand \(X^\beta\) in the phase monomials. Its coefficient functions are independent. Changing sine and cosine to exponentials yields frequencies \(\sum n_i\omega_i\), \(n_i=-\beta_i,-\beta_i+2,\ldots,\beta_i\). A collision reduces successively modulo \(M\) after dividing by two. The real Gram matrix of the functions has rational entries by Fourier extraction. Solve against the desired coefficients. Replace each harmonic of frequency \(j\ge0\) in the resulting dual function by the appropriate part of \((u+iv)^j(u^2+v^2)^{(W-2|\beta|-j)/2}\), then multiply by \(x^\beta\). All frequencies are even. Finally \(\|\nabla^2P\|\le C(1+\|\xi\|^{2W})\) and the radial term contributes at least \((2W+2)\|\xi\|^{2W}I\).

## Limits

Only the average of the specified polynomial is exact. Actual long-time dynamics require scale separation, back reaction estimates and forward and inverse variational bounds. The paper uses both directions because a cotangent lift has a dual inverse block. I did not verify the complexity classifications or low-dimensional simulations.

## Tried on

- Yang–Mills (2026-12-26) ARGUED. No direct use. The construction is a warning against inferring simple real-time evolution from classical convexity. It does not establish a Euclidean spectral bound.
