---
name: Strict variance response by deleting signed Poisson units
does: Turn a shifted-sector variance comparison into a positive lower bound on a parameter derivative.
use_when: The score counts elementary events and a signed difference of their counts measures the gradient of the field.
kind: bound
field: Bessel height models
status: proved
checked: CHECKED the insertion factors, energy inequality, finite-disk estimate and equality on one edge. Shifted variance comparison is imported.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Essential-Singularity-of-the-Correlation-Length-in-the-Planar-XY-Model-October-5-2026/paper.pdf §§2.1–2.3, factorial insertions and temperature response | https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/The-critical-correlation-exponent-of-the-planar-XY-model-September-24-2026/paper.pdf §2.1, finite Bessel comparisons
found: 2026-12-22
---

## Statement

**PROVED.** On a finite connected graph with \(M\) edges oriented once, let \(h\) take values in \(2\pi\mathbb Z\) modulo a translation. Weight each edge by \(p_b(\nabla_e h/(2\pi))\), \(p_b(j)=e^{-b}I_j(b)\). On a torus these are single-valued heights with no winding. For nonzero real \(f\) of sum zero put \(X=(f,h)\), \(V=\operatorname{Var}_b X\), \(A=\nabla^*\nabla\) with unit edge weights, \(G=(f,A^+ f)\) with inverse on constants' orthogonal complement. For \(b\in I\Subset(0,\infty)\),
\[
 V^2/(4\pi^2 b^2G)\le \partial_b V\le C_I M G .
\]
Only the upper bound pays volume.

## Why it works

**PROVED.** Keep independent Poisson counts \(U_e,V_e\) of mean \(b/2\) conditioned on \(2\pi(U_e-V_e)=\nabla_e h\). Let \(N=\sum(U_e+V_e)\). Removing one positive unit leaves argument \(\nabla_e h/(2\pi)-1\) on that edge. Denote the shifted partition ratio by \(r_e\) and shifted mean of \(X\) by \(v_e\). Negative deletion reverses the mean. **CITED** affine comparison gives \(0<r_e\le1\) and shifted variance at least \(V\).

**CHECKED.** In the normalized score \(N/b-M\) the constant drops out. Each deletion yields \(b/2\), so
\[
 V'=b^{-1}\operatorname{Cov}(X^2,N)=
 \sum_e r_e(\operatorname{Var}_{e,+} X-V+v_e^2)\ge\sum_e r_ev_e^2.
\]
For covariance operator \(C\), \(\nabla_e(Cf)=2\pi E[(U_e-V_e)X]=2\pi b r_ev_e\). Pair with \(\nabla A^+f\) and use \(r_e^2\le r_e\). On one edge with \(f=(-1,1)\), the unconstrained difference of two Poisson variables has variance \(b\), so \(V=4\pi^2b,\ G=1\) and equality holds on the left.

Deleting \(\ell\) ordered units likewise gives \(E(N)_\ell\le(bM)^\ell\) by the shifted partition bound, including repeated edges. Thus \(EN^2\le(bM)^2+bM\), and the paper's fourth moment estimate \(EX^4\le C_I G^2\) gives the upper bound. Expanding the likelihood \(e^{-zM}(1+z/b)^N\) at complex increment \(z\) bounds its mean absolute change by \(e^{2M|z|}-1\), enough for a nonzero normalizer in a disk of radius \(c/M\).

## Limits

A bound on the shifted *mass* alone misses the unfavorable variance term. The score of a constrained model may have other parameter dependence. The analytic disk shrinks with volume. For its use at much later times see [passage-time matching](passage-clock.md).

## Tried on

- **ARGUED · Yang–Mills (2026-12-22), open.** First try the deletion identity on a plaquette character expansion with one shared link. Test whether one added fundamental representation gives positive normalized shifted weights and increases the chosen variance. Signed recoupling coefficients or a negative variance change defeat this proof. Even a strict response would need a group-sensitive growing direction.
