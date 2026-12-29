---
name: Grouping heavy triples by the smallest dyadic level
does: Bound all large-coordinate contributions to a sparse random trilinear form without a logarithmic loss.
use_when: Pair projections are injective and exponential moments are affordable on half the columns.
kind: concentration
field: Probabilistic combinatorics
status: proved
checked: CHECKED by Codex by recomputing the exponential cost and the geometric sum for one coordinate.
source: https://doi.org/10.5281/zenodo.25650768 Lemma 2.5 and §3.5, pp. 7–10
found: 2026-12-26
---

## Statement

**PROVED** (the argument of §3.5 isolated from the sampling law). Let $L\subset [n]^3$ be random with no pair of coordinates repeated in the same two positions. Suppose for every deterministic nonnegative $w$ supported on at most $n/2$ second-coordinate values,
$$
\mathbb E\exp\Big(\sum_L w\Big)\le
\exp\Big(\frac4n\sum_{[n]^3}(e^w-1)\Big).
$$
For sufficiently large $n$, except with probability at most $(1+\log_4(4n))/n^2$, simultaneously for all real $x,y,z$ of Euclidean norm at most one,
$$
\sum_{(a,b,c)\in L:\ |x_a y_b z_c|>16/n}|x_a y_b z_c|\le 1738 .
$$
The paper establishes the moment assumption by revealing a short initial sequence of uniformly sampled available matchings. Its passage to the uniform completed Latin square uses a CITED total variation estimate.

## Why it works

**PROVED.** Terms with $|x_a|\le4|y_b z_c|$ cost at most 4 by pair uniqueness. Repeat cyclically. Assign each entry the least nonnegative level $\alpha$ with $\sqrt n|x_a|\le2^\alpha$, similarly $\beta,\gamma$. Each list spends at most $4n$ on $4^\alpha$ over positive levels. On remaining triples $i=\min(\alpha,\beta,\gamma)\ge4$ and
$$
16/4^i<q=2^{\alpha+\beta+\gamma}/(4^i\sqrt n)<1.
$$
For each $i$ use **one** test $w_i=(1+i)q/2$ on those level and $q$ conditions, zero elsewhere. Each product costs at most $\theta_i w_i$, $\theta_i=2\cdot4^i/((1+i)n)$.

**CHECKED.** $e^{w_i}-1\le(1+i)4^i q^2$ by splitting at $w_i=1$. Summing with one index at level $i$ costs at most $64(1+i)N_i$ in the log moment, $N_i$ counting all entries at level $i$. Erase levels below $i$. Charge each retained level $k$ the cost $3(1+k)$. The sum of exponentials of negative costs over all lists is at most $\exp(3n8^{-i})$. Add total cost, $3n8^{-i}$ and $2\log n$ to the log moment for a simultaneous bound by Markov. After multiplying by $\theta_i$, an entry at level $k$ pays at most $12\cdot4^k/n$ across all $i\le k$. The four contributions total at most $1536+144+1+45$, plus 12 discarded initially.

## Limits

The large products are controlled absolutely. Light products need centering, cancellation and a net. I did not check the completed-law comparison. A dense support can violate both hypotheses.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED, failed for unweighted spin couplings. Fixing two equal spins $j$ allows every integer output from $0$ through $2j$. Pair multiplicity already diverges before the moment estimate.
- Random Steiner triple systems (2026-12-26) · ARGUED, open as a discrepancy test. Establish a sparse weighted exposure estimate before attempting a trilinear norm bound.
