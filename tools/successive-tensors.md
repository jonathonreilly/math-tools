---
name: Tensor nilpotence for a sequence of different maps
does: Turn vanishing on every derived residue field into exact vanishing of some finite consecutive tensor product.
use_when: Each new test kills every point but may see a different infinitesimal neighborhood.
kind: local-to-global
field: Derived algebra and automorphic forms
status: proved
checked: CHECKED by Codex for triangle order, localization and the absence of a ring-independent exponent.
source: https://github.com/openai/math/blob/25d68c071b/preprints/Global-Arthur-Enhancements-of-Cuspidal-Excursion-Parameters-October-5-2026/manuscript.pdf §8, noetherian induction for successive tensor products
found: 2026-12-26
---

## Statement

**PROVED.** Let $S$ be commutative Noetherian and $v_i:D_i\to S$ in $D(S)$ for $i\ge1$. Each $D_i$ is bounded above and pseudo-coherent (representable here by a bounded-above complex of finite projectives). Suppose all $v_i\otimes^{\mathbf L}\kappa(\mathfrak p)$ are zero as maps, for every prime $\mathfrak p$. For every bounded complex $K$ with finite cohomology modules and every $a\ge1$, some $b\ge a$ satisfies
$$(v_a\otimes^{\mathbf L}\cdots\otimes^{\mathbf L}v_b)\otimes^{\mathbf L}1_K=0.$$
This includes $K=S$. No perfectness or repetition of the source is required.

## Why it works

**CHECKED.** In a triangle $K_1\to K\to K_2$, first kill $K_2$. The resulting map into $K$ factors through $K_1$. The next block kills $K_1$ and slides across that factorization by naturality. At each generic point of the support the cohomology has finite length, so this argument reduces to residue fields. Use the longest of finitely many initial blocks. Its map $z$ vanishes at all those generic points. Hom localizes because a bounded target sees only finitely many finite projective source terms per degree. Prime avoidance supplies $s$ annihilating $z$ and missing every generic point. Factor $z$ through the fiber of $s:K\to K$. That fiber has strictly smaller closed support, so Noetherian induction supplies the next block.

**PROVED application.** On a putative boundary a flag splits a structure-sheaf unit on each fiber, killing the arrow from its fiber. Taking different places consecutively forces vanishing, while a single cuspidal quotient detects the product. The shtuka comparison and that geometric detection were not independently verified.

## Limits

**CHECKED.** Multiplication by $t$ over $k[t]/(t^m)$ needs exactly $m$ factors for $K=S$. No dimension-only exponent follows. The library’s support-powers lemma counts charts in equivariant KK-theory and uses a single repeated arrow.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED, failed as a uniform bound. Let $m$ grow with the cutoff in the test above. Exact fiber vanishing alone cannot bound physical time.
- Tensor triangular telescope conjectures (2026-12-26) — ARGUED, untested. Check localization of Hom first for noncompact sources.
