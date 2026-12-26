---
name: Exterior obstruction to local transport
does: Gives an upper gluing bound by a change of variables and a lower bound on its loss from any untouched marginal.
use_when: A surface mismatch dominates an overlap and one can change variables only near the surface.
kind: comparison
field: Measure transport
status: conditional
checked: Codex derived the change of variables, conditional bound and tangent identity by hand. No Wilson estimate validated.
source: Scan §§5, 9–10. Norm-preserving collar idea motivated by https://arxiv.org/pdf/2612.39955#page=10, Definition 2.4.
found: 2026-12-25
---

## Statement

CHECKED. Let $\nu$ be smooth product probability volume on a product of two compact boundaryless manifolds $X\times Y$ and let $a,b$ be strictly positive smooth real functions. Put $Q=a^2\nu/\|a\|_2^2$, $P=b^2\nu/\|b\|_2^2$. Let $\phi$ be a diffeomorphism fixing $y$, and $b_\phi=(b\circ\phi)\sqrt{d\phi^*\nu/d\nu}$. With $p=\log(\|b\|_2^2/\|a\|_2^2)$ and $U=-2\log(\langle a,b_\phi\rangle/\|b\|_2^2)$,
\[
 U-p\ge -2\log\int\sqrt{dQ_Y\,dP_Y}\ge0 .
\]
For a smooth flow from the identity with velocity $V$ tangent to $X$, the derivative of $\log b_\phi$ at zero is $\operatorname{div}_\nu(b^2V)/(2b^2)$ with conditional mean zero given $Y$ under $P$.

## Why it works

CHECKED. Pullback preserves the total squared norm and each squared norm along a fibre. Apply Cauchy–Schwarz on every fibre before integrating over $Y$. Equality at the first step requires proportionality on almost every fibre. The derivative follows by differentiating the Jacobian and integrating the divergence on each closed fibre.

## Limits

CHECKED. The untouched marginal may require the very partition function being bounded. Use it to reject a restricted trial, or bound it by a binary observation. If an event there has probabilities $u,v$, its affinity is at most $\sqrt{uv}+\sqrt{(1-u)(1-v)}$ for the full exterior law. Existence of an unrestricted transport gives no bound on its locality.

## Tried on

- Yang–Mills (2026-12-25) — ARGUED, open. Set $a,b$ to joined and unjoined spatial half-transfer kernels on the common link space. Keep the exterior fixed, try local link flows around both joins. A positive exterior affinity loss above the pressure budget kills the trial.
