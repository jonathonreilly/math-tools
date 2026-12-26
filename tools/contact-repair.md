---
name: Sharp energy cost of correcting a signed density at contact
does: Determine the loss from imposing positivity using the order of one zero and a local mass-preserving repair.
use_when: A signed stationary measure first becomes negative on a shrinking interval in a logarithmic energy problem.
kind: bound
field: Logarithmic potential theory
status: conditional
checked: Reader checked Sobolev scaling and cancellation of the logarithmic term. No polynomial realizing the contact assumed or verified.
source: https://arxiv.org/pdf/2612.40132v1 §3, Proposition 3.8 and Theorem 3.9, pp. 26–28
found: 2026-12-26
---

## Statement

PROVED under contact hypotheses. For a complex polynomial P and ε=ε*+t with ε*>0, use normalized arclength m on the unit circle and energy E_t with kernel
\[
 -\log|z-w|-\tfrac12\log(1+\varepsilon |(P(z)-P(w))/(z-w)|^2).
\]
Let f_t m be its mass-one signed constant-potential solution, analytic in t with values in each Cʲ. Suppose f₀≥0 has just one zero, at angle 0 after rotation, with \(f_0(e^{ix})=Ax^{2k}+O(|x|^{2k+1})\), integer k≥1, and \(\partial_t f_t(1)|_0=-B\) for A,B>0. For small positive t the minimum energy over probabilities exceeds E_t(f_t m) by order \(t^{2+1/k}\) above and below. For small nonpositive t the excess vanishes.

## Why it works

CHECKED. Set a=t^{1/(2k)}. The negative part has height O(t), width O(a), and depth ≳t on a central interval of length ≳a. Constant potential removes the cross term. CITED Lemma 3.2 gives uniform equivalence of energy on zero-mass differences to squared homogeneous H^{−1/2} norm. A smooth nonnegative bump rescaled to the central interval has bounded H^{1/2} seminorm by Fourier scaling and tests every feasible correction at ≳ta. Conversely fill the negative part and remove the same mass proportionally from an annulus R₁a≤|x|≤R₂a containing enough positive mass by the expansion. The correction has bounded density O(t), support O(a) and zero mass. Rescaling gives t²a² times a bounded integral since the constant −log a cancels and the remaining logarithm is integrable.

## Limits

The paper does not construct a polynomial with this transverse contact. The negative interval is not asserted to be the exact gap in equilibrium support. Repair at macroscopic distance can lose a logarithm.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED, no current use for Wilson pressure. A signed approximation of a class density would require a comparable zero-mass energy and a region with enough adjacent positive mass.
