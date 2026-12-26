---
name: Bounded density splitting for noisy channels
does: Decompose a prior into comparable priors on each of which every centered signal has small explained variance.
use_when: The observation channel has bounded pairwise relative entropy but fails a desired contraction test on the original prior.
kind: concentration
field: Probabilistic combinatorics
status: proved
checked: Codex checked the first and second variations and derived the mixture penalty.
source: https://hexagonmath.org/2612.08221v1 §8, Gaussian observations and bilinear forms, first lemma
found: 2026-12-26
---

## Statement

PROVED. Let $A$ have a finite alphabet and prior $\pi$. Given $A=a$ let $W$ have positive density $K_a$ with respect to one common measure. Suppose $D(K_a\Vert K_b)\le2S$ for every ordered pair, $S>0$. There exists a finite label $L$ independent of $W$ given $A$, such that every positive-weight posterior $\nu_l$ satisfies
$$e^{-8S}\pi\le\nu_l\le e^{8S}\pi,\qquad
\operatorname{Var}_{\nu_l}(E[f(A)\mid W])\le\tfrac14\operatorname{Var}_{\nu_l}f$$
for every real $f$. The same contraction holds for independent products of the conditioned channels.

## Why it works

PROVED. Write $K\nu=\sum\nu_a K_a$. Maximize the average of $D(K\nu\Vert K\pi)-D(\nu\Vert\pi)/4$ over mixtures with barycentre $\pi$. Compact convex hull gives finite attainment. At a missing input coordinate the entropy gain has infinite derivative, while the output derivative is finite by the pairwise bound.

CHECKED. Differentiate with respect to joint masses for a fixed input, moving mass between labels. This gives $\frac14\log(\nu_l(a)/\pi(a))=c_a-D(K_a\Vert K\nu_l)$. Differences are bounded by $2S$ on the right and averaging gives the density bounds. Splitting one posterior into $(1\pm t f)\nu_l$ for mean-zero $f$ has nonpositive second variation, exactly the variance inequality. Independent products follow by orthogonal tensor decomposition into constants and their complements.

## Limits

CHECKED. Revealing the label can only improve prediction. Consequently
$$\operatorname{Var}(E[f\mid W])\le \tfrac14\operatorname{Var}f+\tfrac34\operatorname{Var}(E[f\mid L]).$$
The second term is indispensable. Comparability alone gives a contraction factor $1-\tfrac34e^{-8S}$ by minimizing squared error about a constant within each label. I did not verify the later matrix restriction and Ramsey upper bounds.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED — open only after coarse graining. Use a finite gauge-invariant boundary alphabet and bound the label variance independently of the mesh for propagation across a fixed physical slab. Test the largest centered singular value of the input-to-label map, including flux sectors. A value tending to one destroys this route unless the within-label bound improves elsewhere. If the pairwise entropy bound grows without limit, the density-only estimate loses its uniform gain. See the binary channel test. The abstract lemma is equally valid for abelian channels.
