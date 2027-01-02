---
name: Lower-rank limits of drifting Schrödinger observations
does: Split a finite Fourier profile into independent lower-rank observations after rapid transport.
use_when: Unbounded linear drifts defeat compactness while the quadratic dispersion stays elliptic.
kind: multiscale
field: Control of dispersive PDE
status: proved
checked: Codex verified the oscillatory path argument for polynomial coefficients and the coset shifts.
source: https://hexagonmath.org/2612.09439v2 §8 resonant sublattice and finite-window limit lemma
found: 2026-12-29
---

## Statement

**PROVED.** On the \(2\pi\)-periodic d-torus with normalized measure, take T>0, real trigonometric polynomial V and bounded nonnegative weight w on [0,T] with fixed finite spatial spectrum. For a primitive subgroup Λ of \(\mathbb Z^d\) (the lattice in its real span) retain only Λ Fourier modes of V, denoted \(V_\Lambda\). Define O(G,Λ,b,f) as the spacetime integral of w times the squared modulus of
\(e^{-it(D^TGD+b\cdot D+V_\Lambda)}f\), \(D=-i\nabla\).
Let symmetric \(G_j\to G\) with \(0<\lambda I\le G_j\le LI\), primitive \(\Lambda_j\to\Lambda_0\) pointwise in membership, and unit \(f_j\to f\) in a fixed finite window with support in \(\Lambda_j\). Suppose for each \(m\in\Lambda_0\), \(b_j\cdot m\) converges to \(c\cdot m\) on Γ and tends to infinity in modulus off Γ, where Γ consists of all finite-limit modes. Write \(f=\sum_k e^{ikx}f_k\) by distinct cosets of Γ with \(f_k\) supported on Γ. Then
\[
 \lim_j O(G_j,\Lambda_j,b_j,f_j)=\sum_k O(G,\Gamma,c+2Gk,f_k).
\]

## Why it works

**CHECKED.** Γ is saturated by division of integer multiples. In the frame moving at \(b_j-c\), a path of potential frequencies \(m_a\) has phase \(\sum_a t_a(b_j-c)\cdot m_a\). The times are separate coordinates on a simplex. Even a path m,−m dies by Riemann–Lebesgue if m escapes. Factorial bounds sum the expansion. Frequencies of w outside Λ₀ eventually make no contribution since differences of supported frequencies lie in Λⱼ. Averaging the remaining w in the moving frame leaves only Γ modes, killing cross-coset terms. Expanding the quadratic after modulation gives the drift shift.

## Limits

Rank drops only when Γ is proper. The paper extends this version to \(V\in L^{4d+2}\), \(w\in L^{2d+1}\) via uniform spacetime estimates, not rechecked here. The finite-profile lemma alone gives no lower bound.

## Tried on

- Yang–Mills (2026-12-29) — ARGUED · No direct Euclidean transfer. A large real decay parameter is not an oscillatory drift, and the resonance calculation relies on unitary transport.
