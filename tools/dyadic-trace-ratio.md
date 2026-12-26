---
name: A dyadic three-trace test for excited mass
does: Controls the whole excited trace by a uniform relative variance of transfer powers without knowing the largest eigenvalue.
use_when: Ground energy and bulk factors swamp the quantity of interest and the same spatial kernel is available at different times.
kind: decay-and-gaps
field: Spectral theory, inspired by integer transition systems
status: conditional
checked: CHECKED by Codex analytically, Lean 4.37.1 for finite spectra at k=2 and k=55 and the four-axis arithmetic
source: https://arxiv.org/pdf/2612.41275#page=4 (§3, Lemma 3, pp. 4–5 for the square only. The spectral application is derived here. See batch transfer.md and work/TraceRatio.lean)
found: 2026-12-26
---

## Statement

**CHECKED here, conditional on the rectangle test.** Let $T$ be a positive semidefinite self-adjoint operator with simple largest eigenvalue $\lambda_0>0$, $T^u$ trace class for some positive integer $u$. Put $Z_s=\operatorname{Tr}T^s$ and fix real $k>1$. If for all $t=2^j u$, $j\ge0$,
$$\frac{Z_t Z_{3t}}{Z_{2t}^2}-1\le\left(\frac{k-1}{k^2+1}\right)^2,$$
then $Z_u/\lambda_0^u-1\le k^{-2}$.

For an integral operator with nonnegative symmetric Hilbert–Schmidt kernels $K_{t/2}$ and $K_{3t/2}$ for the indicated powers, the test means the densities $K_{t/2}^2/Z_t$ and $K_{3t/2}^2/Z_{3t}$ have Hellinger affinity at least $(1+((k-1)/(k^2+1))^2)^{-1/2}$. For integer powers take $u$ even. If these kernels are strictly positive, set $F=K_{t/2}$, $G=K_{3t/2}$, $p=F^2/Z_t$ and $q=FG/Z_{2t}$. Then the left side of the test equals $\chi^2(q\Vert p)=\int(q-p)^2/p$. These are cut laws at separation $t/2$ on periods $t$ and $2t$.

## Why it works

**CHECKED.** Sum $x_i=(\lambda_i/\lambda_0)^t$ over excited indices with multiplicity, writing $A,B,C$ for sums of first, second, third powers. The numerator of the excess after normalizing the top is
$$A-2B+C+AC-B^2=\sum_i x_i(1-x_i)^2+\sum_{i<j}x_i x_j(x_i-x_j)^2.$$
The denominator is $(1+B)^2$. If $B\le k^{-2}$ then $x_i\le1/k$ and the test forces $(1-1/k)^2 A\le (1+k^{-2})^2((k-1)/(k^2+1))^2$. Thus $A\le k^{-2}$. Since $A(2t)=B(t)$ and $A(2^j u)\to0$ by dominated convergence at each fixed operator, descend from a sufficiently late scale. For the kernel version integrate the product of the two square roots and use trace composition. For chi-square integrate $q^2/p=Z_t G^2/Z_{2t}^2$. For any ordered reveals of the cut coordinates on standard Borel spaces, decompose the likelihood martingale $L_j=\mathbb E_p[q/p\mid\text{first }j]$ by orthogonal increments. The total cost is $\sum_j\mathbb E_p[L_{j-1}^2\chi^2(q_j\Vert p_j)]$ with next-coordinate conditional laws $q_j,p_j$, provided all coordinates are revealed.

## Limits

Simplicity and time coverage matter. A certified terminal value $A(2^Ju)\le k^{-2}$ suffices with tests for $0\le j<J$. For a strictly positive symmetric kernel bounded between $\ell>0$ and one on a probability space, $A(s)\le\ell^{-2}(1-\ell)^{s-2}$ for $s>2$. Indeed, for the positive top eigenfunction $h$, the Markov transform dominates the fraction $\ell$ of the probability with density proportional to $h$, giving contraction of oscillation by factor $1-\ell$. Use $\lambda_0\ge\ell$ and $\sum\lambda_i^2\le1$. Such a terminal time can deteriorate badly as $\ell$ falls. Two equal top eigenvalues alone give zero excess. With eigenvalues $1,e^{-\delta/u}$, every fixed finite list passes for small $\delta>0$, yet the excited mass tends to one. A pointwise bound on the second eigenvalue alone misses multiplicity. The paper proves the integer clock, not this application.

## Tried on

- Yang–Mills (2026-12-26) · CHECKED implication, ARGUED input open. For each successive axis doubling of a four-torus use its full transfer at $u=D$ and $k=55$. Each log purity cost is at most $2/3025$, so weights $8,4,2,1$ give less than $1/100$. For a neutral box use $k=2$ at $u=\lfloor n/512\rfloor$. Compare antipodal cut laws at periods $t,3t$ on identical spatial sections. A single observable with $(\mathbb E_q f-\mathbb E_p f)^2/\operatorname{Var}_p(f)$ above the threshold rejects the test by Cauchy–Schwarz. Reject if the affinity loss exceeds the budget, if the bound grows with area, or if the argument would also force weak four-dimensional U(1) to pass. No Wilson uniformity is established.
