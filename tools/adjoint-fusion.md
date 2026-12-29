---
name: A pairwise correction for fusing adjoint series
does: Computes the exact defect of summing nonlinear adjoint expressions when strands are identified.
use_when: Cross brackets agree in pairs, and their total transport under the two incident generators vanishes.
kind: algebraic
field: Quantum algebra and braid Lie algebras
status: proved
checked: CHECKED by Codex a direct many-index derivation by divided differences, independent of the full gluing claim.
source: https://arxiv.org/pdf/2612.40939v1 §5.1 Lemma-Definition 5.1, pp. 14–15 and Appendix B Lemmas B.2–B.3, pp. 44–45
found: 2026-12-26
---

## Statement

**PROVED** for the two-index calculation. **CHECKED** extension. In a complete separated filtered Lie algebra over a characteristic-zero field let $D_i=\operatorname{ad} x_i$ raise filtration and commute, for $1\le i\le n$. Suppose $D_j y_i=D_i y_j=t_{ij}$ for $i\ne j$, $(D_i+D_j)t_{ij}=0$ and $D_k t_{ij}=0$ for $k$ outside the pair. Put $D=\sum_i D_i$. For any formal power series $f$,
$$f(D)\sum_i y_i-\sum_i f(D_i)y_i
=\sum_{i<j}\left(\frac{f(z)-f(-z)}z\right)(D_i)t_{ij}.$$
In particular both $z/(1-e^z)$ and $z/(1-e^{-z})$ give exactly $\sum_{i<j}t_{ij}$. If diagonal symbols merge as $t_{\rm all}=\sum_i t_{ii}+2\sum_{i<j}t_{ij}$, then subtracting half the diagonal makes either expression additive under fusion.

## Why it works

**CHECKED.** Use the formal divided difference $(f(u)-f(v))/(u-v)$ at $(D,D_i)$ on $(D-D_i)y_i$. This last vector is $\sum_{j\ne i}t_{ij}$. On each summand replace $D$ by zero. The contribution from $i$ is $((f(z)-f(0))/z)(D_i)t_{ij}$. Add the $j$ term with $D_j=-D_i$ on that cyclic subspace. The even part cancels. For the two indicated series the odd part is $z/2$.

## Limits

No inverse operator is used. The quotient denotes a formal series. Commutation and the three-index annihilation are essential to this reduction. I did not verify the full Lie morphism or the mixed commutation claim in §7, which uses other kernels.

## Tried on

- ARGUED · Yang–Mills (2026-12-26) — Untested as a local algebraic simplification for adding boundary generators. Check $D_jy_i=D_iy_j$ and $D_kt_{ij}=0$ on three incident links first. Independent tensor factors give only the trivial zero correction. No estimate on the remaining holonomy integral follows.
