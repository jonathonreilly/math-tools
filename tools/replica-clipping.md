---
name: Residual transfer through clipping and averaging
does: Turn an approximate coupled fixed point into a controlled fixed point of its mean.
use_when: A contraction mixes copies before a common displacement and nonlinear projection.
kind: comparison
field: Fixed point theory
status: proved
checked: Codex obtained a joint squared bound from orthogonality and checked the gap loss.
source: https://github.com/openai/math/blob/25d68c071b/preprints/The-PCP-for-PPAD-conjecture-a-quasilinear-reduction-September-25-2026/paper.pdf §6, clipping and replica means
found: 2026-12-26
---

## Statement

PROVED for componentwise clipping. CHECKED Hilbert space version. Let $J$ be orthogonal projection onto a closed subspace $M$, $A$ bounded linear and identity on $M$, and $\|Az\|\le(1-\kappa)\|z\|$ on $M^\perp$, $0<\kappa\le1$. Let $P$ be nonexpansive with $P(M)\subset M$, $c\in M$, $F=P(AX+c)$ and $E=\|X-F\|$. Then
$$\|(I-J)X\|^2+\|JX-P(JX+c)\|^2\le (E/\kappa)^2.$$
The paper bounds each norm separately. For replicas use RMS norm, $J$ the componentwise replica mean, and the same clipping interval for all copies of a component.

## Why it works

CHECKED. Put $g=P(JX+c)\in M$. Then $\|X-g\|\le E+(1-\kappa)\|(I-J)X\|\le E+(1-\kappa)\|X-g\|$. Square and resolve orthogonally. This also permits $c$ chosen from $JX$ after $X$ is known.

## Limits

The loss is attained with $P=I$, $c=0$, $A=J+(1-\kappa)(I-J)$ and $X\perp M$. The proof never commutes clipping through the mean. Estimating $E$ is separate. I did not check the full robust decision gadget.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED. No direct gap use. For a proposed replica iteration compare the gap of its averaging step with the gap needed for the physical mean. Even perfect synchronization allows every mean when the displacement vanishes.
