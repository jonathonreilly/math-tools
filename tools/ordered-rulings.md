---
name: Preserving two rulings in a local product
does: Upgrade local triviality of a variety to simultaneous triviality of two projective bundle maps and a polarization.
use_when: The unmarked fibers are isomorphic but an isomorphism might exchange two contractions.
kind: local-to-global
field: Algebraic geometry
status: proved
checked: CHECKED by Codex by comparing fiber dimensions, contracted lines and the evaluation map
source: https://arxiv.org/pdf/2612.40882 Proposition 3.6 and Theorem 3.7, p. 19
found: 2026-12-26
---

## Statement

PROVED, stated after obtaining the unmarked product. Let a smooth projective family over a connected smooth complex variety $U$ be identified with $F\times U$, $F$ smooth connected projective with torsion-free Picard group. Suppose it has two projective bundle maps over $U$ to smooth projective families $S_\pm$, and a line bundle $L$ whose restriction on each fiber is an $r$-th root of $K_F^{-1}$, fixed $r>0$. Each map is isomorphic over $U$ to its ordered projection on one chosen fiber times the identity. The line bundle differs from its constant version only by pullback from $U$.

## Why it works

CHECKED. Pull back a relatively ample line bundle from one target. Its degree on every fixed line of the chosen ruling is zero at the chosen point, hence zero throughout the connected base. Thus each constant projective fiber is contracted everywhere, and equality of dimensions and irreducibility give equality of the fibers. CITED rigidity gives the target identification. Repeat separately. The ratio of the two polarizations is fiberwise torsion, hence trivial. CITED cohomology and base change gives a line bundle as its direct image, and evaluation is an isomorphism on each fiber.

## Limits

ARGUED. The product can be étale local in the application. This provides no global trivialization of the family. I did not verify the algebraic Fischer–Grauert theorem used to obtain that product.

## Tried on

- Yang–Mills (2026-12-26) ARGUED · No use seen. The derived equivalence conjecture for K-equivalent smooth projective varieties is a natural application when transporting fiberwise constructions. Descent of the kernels remains an additional issue.
