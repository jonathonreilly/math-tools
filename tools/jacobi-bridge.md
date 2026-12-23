---
name: Common Jacobi bridge for angular polarization
does: Obtains strict angular order for a fourth-order Green kernel from a scalar diffusion clock.
use_when: All angular modes have the same radial generator and potentials proportional to one function.
kind: comparison
field: Elliptic PDE
status: proved
checked: CHECKED by Codex, modal reassembly, positive resolvent mixture and reflection algebra by hand
source: https://arxiv.org/pdf/2612.32711v1#page=35 (Lemma 6.2, Theorem 6.1, Appendix B pp. 74–82)
found: 2026-12-22
---

## Statement

PROVED. For real $M>N\ge5$ with $N$ integer, $\rho=(M-1)/(N-1)$, on $(-1,1)\times S^{N-1}$ take the probability measure proportional to $(1-y^2)^{(M-2)/2}dy\,d\sigma$ and the Friedrichs operator
$$L=-(1-y^2)\partial_{yy}+My\partial_y-\rho(1-y^2)^{-1}\Delta_S.$$
For $c_1=M(M-2)/4$, $c_2=(M+2)(M-4)/4$, the kernel of $[(L+c_1)(L+c_2)]^{-1}$ is strictly increasing in $z=\theta\cdot\phi$ for interior radial endpoints and $-1<z<1$. Sorting the values of any nonnegative $g\in L^{2M/(M+4)}$ across a common angular reflection, larger on the chosen hemisphere, increases its inverse quadratic form weakly. Equality requires the original pair differences to have one sign almost everywhere on that hemisphere across all radii.

## Why it works

PROVED with CITED Feynman–Kac and spherical heat kernel inputs. Condition on the radial diffusion bridge $Y$ over time $t$. Every spherical eigenvalue $\lambda$ contributes $e^{-\lambda A}$ with the same $A=\int_0^t\rho/(1-Y_s^2)\,ds$. Sum modes before comparison. This gives the radial heat kernel times the expected spherical heat kernel at time $A$, strictly increasing in $z$.

CHECKED. An alternative positive time weight for the inverse is $(e^{-c_2t}-e^{-c_1t})/(c_1-c_2)$ by partial fractions. For two reflection pairs the gain is half the near-minus-far kernel difference times $|uv|-uv$ for pair differences $u,v$.

## Limits

The clock is unbounded near the poles. Appendix B truncates it and controls the limit. I did not check all derivative bounds or the later rigidity argument. Positivity alone gives no rate.

## Tried on

- Yang–Mills (2026-12-22) — ARGUED, untested. In SU(2) class angles test whether the conditional angular operator given radial variables has a single Casimir clock. Two noncommuting staples can leave orientation-dependent transport. If adjusting the angular endpoints changes the radial law or mixes modes, this comparison stops.
