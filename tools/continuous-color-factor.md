---
name: Keeping exclusion constraints on a continuous spectral factor
does: Turn a stationary labeling on algebraic points into a measurable labeling with almost-everywhere exclusions.
use_when: A dense discrete translation group acts but the original sample paths need not be measurable.
kind: local-to-global
field: Ergodic theory
status: proved
checked: Codex verified positivity of the factor, the zero-correlation calculation and both null-set transfers.
source: https://github.com/openai/math/blob/25d68c071b/preprints/The-Euclidean-plane-is-not-five-colorable-September-23-2026/paper.pdf §§2–4, wild character laws and transfer of colorability
found: 2026-12-26
---

## Statement

PROVED. Put $F=\overline{\mathbb Q}\cap\mathbb R$, $E=F(i)$, $K=\{u\in E:|u|=1\}$. Let a standard probability space carry a measure-preserving action of the discrete group $E\rtimes K$. Write $T_z$ for the translation Koopman operators. Suppose finitely many indicators $f_i$ partition unity, are fixed by rotations and satisfy $\langle f_i,T_u f_i\rangle=0$ for $u\in K$. There is a Lebesgue measurable coloring of $\mathbb R^2$ with those labels in which equal colors at $x,x+u$ occur on a null set for area times arc length. In ZFC this weak condition is equivalent to existence of an unrestricted proper coloring. No claim of a proper measurable coloring follows.

## Why it works

PROVED input from §§2–3. On the compact dual of $E_{\rm disc}$ a rotation-invariant probability giving zero mass to the characters $z\mapsto e^{i\xi\cdot z}$, $\xi\in\mathbb R^2$, is Haar. The paper passes to conditionally independent differences along a compact-factor tower, then uses [radial propagation](radial-propagation.md). I did not verify the entire relative singularity induction.

CHECKED transfer given this input. The vectors continuous in $L^2$ at translation zero form a closed subspace. Bounded members are closed under products and conjugation and truncations stay continuous, so the projection is conditional expectation. CITED spectral theorem and Bochner identify it with the continuous-character part by extending each continuous positive-definite coefficient. Thus $p_i$ obtained by projection stay nonnegative and sum to one. The residual spectral measure is rotation invariant and hence a multiple of Haar. It contributes zero at every nonzero translation. Cross terms vanish by invariance. Strong continuity gives zero projected correlation for every real unit direction.

## Limits

Use product-measurable versions of $T_xp_i$ by simple approximation on bounded sets. Integrate nonnegative products on successively larger balls and choose one sample satisfying all countably many assertions. Select the first positive coordinate a.e. Conversely, two density-one points of a class at distance one would yield collisions of positive product measure by perturbing the root uniformly in a disk of radius $h$ and direction independently within chord distance $h$. The second endpoint has density at most $1/(\pi h^2)$ in a disk of radius $2h$. Translate each finite configuration into the conull set and apply product compactness. For the forward implication from unrestricted coloring, average translates and rotations of its restriction to $E$ on the compact space of proper labelings using amenability.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED. No direct gap use. Removing a white spectral component preserves separated correlations, but says nothing about low frequencies in the continuous part. A massless continuous field already passes this test.
- Hadwiger–Nelson problem (2026-12-26) · ARGUED, open. Target six labels by seeking a contradiction in the weak formulation. The five-label interface classification does not immediately extend.
