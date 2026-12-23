---
name: Collinearity and curvature for chains of resonances
does: Bounds the length of a small-divisor chain with no a priori radial step bound.
use_when: A homogeneous dispersion relation is curved transversely and two independent short tangent steps can be excluded together.
kind: multiscale
field: Quasiperiodic wave equations
status: proved
checked: Codex checked the rank split for angular exclusions and the three-point curvature contradiction.
source: https://arxiv.org/pdf/2612.34163 §3 Theorem 3.1, Lemmas 3.2–3.3 pp. 7–10, Appendices K and R
found: 2026-12-22
---

## Statement

PROVED — Fix \(\Omega_0>0,\ 0<\gamma\le1\). There is a closed good set in \([-\Omega_0,\Omega_0]^2\) missing area at most \(C\gamma\). For each integer \(\Gamma\ge2\) there is \(R_\Gamma\le C\gamma^{-12}\Gamma^{92}\). For any good \(\omega\), shift \(\vartheta\in\mathbb R,\ 0<\Theta\le1\), take distinct sites \((k,\ell,r)\in\mathbb Z^2\times\mathbb Z\times\mathbb N_{>0}\) satisfying
\[
|1+j_{|\ell|,r}^2-(\omega\cdot k+\vartheta)^2|\le\Theta ,
\]
where \(j_{\nu,r}\) is a positive Bessel zero of \(J_\nu\), indexed from 1. Along the chain require \(\|\Delta k\|_\infty,|\Delta\ell|\le\Gamma\). If each fixed \((\ell,r)\) with \(|\ell|+r<R_\Gamma\) occurs at most \(K\ge1\) times, the length is at most \(C\gamma^{-31}\Gamma^{234}K\). Constants depend only on \(\Omega_0\).

## Why it works

Interlacing bounds radial steps. Exclude extreme \(\nu/r\), then replace \(j_{\nu,r}\) by the homogeneous action \(X\) solving \(\sqrt{X^2-\nu^2}-\nu\arccos(\nu/X)=\pi(r-1/4)\), with controlled error in the square. At large radius the two incident steps at any site nearly annihilate the same linear form
\(a\theta+\pi b-(\omega\cdot h)\sin\theta\), with \(a=\Delta\nu,\ b=\Delta r,\ h=\pm\Delta k,\ \theta=\arccos(\nu/X)\).
For two independent integer directions, independent time parts give a thin tube about a curve in frequency space. Proportional time parts eliminate the frequency and pin the angle by a nonzero affine relation, or exclude the pair. Two zero time parts contradict the nonzero spatial determinant. Removing these sets forces collinearity after folding angular signs.

CHECKED — On the primitive line the mismatch \(g\) is concave. Where its slope is small the additional exclusion (3.7) forces curvature. On three points in a comparable-radius interval with \(g''\le-\lambda/(2R_0)\) and \(|g|\le2B/R_0\), subtract the endpoint chord. At the middle point the excess is at least \(\lambda\Delta_1\Delta_2/(4R_0)\), at most \(4B/R_0\). The radius cancels. Bounded steps therefore preclude long slow runs. On the other intervals slope controls length. Split at low sites and pay the visit bound.

## Limits

The excluded frequencies, low-site bound and uniform turning-point estimate all matter. I did not rederive the Airy remainder, large exponents or nonlinear iteration.

## Tried on

- Yang–Mills (2026-12-22) — No direct use. The Wilson family supplies no free two-dimensional frequency parameter over which a small exceptional area guarantees an admissible trajectory. Exact symmetry multiplets can also give many independent short steps.
