---
name: Boundary flux controls visits of an odd focusing wave
does: Bound mean local mass uniformly over odd solutions by charging visits to a finite boundary momentum budget.
use_when: A compactness limit exists only on finite time blocks and can change from block to block.
kind: decay-and-gaps
field: Nonlinear dispersive PDE
status: proved
checked: CHECKED by Codex by integration by parts, the boundary distribution and the visit-counting argument.
source: https://doi.org/10.5281/zenodo.25650369 §§9.3–9.4, Lemma 9 and (9.9)–(9.11), pp. 26–28
found: 2026-12-26
---

## Statement

**PROVED.** Let $i z_T=\tfrac14 z_{XX}+6|z|^2z$ on the real line, $z$ odd in $X$. For $M,R,\lambda>0$ there exists $\kappa>0$ such that every $C([-1,1];H^3)$ solution with $\sup_T\|z(T)\|_{H^1}\le M$ and $\int_0^R|z(0,X)|^2\,dX\ge\lambda$ satisfies
$$
\int_{-1}^1 |z_X(T,0)|^2\,dT\ge\kappa.
$$
Every global odd $H^1$ solution bounded by $M$ obeys on each finite interval $I$ of positive length
$$
\frac1{|I|}\int_I\int_0^R |z|^2\,dX\,dT\le\lambda+C(M,R,\lambda)/|I|.
$$

## Why it works

**CHECKED.** For smooth data, the derivative of $\Im\int_0^\infty\bar z z_X$ equals $-|z_X(T,0)|^2/4$. Indeed the integral becomes the boundary difference of $|z_X|^2/4+3|z|^4$, with zero Dirichlet value. Momentum has modulus at most $M^2$, giving total trace cost at most $8M^2$. Each time with mass $\ge\lambda$ costs $\kappa$ in its centered interval of length two. Fubini bounds the measure of such times by $16M^2/\kappa$, so smooth solutions allow $C=16M^4/\kappa$.

**PROVED.** If observation vanished along a sequence, compactness in continuous local $L^2$ would retain the initial mass. Extend the right half by zero. The sole boundary source is $-z_X(T,0)\delta_0/4$ in $i\partial_T-\partial_X^2/4$, and vanishes in the limit. A Carleman weight $(X-L)^2-\beta T^2$, $L>R+3$, rules out this one-sided solution by absorbing the bounded cubic potential. Approximate odd rough data by smooth data with a common enlarged global bound. Only the averaged conclusion passes to rough data.

## Limits

No explicit modulus in $\lambda$ or pointwise decay follows. Without oddness the half-line momentum carries other boundary terms. I did not reconstruct the entire kink modulation and second-harmonic estimates.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED, no direct use. A periodic slice has no absorbing Dirichlet endpoint. A conserved mode can persist with no one-sided flux, and a vanishing time average would still give no exponential rate.
- Asymptotic stability of the $\phi^4$ kink without parity (2026-12-26) · PROVED in this paper only at the level of the indicated time averages. Sparse late visits remain a test against pointwise convergence.
