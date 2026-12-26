---
name: A conditioned Jacobi flow for a Laplace correction
does: Extract the first relative correction to polynomial Laplace coefficients from a perturbed three-term recurrence.
use_when: An exactly solvable tridiagonal evolution has growing entries and leading terms cancel in a physical projection.
kind: comparison
field: Orthogonal polynomials
status: proved
checked: Codex derived the explicit sine-squared correction and the binomial bound by hand. The asymptotic recurrence in the paper was not independently proved.
source: 237.06 polynomial Laplace estimate https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Cylinder-amplitudes-and-logarithmic-bridge-length-windows-on-the-honeycomb-lattice-September-26-2026/build/sections/04.tex#L71-L106 · 237.06 winding amplitude https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Cylinder-amplitudes-and-logarithmic-bridge-length-windows-on-the-honeycomb-lattice-September-26-2026/build/sections/04.tex#L107-L130
found: 2026-12-22
---

## Statement

**PROVED** In the paper's normalized flow, \(g_n(0)=\mathbf1_{n=0}\), \(n\ge0\),
\[
 g_n'=n g_{n-1}+(n+1)s_{n+1}^2g_{n+1},\qquad
 s_j>0,\quad s_j^2=1+d_0/j^2+O(j^{-2-\epsilon}),\quad\epsilon>0.
\]
Use the solution obtained by the convergent perturbation series around \(s=1\), omitting the first term at zero. At \(0<\tau<\pi/2\),
\(H_n=g_n(\tau)/(\sec\tau\,\tan^n\tau)=1+O(1/n)\) locally uniformly and \(n(H_n-1)\) has a pointwise limit. **CHECKED** That limit is \(d_0\sin^2\tau\).

## Why it works

**PROVED** The unperturbed propagator has entries
\(U(t)_{nj}=\sec t\,[z^n](z+\tan t)^j/(1-z\tan t)^{j+1}\).
Normalize Duhamel's formula by the free flow. For \(a=\tan t,\ b=\tan(\tau-t)\),
\[
 H_n-1=\int_0^\tau a\,\mathbb E[(K+1)(s_{K+1}^2-1)H_{K+1}(t)]\,dt .
\]
Here \(K\) has masses \(U(\tau-t)_{nj}U(t)_{j0}/U(\tau)_{n0}\) at \(j\). Its generating function is
\(((b+az)/(a+b))^n((1-ab)/(1-abz))^{n+1}\).
The bounded perturbation factor and Volterra factorial bound control every \(H\) on compact time ranges.

**CHECKED** Keep just the independent binomial part to get \(na\,\mathbb E(1+K)^{-1}\le a+b\) by integrating its generating function on \([0,1]\). This proves the relative bound. At fixed interior time \(K/n\to a/(a+b)+ab/(1-ab)\) in probability. The lower binomial tail gives uniform integrability. Thus the limiting integrand after multiplication by \(n\) is
\[
 d_0\frac{(a+b)(1-ab)}{1+b^2}
 =d_0\sin\tau\cos\tau\,\sec^2 t .
\]
Integration gives the claimed coefficient.

## Limits

The normalization needs a positive reference kernel. This argument does not establish uniqueness for arbitrary unbounded solutions of the infinite system. Near \(\pi/2\) the compact-time majorant fails.

## Tried on

- Yang–Mills (2026-12-22) — ARGUED, no direct use. The Wilson transfer couples many labels and has no identified scalar recurrence with this positive propagator. Test invariance of a single character ladder first.
