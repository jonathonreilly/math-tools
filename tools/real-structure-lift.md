---
name: Cohomology-preserving real structures
does: Adjoins a conjugation commuting with a Hermitian family without killing any mod-two cohomology classes.
use_when: Eigenvalues cross and a global eigenbasis would destroy the obstruction of interest.
kind: construction
field: Operator algebras and topology
status: proved
checked: Codex checked the transverse fiber pairing and the relative cup product argument
source: https://arxiv.org/pdf/2612.37307 Lemma 3 pp. 2–3 and Corollary 5
found: 2026-12-29
---

## Statement

PROVED. Let \(Z\) be compact Hausdorff, \(W\to Z\) a rank \(r\) Hermitian complex vector bundle and \(b=b^*\) a continuous endomorphism. Over \(z\) take all antiunitary involutions \(c\) on \(W_z\) commuting with \(b_z\), with the topology from the antilinear endomorphism bundle. The total space \(Z'\) is compact and projects onto \(Z\). Pullback on Čech cohomology with \(\mathbb F_2\) coefficients is injective in every degree. The same holds for the fiber product of such choices for an arbitrary family of pairs, each with its own involution.

## Why it works

PROVED. Classify the pair over the space of Hermitian endomorphisms of a tautological bundle on a finite complex Grassmannian. The incidence space of commuting conjugations is smooth there. A conjugation varies in \(U(r)/O(r)\), and a compatible operator varies in the real symmetric matrices. Its codimension in the enlarged space with all antilinear maps is \(2r^2-r\). Multiply its normal Thom class by the top Stiefel–Whitney class of the fixed real bundle.

CHECKED. At a diagonal matrix with distinct entries, real symmetric variations and commutators with imaginary symmetric matrices span the Hermitian directions. Thus the fiber is transverse. It is a torus of phases and each fixed line changes sign after one turn. The product of the \(r\) circle classes pairs to one. This gives the ambient Thom class of degree \(2r^2\), supported arbitrarily near incidence. After pullback, a class vanishing on incidence vanishes on a closed neighborhood by continuity. Its relative product with the supported class vanishes since the two relative sets cover the disk bundle. Thom injectivity finishes. Iterate finite products and pass to the Čech direct limit.

## Limits

ARGUED. No continuous section on the original base is implied. The rank-one circle bundle already warns against changing coefficients. I did not check the cited complex factor construction or completion.

## Tried on

- ARGUED · Yang–Mills (2026-12-29), no use seen. Preserving mod-two obstructions does not preserve Wilson integration or transfer spectra.
