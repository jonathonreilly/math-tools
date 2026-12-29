---
name: Soft killing by a compensated one-point martingale
does: Turn pointwise martingales and a rank one Green evolution into a bounded Laplace martingale.
use_when: A changing obstacle supplies survival derivatives and quadratic Green loss on the same clock.
kind: comparison
field: Stochastic potential theory
status: proved
checked: Codex checked drift cancellation, domination and terminal averaging by hand.
source: https://hexagonmath.org/2612.07529v1 §§4–6, equations (D)–(G), pp. 3–5
found: 2026-12-27
---

## Statement

**PROVED** in the Brownian setting. **CHECKED** Sufficient finite-site version. On a usual filtration take continuous adapted h_i > 0 with h_i(0)=1, h_i′=−r_i ≤ 0, r_i locally square integrable, and R_i=∫₀ᵗ r_i². Assume R_i+h_i r_i has a true càdlàg martingale version M_i (equality almost everywhere in time). Fix weights V_i > 0, write S=diag(√V_i), u=Sr. Let U be an adapted positive semidefinite matrix, absolutely continuous with U′=−uuᵀ. Put c=(I+U)⁻¹Sh, g=S⁻¹c, q=1−cᵀu. Assume 0 ≤ g ≤ h, 0 ≤ −g′ ≤ r and 0 ≤ q ≤ 1 almost everywhere. With L(t)=∫₀ᵗ uᵀ(I+U)⁻¹u, q has a version such that e^{−L(t)}q(t) = E[e^{−L(∞)} | ℱ_t].

## Why it works

**CHECKED** For ρ_i=(M_i−R_i)/h_i, product differentiation gives dρ_i=dM_i/h_i since ρ_i=r_i almost everywhere. Thus g_iρ_i+∫(−g_i′)ρ_i is a local martingale between zero and M_i by right continuity, hence true on each finite interval by domination at stopping times. Differentiation gives c′=−q(I+U)⁻¹u. Sum with weights V_i to obtain the martingale 1−q+∫q dL. This supplies the version of q. Integration by parts gives the bounded martingale e^{−L}q. Since ∫(1−q) ≤ Σ V_i by integrating r_i, its Cesàro limit is e^{−L(∞)}. Bounded martingale convergence identifies the terminal value.

## Limits

**PROVED** The paper verifies the signs via obstacle hitting and identifies L with intersecting-loop mass weighted by one minus the killing exponential. **ARGUED** Positivity of U alone does not imply the componentwise assumptions. The finite calculation does not check joint versions, conditional Fubini or passage from lattice martingales.

## Tried on

- Yang–Mills (2026-12-27) — ARGUED, no direct use. First test for monotone survival functions after inserting a Wilson loop. A signed character insertion does not give the required componentwise domination.
