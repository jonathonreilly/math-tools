---
name: Closing a quadratic Hamiltonian by complementary rotations
does: Insert a quadratic-at-infinity Morse model into sixteen product caps and exclude exterior fixed points.
use_when: The local endpoint is prescribed but matching its path at opposite poles would force a zero rotation.
kind: construction
field: Hamiltonian dynamics
status: proved
checked: CHECKED by Codex for orientation, cutoff radii, composition order and loop contraction. No check of the input Morse construction.
source: https://github.com/openai/math/blob/25d68c071b/preprints/A-nondegenerate-counterexample-to-the-Morse-number-Arnold-bound-September-23-2026/paper.pdf §5, cap transfer proposition and rotation table
found: 2026-12-22
---

## Statement

**PROVED** Let $X$ be a closed connected symplectic four-manifold. Give $X\times\mathbb C^4$ its product form with standard planes. Let $F$ be smooth Morse and equal to $Q=\frac12\sum s_j |z_j|^2$ for $|z|\ge3$, where $s=(-1,-1,1,1)$. For every $\lambda>25/2$, $X\times(S^2)^4$ with product form and sphere areas $4\pi\lambda$ admits a smooth one-periodic Hamiltonian with exactly $16\#\mathrm{Crit}(F)$ fixed points, all nondegenerate and with contractible trajectories.

## Why it works

**CHECKED** Use $\iota_{X_H}\omega=dH$. The quadratic return has multipliers $e^{-is_j\epsilon}$. At height $h$ and longitude $\varphi$ use cap coordinates $\sqrt{2\lambda(1\mp h)}\,e^{\pm i\varphi}$. Both pull back the plane form to $-\lambda\,dh\wedge d\varphi$, and radius-five caps are disjoint. Choose positive longitude speeds in $(0,2\pi)$, constant at $\epsilon,2\pi-\epsilon$ on the north and south caps when $s_j=-1$, reversed otherwise. Interpolate smoothly, integrating $\lambda$ times each speed in height for the Hamiltonian. The opposite angle signs make both endpoints correct. No nonpolar point returns.

In each product of radius-four caps postcompose the rotation path with
$\Phi_F^{\epsilon t}\Phi_Q^{-\epsilon t}$, which is identity outside radius three and has generator $\epsilon(F-Q\circ\Phi_F^{-\epsilon t})$ there equal to zero. The endpoint is $\Phi_F^\epsilon$. The common invariant compact closure permits the short-period argument in [finite-order perturbation](finite-order-perturbation.md). Also require $\epsilon<\pi$ and $\epsilon|\mu|<2\pi$ for every linearization eigenvalue at the finitely many critical points. The path mismatch in each chart is a loop of integer rotations preserving the fiber ball. Contract that loop linearly to its initial point before applying $\Phi_F^{\epsilon t}$ to the homotopy. Both endpoints stay fixed. Flatten the time parametrization at the joins for periodicity.

## Limits

Costs a factor $2^4$ and permits a model-dependent short time. Matching endpoints alone would not certify contractible trajectories. The collar supports the exact correction only because the flows agree there.

## Tried on

- **ARGUED · Yang–Mills (2026-12-22).** No use seen. A transfer trace depends on weights along the evolution. Equal endpoint maps allow different action weights even after adding a time-only constant.
- **PROVED · Arnold fixed-point comparison (2026-12-22).** Worked for the ordinary Morse comparison via the [augmentation construction](augmentation-lift.md). The factor 16 must be included before comparing counts.
