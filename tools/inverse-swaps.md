---
name: Inverse transposition sum on a rank-restricted power span
does: Bound the weight of a one-pair marginal against an entangled vector using the number of allowed Schmidt colors.
use_when: A vector is a coherent sum of tensor powers of low-rank pairs, which need not be a mixture.
kind: bound
field: Quantum information and tensor networks
status: proved
checked: Codex checked the cycle recursion, partial trace rank argument and support restriction
source: https://hexagonmath.org/2612.05888v1 §7, inverse of a sum of transpositions, rank witness lemma
found: 2026-12-22
---

## Statement

PROVED. Let $A,B$ be finite-dimensional complex Hilbert spaces and $s,b\ge1$ integers. A density operator supported on $\mathrm{span}\{z^{\otimes s}:z\in A\otimes B,\ \mathrm{Schmidt\ rank}(z)\le b\}$ has first-pair marginal $\sigma$ satisfying for every $w$
\[
 \langle w,\sigma w\rangle\le b(1-1/s)p_{\max}(w)+(b^2/s)\|w\|^2 ,
\]
where $p_{\max}$ is the largest squared singular value of the coefficient matrix, without normalization.

## Why it works

PROVED. Symmetrize $s$ pairs of $A$ and a color space of dimension $b$ by $\Pi_s$. Its color trace $D_s=\sum_\pi b^{\#\mathrm{cycles}(\pi)}U_\pi/s!$ has support $P_s$ containing the left support of all allowed powers by mapping colors into $B$. Put $K_j=bI+\sum_{i\ne j}U_{(ij)}$. Inserting position $j$ gives $sD_s=K_jD_{\hat j}$, with omitted-slot identities implicit. Thus $K_j$ is positive on $P_{\hat j}$ and invertible on $P_s$. Let $L_j$ invert it there and vanish elsewhere.

CHECKED. The sum of $L_j$ commutes with permutations. On each of its spectral projections $E\le P_s$, $s\,\mathrm{Tr}_{C_j}\Pi_s=K_j\Pi_{\hat j}$ shows that the rank of $E\Pi_{\hat j}$ is at most $b$ times the rank of $E\Pi_s$. Partial trace adds $b$ compressions. Since these are commuting projection products, $s\,\mathrm{Tr}(EL_jD_s)=\mathrm{Tr}(ED_{\hat j})\le b\,\mathrm{Tr}(ED_s)$. Sum over $j$ to get $\sum_j L_j\le bP_s$. Factor a supported vector by $K_j^{1/2}L_j^{1/2}$ on that support. Contracting slot $j$ against $w$ bounds the squared norm by $[b\|w\|^2+(s-1)p_{\max}(w)]\langle L_j\rangle$, since each swap leaves a reduced density on one other slot. Average in $j$.

## Limits

On the alternating representation at $b=1,s=3$, $K_j=-I$. Dropping the support is invalid. The printed bound may exceed the trivial one for small $s$. I did not audit the full chain tail argument.

## Tried on

- Yang–Mills (2026-12-22). CHECKED · Two direct attempts fail to give independent control. Vectorize a normalized half transfer as $w=\sum_i\sqrt{p_i}|ii\rangle$, with $\sum p_i=1$. Set $r=\max p_i$, $P=\sum p_i^2$, $S=\sum p_i^3$, $h=\langle w,\sigma w\rangle$. For $b=1$ a pure product power already has $h\le r$. For $s=2$, project $w^{\otimes2}$ onto separate symmetry on both ends. On this vector the projection is $(I+\mathrm{swap}_A)/2$ and has output squared norm $(1+P)/2$. Contracting the first pair against $w$ before normalization leaves $(w+\sum_i p_i^{3/2}|ii\rangle)/2$. Thus $2h-1=P+(S-P^2)/(1+P)\le r$. The gain is a variance, and computing it this way requires the purity we seek. The scalar bounds are checked in [Lean](../work/2026-12-22/b10/Checks.lean) as **productRay** and **projectedPair**. For compact operators use finite Schmidt truncations followed by continuity. ARGUED · A trial extension would need an independent lower bound on $h$.
