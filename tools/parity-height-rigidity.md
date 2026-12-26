---
name: Forcing affine dependence by tilting a critical sphere
does: Turn the absence of odd-index critical points under all height perturbations into vanishing of the trace-free Hessian.
use_when: A two-sphere of critical points survives normal reduction and endpoint variations supply arbitrary linear tilts.
kind: rigidity
field: Riemannian geometry
status: proved
checked: Codex by hand, saddle construction, Ricci sign and parity
source: https://arxiv.org/pdf/2612.40737v1, Lemma 4.1, eqs. (4.1)–(4.2), pp. 15–16
found: 2026-12-26
---

## Statement

PROVED inside the endpoint argument. CHECKED isolated criterion. Let f be smooth on the unit round two-sphere. Suppose for every a∈ℝ³ the function f(x)+a·x has no nondegenerate critical point of index one. Then f(x)=b+c·x. The same conclusion holds when each tilted function is a C² limit of reduced energies with no nondegenerate saddle. In a Morse–Bott reduction it suffices that the normal Hessian is invertible of even index and all nearby full critical points have even index.

## Why it works

CHECKED. At x prescribe the tangent projection of a to cancel ∇f. The remaining component a·x subtracts that scalar from both Hessian eigenvalues. If distinct, choosing a value between them creates an index-one critical point that persists under C² perturbations. The normal and reduced indices add by Schur elimination. Thus Hess f=ψg. Taking divergence on the unit sphere gives dψ=2dψ+df. After subtracting a constant, f solves Hess f=−fg. Along every great circle this is the harmonic oscillator. Value and gradient at one point give one ambient linear functional agreeing on every such circle.

## Limits

All tilts are essential. Controlling only the untilted energy cannot rule out nonlinear functions with two critical points. The source uses a second-order free endpoint displacement for this purpose. I did not check the full classification by root type.

## Tried on

- Yang–Mills (2026-12-26). ARGUED. Untested. Conjugates of a fixed regular SU(2) element form a sphere. First test the tilt hypothesis on an induced class of boundary energies. A quadratic anisotropy with unequal tangential eigenvalues already violates it. Group symmetry alone supplies no index parity.
- Gorodski's rigidity question (2026-12-26). ARGUED. Look for an extra critical sphere with free tilts in higher rank. The paper's single-midpoint condition remains a separate obligation.
