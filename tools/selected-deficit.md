---
name: Reaching a fixed particle sector by noisy counts and deletion
does: Deduce an energy bound at a prescribed particle number from uniform estimates for near-minimizers across sectors.
use_when: Energy estimates start at the minimum over particle numbers and applying them directly at neutrality would be circular.
kind: local-to-global
field: Coulomb ionization
status: proved
checked: Codex checked the event inclusions, tail conversion and averaging of the slice energy. Conditional field estimates and the initial deficit remain inputs.
source: OpenAI math, [§12, harmonic control and inner deficit](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Uniform-excess-charge-for-Coulomb-molecules-and-the-outer-radius-of-neutral-atoms-September-24-2026/build/sections/12-neutral-sectors.tex#L17-L140), [§12, bounded offset](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Uniform-excess-charge-for-Coulomb-molecules-and-the-outer-radius-of-neutral-atoms-September-24-2026/build/sections/12-neutral-sectors.tex#L141-L253)
found: 2026-12-22
---

## Statement

**PROVED · Abstract reduction.** Let $E_j$ be nonincreasing sector energies bounded below by $E=\inf_j E_j$. A localization of a global minimizing state gives random core size $n_c$ and normalized slice energy $e_X\ge E_{n_c}$. Fix an integer $Z\ge1$ and $q=Z-n_c$. Suppose
$$
 \mathbb E q\ge d>0,\qquad \mathbb E(e_X-E)\le B.
$$
On an enlarged probability space suppose $q\le Y\le F$ where $Y$ is observable with noise and $F$ is a raw configuration functional. At every $\lambda\ge0$ with $p=\Pr(Y>\lambda)>0$, assume the raw conditional law is realized by a normalized state of offset $\delta\le C\log^5(e/p)$ above $E$. Every such state must satisfy $\mathbb E F\le C'(1+\sqrt\delta)$. Then, for $A=C'(1+\sqrt C)>0$,
$$
 0\le E_{Z-1}-E\le B\,e\, A^2\Gamma(6)/d^2 .
$$
**CHECKED.** The constant is explicit here. The manuscript uses a uniform unspecified constant.

## Why it works

**CHECKED.** On the realized law $F>\lambda$, hence $\lambda\le A\log^{5/2}(e/p)$ and $p\le e\exp[-(\lambda/A)^{2/5}]$. Integrating $2\lambda p$ bounds $\mathbb E q_+^2$ by $e A^2\Gamma(6)$. Cauchy–Schwarz gives $\Pr(q>0)\ge d^2/\mathbb E q_+^2$. On that event integrality and monotonicity imply $e_X\ge E_{Z-1}$. The remaining slices all have nonnegative offset.

**PROVED · How the sandwich is obtained.** Keep every particle within radius $t$ and delete every particle beyond $2t$ with a smooth square partition. Count the noisy positions inside $t/2$, using displacement below $t/8$. Subtract this count from $Z$ to get $Y$. Every counted particle is core, and every raw particle within $t/4$ is counted. Use $F$ equal to $Z$ minus that innermost raw count and apply [event energy](event-energy.md). For the energy budget, retain the repulsion of just those innermost particles. Reveal each exterior shell by a separate cut on the original state. Its recorded count and the conditional positive field supremum have product of $L^2$ norms bounded by $C_t(1+j)2^{-j}$ on shell $[2^jt,2^{j+1}t)$. This sums even when the unconditioned attractive energy is large.

## Limits

**CHECKED.** No independence between the cut and the observed event is required once both order inequalities hold. The realized-state estimate must control arbitrary offsets, since very rare events have large costs. An average deficit alone can come from rare large positive values. A bound already requiring the desired neutral energy would be circular.

## Tried on

- **ARGUED · Yang–Mills (2026-12-22), no direct use.** Electric center labels lack this monotone particle order. Check that every favorable slice forces the chosen energy inequality before trying the event argument.
- **ARGUED · Molecular ionization conjecture at fixed nuclear count (2026-12-22), untested.** Try a count in a union of inner balls. First test summability of the conditional exterior field across nuclear clusters uniformly in their separation.
