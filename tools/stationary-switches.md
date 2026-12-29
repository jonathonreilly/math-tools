---
name: Keeping every switch inside a set by conditioning on its intermediate point
does: Bounds survival of a prescribed sequence of difference steps with only one density factor per step.
use_when: Each move is a random right translation followed by an independent reverse translation.
kind: local-to-global
field: Probability and geometric group theory
status: proved
checked: Codex derived the stationary conditioning improvement by checking both marginals and the path likelihood.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/quasi-isometric-recognition-of-virtually-polycyclic-groups-September-24-2026/paper.pdf §4.2–4.3, backward recurrence and restricted products
found: 2026-12-28
---

## Statement

**PROVED** in the paper by a backward threshold argument. Let $J$ be second countable, locally compact and unimodular with Haar measure $\mu$. Take $S\subset Q$ Borel of positive measure in a compact $Q$, $a=\mu(S)/\mu(Q)$. For $1\le j\le h$ let $\sigma_j$ be compactly supported probabilities, $\mu(Q\operatorname{supp}\sigma_j)\le D_j\mu(Q)$. From $x$ independently multiply on the right at step $j$ by $s_jt_j^{-1}$, $s_j,t_j$ independent with law $\sigma_j$. Write $p(x)$ for the chance every landing is in $S$. The paper constructs nested $S_0\subseteq\cdots\subseteq S_h=S$ of relative masses $a_j$ with $a_{j-1}\ge a_j^2/(2D_j)$ and step success into $S_j$ at least $a_j/(2D_j)$ from every point of $S_{j-1}$.

**CHECKED** stronger integrated version, without the per-step pointwise guarantee. For a uniform Haar start on $S$,
\[
 \mathbb E p(X)\ge\prod_{j=1}^h a/D_j .
\]
For any $0<\delta<1$, a fraction at least $1-\delta$ of starts have $p(x)\ge \exp[-\delta^{-1}\sum_j\log(D_j/a)]$. This works for varying $h$. A subexponential loss on scale $r$ needs only $\sum_j\log(D_j/a)=o(r)$ at fixed $\delta$.

## Why it works

**PROVED.** For a subset $A$, the integral over $A$ of the one-step return probability is the squared $L^2$ norm of $z\mapsto\int1_A(zt^{-1})\,d\sigma_j(t)$. Its support and integral give the lower bound by Cauchy. Cut at half the resulting mean and work backward.

**CHECKED.** Instead use $A=S$ throughout. Draw $s_j$ as usual, put $z=xs_j$, and draw $t_j$ conditioned on $zt_j^{-1}\in S$. The normalizer is $q_j(z)=\int1_S(zt^{-1})d\sigma_j(t)$. Under a uniform start the density of $z$ is $q_j/\mu(S)$. Thus $q_j=0$ is null and the new landing is uniform again, by cancelling $q_j$ and changing variables $z\mapsto zt_j^{-1}$. This works even for singular step laws.

On successful original paths the likelihood relative to this stationary construction is $\prod_j q_j(z_j)$. Moreover
\[
 \mathbb E_{\rm cond}(1/q_j(z_j))=
 \mu\{q_j>0\}/\mu(S)\le D_j/a .
\]
Jensen bounds the mean of $-\log q_j$ by $\log(D_j/a)$. Apply Jensen again to the exponential of the summed log likelihood. For the many-start version apply Markov to the conditional expected total negative log given the start, then Jensen for that start. If the budget is zero the cost vanishes almost surely.

## Limits

No uniform result at a specified exceptional start. The two legs need the same step law and the intermediate variable must be retained. Conditioning the endpoint alone usually destroys stationarity. On a compact group with uniform steps and $Q=J$ the average bound is exact, $a^h$.

## Tried on

- **ARGUED · Yang–Mills (2026-12-28), open only as an auxiliary test.** A Gibbs update with the outside variables held fixed has the same two-leg structure, with the outside as the shared intermediate variable. Check whether admissible paired configurations have conditional return cost summable over a seam. A fixed positive cost per patch kills the budget. Return alone supplies no exchange of endpoints and has no non-Abelian selectivity.
- **PROVED · Quasi-isometric rigidity (2026-12-28), worked with the paper’s weaker estimate.** Sample normalized generator differences through a fixed number of switches. A density upper bound yields parameter volume, then [polynomial image volume](restricted-polynomial-volume.md) yields endpoint volume.
