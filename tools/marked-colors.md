---
name: Auxiliary species for marked paths in one thermal slab
does: Convert a positive marked-kernel majorant into an enlarged partition ratio with a spatially localized attractive field.
use_when: Removing interactions on marked paths is favorable but naive label counting or the norm of the color map is extensive.
kind: comparison
field: Positive-temperature Bose gases
status: proved
checked: Codex checked the embedding, single symmetrization and Schatten exponents. Event-specific kernel and free-energy estimates not checked.
source: OpenAI math, [§6, colored operator](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/A-density-uniform-condensate-bound-for-dilute-Bose-gases-September-27-2026/build/sections/atypical.tex#L136-L229), [§5, auxiliary colors](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Bose-Einstein-condensation-at-positive-temperature-in-the-dilute-hard-sphere-gas-October-5-2026/build/sections/slab.tex#L415-L552), [§5, occupation sectors](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Bose-Einstein-condensation-at-positive-temperature-in-the-dilute-hard-sphere-gas-October-5-2026/build/sections/slab.tex#L682-L769)
found: 2026-12-22
---

## Statement

**PROVED · Reduction.** On a bounded volume consider $N$ identical bosons, Hamiltonian $H$ with positive-time heat traces and nonnegative labeled kernels, $0<\delta<\beta,\ Z=\operatorname{Tr}_{\rm sym}e^{-\beta H}>0$. Let a nonnegative marked slab kernel $K$ be integrated against the symmetrized outer heat kernel at time $\beta-\delta$, divided by $Z$, yielding $M$. Take finitely many auxiliary one-particle domains $O_j$, bounded real Lipschitz $p_j$ supported there and $\eta_j\ge0$. On the enlarged symmetric space let $\mathbb H$ retain the original interactions on original labels, with free marked species of Dirichlet kinetic coefficient $c_j$ and constant energy $m_j$. Assume the hypotheses of the [heat sandwich](heat-sandwich.md) with maximal coefficient $c_*$. Define
$$
 vf=(f,(\sqrt{\eta_j}p_j f)_j),\quad V=v^{\otimes N},\quad
 a(x)=\tfrac12\log(1+\sum_j\eta_j p_j(x)^2).
$$
Assume the enlarged sectors allow every marked replacement on the original domain, using isometric zero extension for position variables if needed. Assume the labeled kernel of $V^*e^{-\delta\mathbb H}V$ majorizes $K$ pointwise and the construction intertwines permutations. Then
$$
 M\le\left(\frac{\operatorname{Tr}_{\rm sym,enlarged}
 e^{-\beta[\mathbb H-\sum_i(2a/\delta+c_*|\nabla a|^2)(x_i)]}}{Z}\right)^{\delta/\beta}.
$$

## Why it works

**PROVED.** Expand the product of marked factors as a sum over subsets. For repulsion, omit interactions incident to marked particles. Dominate each marked one-body bin by a heat kernel with endpoint factors $\sqrt{\eta_j}p_j$ and a penalty $e^{-\delta m_j}$. This is one way to supply the kernel premise.

**CHECKED.** Only the outer trace inserts a permutation projector. Schatten Hölder with exponents $\beta/(\beta-\delta),\beta/\delta$ cancels the outer trace against the denominator except for power $\delta/\beta$. With $A=\sum a(x_i)$, $e^{-A}V$ is an isometry since the squared factors sum to $e^{2a}$ at each coordinate. Min–max for its compression bounds every positive trace power by that of the sandwich. Grouping symmetric sectors by occupation numbers gives one tensor product of symmetric spaces per occupancy, with no further multinomial factor.

## Limits

**CHECKED.** Pointwise positivity is essential to the initial comparison. Species gaps must cover removing an original particle, and the induced attraction must be affordable. For example $2a\le\sum\eta_j p_j^2$ and $|\nabla a|^2\le\sum\eta_j|\nabla p_j|^2$ by Cauchy–Schwarz. Infinitely many species need a summability or truncation argument.

## Tried on

- **ARGUED · Yang–Mills (2026-12-22), untested.** Try labels for bad blocks in one slab before integrating links. First check if a positive labeled kernel dominates all marked insertions with constants summable over physical blocks. Deleting a Wilson weight bounded above by one is cheap pointwise but can have a large partition ratio. No such ratio is controlled here.
- **ARGUED · Dilute Bose critical temperature shift (2026-12-22), open.** Compare the required marked-species gap with the chemical potential cost at the critical scale.
