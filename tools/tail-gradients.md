---
name: One convex tail for countably many derivatives
does: Turns value convergence on a parameter box into simultaneous almost-everywhere derivative recovery by convex tails.
use_when: Minimax values converge but their gradients can oscillate with the index.
kind: local-to-global
field: Geometric measure theory
status: proved
checked: Codex — checked weak convergence and the common subsequence argument, tested a scalar obstruction
source: https://hexagonmath.org/2612.08328v1 §5, equidistribution proof, weak convergence and conclusion
found: 2026-12-26
---

## Statement

PROVED, analytic step. On the countable product of unit intervals with product Lebesgue law let \(h_p\) be measurable, uniformly bounded, converging pointwise to \(f\). Assume for each coordinate \(i\) all \(h_p\) are separately Lipschitz with common constants \(L_i\), \(\sum_iL_i^2<\infty\). Then there are deterministic finite convex combinations supported on \(p\ge j\) whose partial derivatives converge for a.e. parameter simultaneously to all partial derivatives of \(f\). They can be chosen to converge in \(\ell^2\) at a.e. parameter and in \(L^2(\ell^2)\).

## Why it works

CHECKED. The limit inherits the coordinate bounds. Integration by parts on smooth cylinder tests supported away from the two relevant faces, followed by bounded convergence, gives weak \(L^2\) convergence of each derivative. Density and the square-sum bound give weak convergence of the vector. Mazur’s lemma puts the limiting vector in the norm closure of each convex tail. Pick errors at most \(2^{-j}\) in norm. Integrating the sum of squared errors proves the a.e. assertion for the same weights in every direction.

PROVED use. On a compact probe of smooth metrics the normalized widths have this control. A two-sided derivative bound in every finite linear combination of directions puts the finite gradient in the closed convex hull of the first variations of realizing varifolds by separation. Compactness handles countably many tests. The volume law identifies the limiting average.

## Limits

This yields convex averages, with an exceptional set. I did not verify the geometric min-max deformation theory. A single realizing object need not have the averaged derivative.

## Tried on

- Yang–Mills (2026-12-26) — CHECKED, failed for extracting a single cutoff vector. Take \(h_p(s)=\sin(2\pi p s)/(2\pi p)\) on one coordinate. At \(s=0\) every derivative is one despite uniform convergence to zero. For two coordinates of a response vector, alternating opposite vectors can average to zero without either being small. ARGUED. A nonnegative scalar defect with a strictly small convex average would instead certify at least one small member. A calibrated family and such an average are missing.
