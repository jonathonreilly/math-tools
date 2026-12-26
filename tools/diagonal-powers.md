---
name: Killing projective monodromy by separate tensor powers
does: Replace a moving highest line by a power whose pointwise projective stabilizer acts trivially on the new local system.
use_when: A period quotient must forget a scalar kernel while retaining rational descent.
kind: rigidity
field: Hodge theory and representation theory
status: proved
checked: Codex verified scalar propagation, the exponent test and the obstruction from mixed tensors.
source: [Manuscript](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Projective-Hodge-lines-and-ordinary-Iitaka-subadditivity-September-27-2026/paper.pdf) §8, integral tensor replacement [TeX lines 180–275](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Projective-Hodge-lines-and-ordinary-Iitaka-subadditivity-September-27-2026/build/sections/08-integral.tex#L180-L275)
found: 2026-12-22
---

## Statement

PROVED. On a smooth connected complex algebraic variety let $V$ be a rationally polarized integral pure variation with highest filtration piece a line $L$. On the universal cover use flat coordinates. There is another such variation with highest line $L^{\otimes b}$ in which every monodromy element preserving **each** moving highest line projectively acts as the identity. On a smooth projective compactification with simple normal crossings the rational parabolic top line is raised to the same power.

## Why it works

CITED inputs in §8 include semisimplicity and the fixed-part theorem. Use the complex monodromy isotypic decomposition. The primitive central projectors have Hodge type zero, so the top line belongs to a single block. Retain this block and its rational conjugates, giving rational rank $R$. Put
$$
 b=\mathrm{lcm}\{q\ge1:\varphi(q)\le R\},\qquad W=\bigoplus_{j\ {\rm retained}} V_j^{\otimes b}
$$
with $\varphi$ Euler's totient. The direct sum descends by Galois invariance. Restrict the tensor polarization and intersect with the tensor lattice.

CHECKED. The connected line image fixed by an element lies in one projectivized eigenspace. Its span is invariant under the whole group by equivariance. In an isotypic $E\otimes M$ it contains a copy of $E$, hence scalar action there forces scalar action throughout that block. Conjugates inherit scalar action, possibly by different scalars. This preserves a fixed Hodge filtration, so the element lies in a compact isometry group intersected with a lattice automorphism group, hence has finite order. Each eigenvalue order has cyclotomic degree at most $R$. Taking separate powers kills all of them. A lift fixing the new lines fixes the old by injectivity of the Veronese map. Only the first block attains the highest filtration index.

## Limits

CHECKED. Even powers kill both signs on separate blocks, yet a mixed tensor with one minus sign and all other signs positive survives with sign minus. The rank cost is $\sum_j(\dim V_j)^b$. I did not reprove the Hodge decomposition inputs or parabolic extension compatibility.

## Tried on

- Yang–Mills (2026-12-22) — ARGUED no direct use. Dropping mixed sectors would change a full transfer trace. Test with one negative and one positive central character.
- Period-map descent in generalized abundance — ARGUED, untested beyond the projective setting.
