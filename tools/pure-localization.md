---
name: Unbounded formality by localizing one automorphism
does: Recovers a graded complex from cohomology even with infinitely many nonzero degrees.
use_when: One symmetry acts by a distinct prescribed scalar in every cohomological degree.
kind: algebraic
field: Geometric representation theory
status: proved
checked: CHECKED by Codex the localization zigzag and graded tensor calculation, without checking coherent enhancement.
source: https://arxiv.org/pdf/2612.41033v1 §4.1 Lemma 4.5 and §4.2 Prop. 4.6, pp. 14–15
found: 2026-12-26
---

## Statement

**PROVED.** For a field $k$ and $\lambda\in k^\times$ of infinite multiplicative order, take the full subcategory of complexes with a $\mathbb Z$-action in the derived sense on which the generator acts as the scalar $\lambda^i$ on $H^i$ for every integer $i$. With tensor over $k$ and diagonal action, cohomology identifies it symmetric monoidally with graded $k$-vector spaces (Koszul symmetry). The inverse puts degree $i$ in cohomological degree $i$ with that action and zero differential.

## Why it works

**CHECKED.** Regard the object as a complex of $k[t,t^{-1}]$-modules. Localize at each $(t-\lambda^i)$. Exactness leaves only $H^i$, canonically via truncation, since all other annihilators become units. Both arrows
$$K\longrightarrow\prod_i K_{(t-\lambda^i)}\longleftarrow\bigoplus_i K_{(t-\lambda^i)}$$
are quasi-isomorphisms. Module products are exact and only one factor contributes in each degree. The inverse respects tensor by $\lambda^i\lambda^j=\lambda^{i+j}$ and the field Künneth formula. The paper applies this to graded morphisms of generators before stable completion.

## Limits

Scalar action matters. A Jordan block need not be its scalar semisimplification. Finite multiplicative order causes repeated weights. I did not reconstruct the higher categorical coherence, geometric purity or the truncated unit constraints.

## Tried on

- ARGUED · Yang–Mills (2026-12-26) — No direct use. A transfer operator with the required prescribed weights would already encode rigid spectral information. Engineering dimensions do not supply such an action on time evolution.
