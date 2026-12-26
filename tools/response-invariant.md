---
name: Second-order response conserved by blocking
does: Identify a tuned quadratic counterterm from pair correlations in the unperturbed reference.
use_when: A linear response survives conditioning but differentiating the limiting interacting state is unsafe.
kind: multiscale
field: Renormalization of coupled spin systems
status: proved
checked: CHECKED by Codex by expanding the logarithm and tracking ordered coincident pairs
source: https://doi.org/10.5281/zenodo.25657775 §§5–6 pp. 7–9 Proposition 6.1 and (6.2)
found: 2026-12-26
---

## Statement

**PROVED** in the two-plane argument. The following is the algebra required. Write the log perturbation through order two as \(u\sum_x W_{j,x}+u^2\sum_x Q_{j,x}\) with translation-covariant anchor terms (sum all carriers at one anchor). Use a translation-invariant linear functional \(\Lambda\) killing constants and preserved by the conditional projections used in blocking. Assume no scalar removal at first order, that disjoint projected pairs preserve their response, and that the conditional exponential is matched through order two on overlapping pairs, including repeats. Count terms per site with their full weight. For absolutely convergent response sums,
\[
 I_j=\Lambda(Q_{j,0})+\tfrac12\sum_z\Lambda(W_{j,0}W_{j,z})
\]
is invariant. If both terms vanish at large scale, \(W_{-1,x}=\sigma_x\tau_x,\ Q_{-1,x}=2b e_x\), the planes are independent and \(\Lambda=\ell\circ\mathbb E_\tau,\ \ell(e_0)=1\), then
\[
 b=-\tfrac14\sum_z\mathbb E(\tau_0\tau_z)\ell(\sigma_0\sigma_z).
\]
Here \(b\) multiplies \(u^2\) in the tuned coupling. The paper uses the normalized leading energy response of a critical plus disk for \(\ell\).

## Why it works

**CHECKED.** Expanding the log of the projected exponential contributes half of the projected old pair minus the new product per ordered pair. After applying \(\Lambda\), the sum exactly compensates the change in the pair term. The diagonal must be included even when the microscopic square is constant. The stable trajectory and the weak-plane tail are what let the paper evaluate the invariant at zero in the infrared.

## Limits

The cancellation needs no estimate on the number of scales. The terminal vanishing does. I did not check the imported analytic map, the stable graph bounds or identification with the phase boundary. The invariant determines only a coefficient.

## Tried on

- Yang–Mills (2026-12-26) — **ARGUED, open.** Try a second derivative of a blocked seam source with a common bulk subtraction on both tori. Kill if disjoint gauge transports fail to preserve the response or if the terminal value requires the very decay sought. A perturbative coefficient cannot bound the full trace.
- Ising crossover function for unequal layers (2026-12-26) — **ARGUED, untested.** Try higher connected responses. §10 leaves uniqueness at finite ratio unresolved.
