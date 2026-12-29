---
name: Opposite adjoint drifts for a common defect
does: Make a quadratic error enter two identities with opposite signs and control it without an initial bound.
use_when: Two backward tests may change the weight but leave the endpoint observable unchanged.
kind: comparison
field: Viscous conservation laws
status: proved
checked: CHECKED by Codex for the drift algebra and a finite-error version of the absorption
source: https://arxiv.org/pdf/2612.40865 §6.4, (6.47), Lemma 6.3, (6.51)–(6.55), pp. 47–51
found: 2026-12-26
---

## Statement

PROVED asymptotically, CHECKED quantitative form. Let $b,w$ be real measurable fields, $e=b-w$, $\alpha\in\mathbb R$, $d=\pm1$. Suppose one scalar $R$ has both representations
$$R=\int [\alpha(b^2-w^2)-\omega_d e]\,d\mu_d+r_d,\qquad
\omega_d=\alpha(b+w)+d e,$$
with positive measures, finite integrals, $E_d=\int e^2d\mu_d<\infty$, and $|r_d|\le a+\epsilon E_d$ for $a\ge0,\ 0\le\epsilon<1$. Then $|R|\le a$ and $E_++E_-\le 2a/(1-\epsilon)$. In particular both errors vanish as $a\to0$ with $\epsilon$ bounded away from one.

## Why it works

CHECKED. Factor the difference of squares before choosing the drift. The integrand becomes $-de^2$. Thus $-a+(1-\epsilon)E_-\le R\le a-(1-\epsilon)E_+$. In the source, adding the mass balance and the test of a Burgers potential cancels an initial integral separately for each sign. The two adjoint densities are different. A transverse entropy estimate makes the leftover mixed term small relative to $1+E_d$.

## Limits

ARGUED. Both drifts must remain admissible, and the endpoint terms must agree. If $R_+\ne R_-$ add $|R_+-R_-|$ to the numerator in the sum bound. I did not check the resolvent inversion, adjoint PDE construction or full nonlinear estimates.

## Tried on

- Yang–Mills (2026-12-26) ARGUED · Worth testing after integrating out the interior of two Wilson slabs. Forward and reverse relative entropies have the right signs. First test the two expectations of the action change on swapping a seam. CHECKED failure for the raw seam in the batch coverage. Open for coarser comparisons with a common observable. Another target is asymptotic displacement for large viscous shocks of systems with nonintegrable tails.
