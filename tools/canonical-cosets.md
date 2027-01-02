---
name: Canonical subgroup by coset entropy
does: Choose an equivariant cover of a finite set by minimizing a cost over subgroups with an adaptive search radius.
use_when: A useful small-doubling cover has arbitrary choices that break symmetry.
kind: algebraic
field: Additive combinatorics
status: proved
checked: CHECKED by Codex from the entropy chain rule, a disjoint packing and the extension argument, excluding the small-doubling estimate for the optimum.
source: https://arxiv.org/pdf/2612.35992v1 Proposition 6.2 and §6.3, pp. 22, 26–28
found: 2026-12-26
---

## Statement

PROVED (full group case). In a finite abelian group of exponent dividing $P\ge1$, take $X$ uniform on a nonempty set of size $N$. Write $M=\log_2 N$, $L=\max(1,\lceil\log_2 P\rceil)$, $\kappa=\log_2(|\mathrm{supp}(X-X')|/N)$ for an independent copy $X'$. For a subgroup $A$, let $Y_A=X\bmod A$. The cost
$$\Psi(A)=2H(Y_A)+\log_2|A|-M$$
has a **greatest** minimizer $A_*$ under inclusion. With $\psi=\Psi(A_*)$,
$$|\log_2|A_*|-M|\le\psi,\qquad |\mathrm{supp}(Y_{A_*})|\le2^{\psi+\kappa}.$$
It is preserved under transport by group isomorphisms carrying the sets onto one another. Start at $U=0,t=1$. Choose a lowest-cost overgroup of $U$ of log index at most $t+L$, including $U$, maximizing order on ties. Move if larger. If stationary, stop if $2\Psi(U)\le t$, else double $t$. This returns $A_*$.

## Why it works

CHECKED. For $I=A\cap B,J=A+B$, the pair of labels determines the $I$-label and conversely. Their mutual information pays for the common $J$-label. Submodularity follows since $|I||J|=|A||B|$. Minimizers are closed under sum. Intersecting an escaping trial with $A_*$ strictly improves it and keeps it admissible.

Put $h_A=\log_2|A|-H(X\mid Y_A)$. This is nonnegative and increasing under inclusion by the bound on the number of subcosets. Then $\Psi=H(Y_A)+h_A$ and the difference of those terms is $M-\log_2|A|$. Subtract a largest fiber (size at least $N2^{-H(Y_A)}$) from one representative per occupied coset to pack the difference set disjointly. For $U\le J\le A_*$, cost change is at most $2\psi-\log_2[J:U]$. At $t\ge2\psi$ take $A_*$ itself if allowed, else climb prime indices until reaching $t$. Ties force progress. For exact comparisons minimize $|A|^N/\prod_C m_C^{2m_C}$ over occupied fiber counts $m_C$.

## Limits

ARGUED. Enumeration can be large. The algorithm only needs increments with $t\le 1+4\psi$. I have not verified the paper's separate quantitative bound on $\psi$, its short-word substitute for a group, or the isomorphism runtime.

## Tried on

- **Yang–Mills (2026-12-26)** — ARGUED, no direct use. The center gives an abelian quotient of flux labels, but concentrating these does not bound the neutral transfer trace.
- **Polynomial-time group isomorphism** — ARGUED, open. Compare canonical subgroups of abelian sections before matching extension data. The gain disappears when $\psi$ is comparable to the ambient log order.
