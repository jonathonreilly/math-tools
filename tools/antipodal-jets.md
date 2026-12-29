---
name: Antipodal matching of nonlinear transfer jets
does: Force a minimax lower bound by exactly matching many derivatives of two entire auxiliary data functions.
use_when: An approximate linearization would leave an error larger than the proposed noise floor.
kind: counterexample
field: Inverse scattering
status: proved
checked: CHECKED by Codex by hand for the dimension, factorial tail and scaling of the bump sphere.
source: https://doi.org/10.5281/zenodo.25657414 §§3–4 and Thm 4, pp. 3–6
found: 2026-12-26
---

## Statement

PROVED for the pulse model. CHECKED abstract version. Take integer \(s\ge2\), a smooth reference positive on an interior closed interval of positive length, and allow real smooth mean-zero perturbations supported there with \(H^s\) norm below a fixed positive radius, preserving positivity there. Suppose two complex entire functions of frequency depend continuously on the perturbation locally uniformly in frequency and satisfy \(|A(z)|,|B(z)|\le K e^{T|z|}\), \(K,T>0\) uniform. Measurements on a fixed compact real band are uniformly Lipschitz functions of their values there. At deterministic sup noise δ, every estimator of the input in \(L^2\) has worst-case error at least
\(c(\log\log(1/\delta)/\log(1/\delta))^s\)
for all small δ. With just M predetermined three-real-component readings, a second lower bound is \(c'M^{-s}\), even noiselessly.

## Why it works

Use \(d=4N+1\) disjoint scaled, unit \(L^2\), smooth mean-zero bumps. Coefficients of norm \(\kappa d^{-s}\) on the sphere cost at most \(C\kappa\) in Sobolev norm and \(C\sqrt d\,\kappa d^{-s}\) pointwise. CITED Borsuk–Ulam matches the first N complex Taylor coefficients of both functions at antipodes. CHECKED. Radius \(j/T\) gives coefficient bound \(K(eT/j)^j\), hence data distance ≤ \(C(H/N)^N\) on a fixed band. Taking \(N=\lceil2\log(1/\delta)/\log\log(1/\delta)\rceil\) makes the midpoint admissible for both. Half their separation gives the bound. Match the raw finite data instead with \(d=3M+1\).

PROVED realization. For \(u''+(q^2+W)u=0\) with a smooth compact positive pulse, incoming \(e^{-iqx}\), regularize the outgoing amplitudes by multiplying both by q. Ordered Volterra estimates give exponential type. On a fixed band away from zero one can divide back before forming particle counts and the real and imaginary covariance.

## Limits

This is a lower bound. The paper’s matching upper bound uses the two-solution Wronskian as a Fourier transform with a triangular inverse. I did not verify all continuation constants. Adaptive sampling and a reference touching zero on the bump interval need separate arguments.

## Tried on

- Yang–Mills mass gap (2026-12-26). ARGUED, no direct use. One could challenge reconstruction from finitely many probes only if the antipodal family remains admissible Wilson data and the target separates the two inputs. The fixed action gives no such perturbation freedom.
