---
name: Balancing variable weights by complement symmetry
does: Turn a block interpolation at arbitrary Poisson rates into an exact inequality for uniform sampling.
use_when: Merging blocks at unequal densities leaves nonuniform sampling weights and the sign of a rebalancing step is unknown.
kind: comparison
field: Random satisfiability
status: proved
checked: CHECKED by Codex by enumerating both bit choices and deriving the Fourier multiplier and interpolation sign.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Computing-the-Random-3-SAT-Threshold-September-27-2026/article.pdf §4.2 weighted interpolation lemma
found: 2026-12-22
---

## Statement

PROVED. Pick variable indices independently with replacement from a probability vector $w$ on $n$ names. Give every occurrence a fresh independent fair sign. In a fixed finite list of OR clauses the satisfiability probability cannot decrease when two weights are replaced by their mean. For three occurrences per clause and a Poisson number of clauses of mean $t$, let $P_n(t)$ use uniform names. For integers $n_i\ge1$ and arbitrary $t_i\ge0$,
$$P_{n_1+n_2}(t_1+t_2)\ \ge\ P_{n_1}(t_1)P_{n_2}(t_2).$$
No requirement that $t_1/n_1=t_2/n_2$ is needed. The paper uses balancing for triples. The argument for a fixed list uses no clause length.

## Why it works

CHECKED. Keep the positions occupied by either of two names and freeze everything outside them. Inside these $k$ positions let $y$ be the uniform truth vector when both bits are zero. Independently, the second name occupies the Bernoulli mask $\xi$ of parameter $\theta=w_2/(w_1+w_2)$, ignoring a pair of zero mass. Let $S$ be the truth strings extendible using the outside variables. Write $g$ for membership in $S$ or its bitwise complement image. The four bit choices give success iff $g(y)$ or $g(y\oplus\xi)$ holds. Thus the conditional probability equals
$$2E g-\sum_{I\subseteq[k]}\widehat g(I)^2(1-2\theta)^{|I|}$$
in the uniform Walsh basis. Odd coefficients vanish. Setting $\theta=1/2$ minimizes the subtracted sum. Repeated extreme-pair averaging converges since each step subtracts half the squared spread from $\sum w_i^2$. Use continuity.

PROVED. For $t=t_1+t_2>0$ put $\lambda_i=t_i/t$. Interpolate a Poisson list from mean $t$ local clauses (choose a single block with law $\lambda$) to mean $t$ mixed clauses (choose a block afresh per occurrence), using uniform names within blocks. For the current formula let $x_i$ be the fraction of signed literals in block $i$ false in every solution, zero if unsatisfiable. A fresh OR destroys satisfiability exactly when all three literals are so forced on a satisfiable formula. The derivative in the fraction mixed is
$$t E\left[\sum_i\lambda_i x_i^3-\left(\sum_i\lambda_i x_i\right)^3\right]\ge0.$$
Poisson splitting gives the independent start. Balance the final weights $\lambda_i/n_i$. The zero-rate case is immediate.

## Limits

Repeated names and fresh signs matter. Conditioning on distinct names inside a clause changes the mask law. A correlated or biased mask need not give the displayed eigenvalues. Convexity of the add-one cost is a separate condition from the balancing lemma.

## Tried on

- Yang–Mills (2026-12-22) · ARGUED · No direct use seen. A center flip on two links would need independent fair signs after conditioning on the exterior. One plaquette with three fixed links already biases that sign at positive coupling. Failed for this conditioning.
