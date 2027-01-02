---
name: Recovering a covering tower from simple block kernels
does: Identify a block stabilizer and its internal kernel from a regular monodromy quotient.
use_when: A transitive composite cover retains a nonabelian simple action on each block but block labels have been forgotten.
kind: rigidity
field: Covering spaces and permutation groups
status: proved
checked: Codex checked the subdirect product argument, intrinsic socle and inverse image formulas.
source: https://arxiv.org/pdf/2612.36175v1 pp. 4–6, Lemma 1
found: 2026-12-28
---

## Statement

PROVED · Let a group $\Pi$ act transitively on a finite set partitioned into $m$ permuted blocks. Write $H$ for one block stabilizer, $N=\operatorname{core}_\Pi H$ for the kernel on blocks, $\rho:H\to S$ for its permutation action on that block, and $L=N\cap\ker\rho$. Suppose the image $S$ is nonabelian simple, $\rho(N)\ne1$, and $N_\Pi(L)=H$. With $K$ the full action kernel, the quotient $G=\Pi/K$ is the full imprimitive wreath product $S^m\rtimes(\Pi/N)$.

Given the quotient map, find the unique minimal nontrivial normal subgroup $B$ of $G$, then any minimal nontrivial normal subgroup $S_1$ of $B$. The preimages of $N_G(S_1)$ and $C_G(S_1)$ recover $H$ and $\ker\rho$ up to simultaneous conjugation. For a composite branched cover use the fundamental group off the branch values. These subgroups give the intermediate cover and the regular closure over it.

## Why it works

CHECKED · The $m$ conjugates $L_i$ are distinct maximal normal subgroups of $N$ with simple quotients, intersecting in $K$. For fixed $i$, every other $L_j$ surjects onto $N/L_i$. So does their intersection, since commutators lie in intersections and the target is perfect. Thus all individual factors occur. Identifying blocks by transport embeds $G$ in the wreath product and orders agree. A normal subgroup of the base meeting a coordinate nontrivially in projection contains that factor by commutation. Transitivity then makes the base minimal normal in $G$. Its centralizer fixes all blocks and is central in the centerless base, proving uniqueness. A factor normalizer preserves its block and centralization forces trivial action there.

## Limits

The abstract group without the quotient map loses the marking. Recovering the inner cover itself requires more, such as the least-degree rigidity in Proposition 3. I did not check the full marked-polynomial construction or genus estimates.

## Tried on

- ARGUED · Yang–Mills (2026-12-28) — No use seen. A finite simple block action with distinct kernels has no evident counterpart in the continuous Wilson link variables.
