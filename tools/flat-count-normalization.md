---
name: Flat gauge counts with the global gauge factor retained
does: Convert a flat finite-group state sum to a representation count and isolate the exact volume-independent contribution.
use_when: Local normalization cancels in a box comparison but holonomy sectors can remain.
kind: counting
field: Four-manifold invariants and lattice gauge theory
status: proved
checked: CHECKED by Codex by tree gauge fixing and a commuting-quadruple count. Categorical Kirby evaluation was not replayed.
source: https://github.com/formal-math-library/quantum-topology/blob/4934c65b02a1a91fbdcd7ddc4a69bfd1e335ccbf/wiki/papers/barenz-barrett-dichromatic.html §§3 and 7, BA 6.19, BA 6.21–24 and §8
found: 2026-12-28
---

## Statement

**PROVED** BA 6.24. On a connected closed oriented smooth four-manifold \(M\) with base point, the dichromatic invariant over \(\mathbb C\) for a finite group \(G\), from \(\operatorname{Rep}(G)\) with identity twist into the Drinfeld centre of trivially associated \(G\)-graded vector spaces by the unit-degree inclusion, with the double twist from the canonical pivotal structure, is
\[
h_G(M)=|\operatorname{Hom}(\pi_1(M),G)|.
\]
The inclusion places the representation in identity degree with its group action furnishing the half-braiding. This counts actual homomorphisms before conjugacy.

**CHECKED** lattice version, with different normalization. On a finite connected cell complex with \(v\) vertices and \(e\) edges, take independent uniform edge elements, inverses on reversed edges and one indicator of ordered holonomy 1 on each face. Then
\(Z_{\rm flat}=|G|^{v-1-e}h_G\), where \(h_G\) is the same count for the complex.

## Why it works

**PROVED** outline. A braid evaluation gives a power of the group order times strand colourings. The closure relations and killed framing parallels present the manifold group. The normalizing powers cancel. The choice of modular target is essential.

**CHECKED**. On the lattice, fix a rooted maximal tree. There are \(|G|^{v-1}\) freely chosen tree labels. The unique vertex transformation equal to 1 at the root setting these labels to 1 leaves one generator per remaining edge, with precisely the face relations. Divide by \(|G|^e\). Unrestricted conjugation at the root would change this normalization.

## Limits

Finite group, exact flatness, trivial cocycle. Neither a small-curvature Wilson weight nor the infinite-volume dynamics is included. This distinguishes a global entropy term from an extensive pressure.

## Tried on

- **CHECKED · Periodic four-dimensional flat model (2026-12-28).** On a cubical torus \(e=4v\), \(h_G\) counts ordered commuting quadruples. The box defect is exactly \(15\log(h_G/|G|)\). In the centreless group \(S_3\), every nonidentity tuple lies in one of three order-two subgroups or in the order-three subgroup, exclusively, by the centralizers. Hence \(h_G=1+3(2^4-1)+(3^4-1)=126\) and the defect is \(15\log21\).
- **ARGUED · Yang–Mills.** This kills an inference from noncommutativity and local flatness alone. Test any reduction retaining only commuting holonomies for its residual global factor. The calculation has no Wilson continuum implication.
