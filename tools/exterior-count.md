---
name: Purity from a finite window of matrix potential bounds
does: Converts a family of four-dimensional form comparisons and a shorter trace into a bound on the entire doubled trace defect.
use_when: The vacuum is unknown and a single eigenvalue bound misses the entropy of the other states.
kind: decay-and-gaps
field: Spectral theory and lattice gauge theory
status: conditional
checked: Codex derived the transfer criterion and lattice heat bound by hand. Lean checked the final scalar budget with its inputs assumed.
source: https://github.com/openai/math/blob/25d68c071b/preprints/Prescribed-large-volume-charges-on-threefolds-with-trivial-canonical-bundle-September-24-2026/paper.pdf §5 matrix spectral estimate only. The exterior-square application is derived here, with the Wilson test in ../coverage.md
found: 2026-12-26
---

## Statement

**CHECKED derivation, conditional application.** Let $\rho$ be a positive trace-one operator on a separable Hilbert space with $L_{1/2}=\operatorname{Tr}\sqrt\rho<\infty$. Let $B=\bigwedge^2\rho$ denote restriction of $\rho\otimes\rho$ to antisymmetric tensors. Set $S_E=\operatorname{im}\mathbf1_{[e^{-E},1]}(B)$.

Fix $R>0$. For almost every $E\in[0,R]$ suppose there is a linear injection $J_E$ of $S_E$ into sections over a finite rectangular four-dimensional periodic grid. Use common spacing $a$, lengths in $[1,2]$, measure $a^4$ per site, and any unitary edge transports on a common Hilbert fibre. Let $L=1+\nabla^*\nabla$ for covariant forward differences divided by $a$. Assume a positive fibrewise Hilbert–Schmidt potential $P_E$ with measurable integrable cost $b(E)=a^4\sum_x\operatorname{tr}(P_E(x)^2)$ such that
\[
 \langle Lu,u\rangle\le\langle P_Eu,u\rangle\quad (u\in J_ES_E).
\]
The grid, fibre, transport and injection may depend on $E$. Then
\[
 1-\operatorname{Tr}\rho^2\le
 162\int_0^R e^{-E} b(E)\,dE+e^{-R/2}(L_{1/2}^2-1).
\]
A sufficient comparison avoiding knowledge of the spectral subspace is an isometry $J$ on the entire exterior space and
$J^*(L-P_E)J\le c_E(e^{-E}I-B)$ with $c_E\ge0$.

## Why it works

**CHECKED.** Each step of the random walk expansion inserts a unitary, so the connection kernel in operator norm is bounded by the scalar one. For a side of length $\ell=ma$ the scalar eigenvalues are $4a^{-2}\sin^2(\pi n/m)\ge16n^2/\ell^2$ on centered residues. The one-dimensional diagonal is at most $1/\ell+\sqrt{\pi}/(4\sqrt s)$ by integrating the Gaussian. Multiply four such bounds and $e^{-s}$. For $s\le1$ use $\sqrt s\le1$, for $s\ge1$ use $s^2 e^{-s}\le1$. This gives $C_H=81/16$ in [curvature-count](curvature-count.md), uniformly in mesh, transport and fibre. Its proof extends to this Hilbert fibre since the finite direct sum of the $P_E(x)$ is compact and one can sum its positive eigenvalues by Tonelli. Thus $N(E)=\dim S_E\le81b(E)$.

Let $q_i$ denote the positive eigenvalues of $\rho$, counted separately. The products $q_i q_j$ for $i<j$ sum to $(1-\operatorname{Tr}\rho^2)/2$. Integrate their threshold indicators against $e^{-E}dE$. Through $R$ this accounts for $(q_iq_j-e^{-R})_+$ per pair. The missing term $\min(q_iq_j,e^{-R})$ is bounded by $e^{-R/2}\sqrt{q_iq_j}$. The sum of the square roots is $(L_{1/2}^2-1)/2$. This includes the residual from pairs **already counted**. The first nonempty band also requires $81b(E)\ge1$ at every tested energy in that band.

## Limits

Neither the paper nor this argument gives the comparison or the short trace on Wilson data. A rank-independent heat constant still charges the full squared matrix trace. A nonzero scalar multiplication on a nonatomic configuration fibre is generally not compact. For a uniform half-trace bound $L_{1/2}\le M$, making the tail at most $1/3002$ needs only $e^{R/2}\ge3002(M^2-1)$. If $M$ diverges a fixed window may no longer serve. The library's odd-slab method uses a compression with crossing terms. This test uses form bounds on entire spectral spaces, with no common trial projection.

## Tried on

- Yang–Mills (2026-12-26) — **ARGUED, open.** Take $\rho=T^D/\operatorname{Tr}T^D$ on each rectangular slice. Demand the displayed upper bound at most $1/1501$ on each. A concrete isometric derivative map and its trace obstruction are given in [coverage](../coverage.md). **CHECKED, failed for all energies with fixed rank and $O(1+E)$ potential norm.** At a fixed cutoff three disjoint winding loops already force at least order $n^6$ antisymmetric states by energy $O(n\log(n+1))$, incompatible with a quadratic count. A failed certificate never implies failure of the box estimate.
