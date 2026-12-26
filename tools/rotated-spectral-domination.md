---
name: Domination by the rotational average
does: Deduce mixing of translation coefficients from continuous rotations even for vectors with anisotropic spectrum.
use_when: A joint Euclidean group action is available but individual spectral measures have no density.
kind: decay-and-gaps
field: Ergodic theory
status: proved
checked: CHECKED by hand here, setwise domination, decay by slicing spheres, and a counterexample for weak continuity.
source: https://arxiv.org/pdf/2612.39881 Theorem 3.5, Lemma 4.1 and Theorem 4.2, pp. 9–12
found: 2026-12-26
---

## Statement

**PROVED.** For \(d\ge2\) let \(\mu\) be a finite positive Borel measure on \(\mathbb R^d\). If \(R\mapsto\mu(R^{-1}B)\) is continuous on \(SO(d)\) for every Borel \(B\), then \(\widehat\mu(x)\to\mu(\{0\})\) as \(|x|\to\infty\). In a strongly continuous unitary representation of \(\mathbb R^d\rtimes SO(d)\), translation operators thus converge weakly at infinity to the projection onto translation invariants. For an invariant probability with ergodic translations this gives mixing. Uniqueness of the translation-invariant probability in a compact continuous system supplies rotational invariance too.

## Why it works

**PROVED.** Average the rotates to \(\nu\) with Haar probability. If \(\nu(B)=0\), a continuous nonnegative integrand vanishes everywhere, including at the identity. Thus \(\mu\ll\nu\). For a vector \(v\) the integrand is \(\|P_B U_Rv\|^2\) with \(P_B\) the translation spectral projection.

**CHECKED.** A uniform sphere of radius \(r>0\) projects onto one axis with density proportional to \((1-t^2/r^2)^{(d-3)/2}\) on \((-r,r)\). This is integrable even in dimension two. The radial average away from zero therefore decays by ordinary Fourier decay and dominated convergence. Approximate the Radon–Nikodym density away from zero in \(L^1(\nu)\) by finite sums of characters (their annihilator vanishes by Fourier uniqueness). Each term only translates the transform. Polarization finishes. I did not check the pinwheel ergodicity inputs.

## Limits

**CHECKED.** Weak continuity of rotated measures alone allows a point mass at a nonzero frequency. In dimension one the rotation group is trivial. No rate follows by this argument.

## Tried on

- **Yang–Mills (2026-12-26), ARGUED, failed as a gap criterion.** Test spatial rotations and translations on the uniform spectrum of a sphere. It has decaying, oscillatory coefficients with polynomial envelope. Mixing alone supplies neither exponential decay nor control of the low-energy spectral weight.
