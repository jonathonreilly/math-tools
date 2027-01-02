---
name: Cancelling valuation residues by local tree cuts
does: Convert ridge orders into cycles whose signed weights vanish separately for each tree edge.
use_when: A logarithmic differential has real weights and local incidence paths live in trees although their union need not.
kind: rigidity
field: Hyperbolic geometry
status: proved
checked: Codex checked the local boundary, real normal-line argument and residue criterion by hand
source: https://arxiv.org/pdf/2612.35531v1 §2 Lemma 2.1, §§3–4 Lemmas 3.1–4.2 and Proposition 4.3, pp. 6–16
found: 2026-12-26
---

## Statement

PROVED in the flex setting. CHECKED sufficient form. Let an oriented finite closed simplicial pseudomanifold have dimension $d+1$, $d\ge1$, with oriented ridges $F$ of dimension $d$. Give each ridge a meromorphic function $q_F\ne0$ on a connected smooth projective complex curve and a real weight $a_F$. At each point label facets by graph vertices. Give $F$ a path from its negative to its positive incident facet label. Require that paths through each fixed $(d-1)$-face all lie in a tree subgraph. Let $c_{eF}$ be signed traversals of oriented edge $e$.

Suppose $\operatorname{ord}(q_F)=\sum_e c_{eF}s_{eF}$ there, and on each adjacency component of ridges traversing $e$, $a_Fs_{eF}$ is the integral of the same exact $d$-form over compatible oriented simplex maps (shared faces agree). Then $\sum_F a_F\,dq_F/q_F=0$.

## Why it works

CHECKED. Near one $(d-1)$-face, cut the local tree at $e$ and evaluate the head-side indicator on each facet label, or use zero if absent. Each coefficient is the indicator difference. The boundary at that face cancels by $\partial^2=0$ inside each facet. Thus $\sum_F c_{eF}[F]$ is a cycle, separately in each adjacency component. Stokes kills its integral. Sum to annihilate every residue. The finite divisor matrix is integral, so its real kernel is spanned by integer vectors. Each integer relation makes a product of powers divisor-free, hence constant. Differentiate logarithmically.

PROVED application. Facet lattices over $\mathbb C((s))$ containing a fixed face lattice split off that unimodular summand. The remaining ternary self-dual lattices form a tree. The rank-two ridge directions give paths of length equal to absolute phase order. At each crossing the determinant sign corrects the orientation. Reduced ridge vertices preserve the real hyperbolic Gram matrix. Normals to a shared face lie on one complex line with positive real squared lengths, so the proportionality scalar is real. This puts a component on one hyperbolic sheet with exact volume form.

## Limits

A residue test alone fails for general differentials of the first kind. The source's lattice classification, orientation normalization and treatment of degenerate facets by transported subdivision in §5 were not fully audited.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED. No direct use. A nonzero period on a local cycle already defeats the cut potential. Wilson log partitions have no supplied finite divisor matrix.
- Bellows problem in other constant-curvature settings (2026-12-26) · ARGUED. First test exactness of volume on the reduced target. A full sphere has a nonzero top period.
