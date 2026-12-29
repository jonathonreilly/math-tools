---
name: Endpoint-preserving comparison of two minimizing rays
does: Extract the variance of two velocities on a short interval from a paired circulation error on a longer one.
use_when: Each path has a large common drift and a single-path comparison charges it twice.
kind: multiscale
field: Variational dynamics
status: proved
checked: CHECKED by Codex by recomputing the pair energy with the affine endpoint part removed.
source: https://doi.org/10.5281/zenodo.25645757 Layer 5, file 05, §5.2, Lemma 5.1, PDF pp. 186–187.
found: 2026-12-28
---

## Statement

**PROVED** for the minimizing curves there. **CHECKED** in this generality. Let \(\gamma_i:[0,S]\to\mathbb R^d\) be absolutely continuous, of speed one a.e., minimizing \(\int |dx|+g\cdot dx\) for their own endpoints against the competitors below, with \(g\) a continuous vector field on a domain containing all paths. Set \(d=\gamma_1-\gamma_2,\ m=(d(S)-d(0))/S,\ w=d-d(0)-sm\). Let \(R\) be the sum of the \(g\)-integrals on \(\gamma_1-w/2,\gamma_2+w/2\) minus their sum on the originals. Then
\[
 \int_0^S|w'|^2\le4R,\qquad
 \int_0^t|d'|^2\le8R+\frac{2t}{S}\int_0^S|d'|^2
 \quad(0\le t\le S).
\]

## Why it works

**CHECKED.** The correction is zero at both ends. For \(|u|=1\), concavity of the square root gives \(|u+a|\le1+u\cdot a+|a|^2/2\). Summed linear terms are \(-\frac12\int d'\cdot w'=-\frac12\int |w'|^2\) because \(\int w'=0\). The quadratic return is only \(\frac14\int |w'|^2\). Minimality pays the difference. For the second bound use \(|d'|^2\le2|w'|^2+2|m|^2\) and \(S|m|^2\le\int|d'|^2\). At \(S=64t\) the carry factor is \(1/32\).

## Limits

The estimate requires an independent bound on circulation. Minima over fixed unit-speed competitors are insufficient since the modified paths have variable speed. The later estimates leading to Theorem X were not verified.

## Tried on

- Yang–Mills (2026-12-28), ARGUED. No direct application to a path integral. The Gibbs paths need not minimize and a linear average need not stay in SU(2).
- Geodesic concentration (2026-12-28), ARGUED. A possible test for magnetic rays in Kakeya-type problems is whether the paired circulation has strictly smaller order than single-ray energy. Untested.
