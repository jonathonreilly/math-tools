---
name: Testing a coloring by eventually different functions
does: Use a coloring of a function graph to extract a spanning subgraph of the preceding chromatic cardinal.
use_when: There may be too many vertices to encode individually but an optimal palette fits into a family of separating functions.
kind: logic
field: Infinite graph theory
status: proved
checked: CHECKED by Codex — checked the recursion, the pullback and exactly where the successor hypothesis enters
source: https://github.com/Javilop/erdos-739-chromatic-interpolation/blob/a3692615b178b2be3c3b1d5be5432f0297bf8f57/paper.pdf §2 Proposition 2 pp. 1–2 and §3 Lemma 5 p. 3
found: 2026-12-26
---

## Statement

PROVED. Let $\mu$ be infinite, $\kappa=\mu^+$. Join two functions $\kappa\to\mu$ when they agree on fewer than $\kappa$ coordinates. If this graph admits a proper $\kappa$-coloring, every simple graph $X$ with $\chi(X)=\kappa^+$ has a spanning subgraph with chromatic number exactly $\kappa$, with no bound on the size of its vertex set.

A sufficient input is a proper $\kappa$-complete ideal containing all small subsets of $\kappa$ whose positive sets have $\kappa$ labels with every finite nonempty same-label intersection positive.

## Why it works

CHECKED. Choose injections $e_\beta:\beta\to\kappa$ for $\beta<\kappa^+$. Recursively choose $t_\beta(i)<\kappa$ avoiding all $t_\alpha(i)$ with $\alpha<\beta$ and $e_\beta(\alpha)<i$. At most $|i|$ values are forbidden. Each pair is separated on a tail. Given an optimal coloring $c$, retain in $X_i$ the edges separated at $i$ by $t_{c(v)}$. These have a $\kappa$-coloring. If every $X_i$ needs fewer colors, each has a $\mu$-coloring $h_i$ by successorship. Then $v\mapsto (h_i(v))_{i<\kappa}$ sends edges to edges in the function graph. Pullback contradicts $\chi(X)>\kappa$.

For the ideal input choose a positive value fiber of each function by completeness. Color by the value and the label. Equal colors force agreement on a positive set of size $\kappa$.

## Limits

ARGUED. The function-graph hypothesis carries the set-theoretic difficulty. The subgraph may omit edges between retained vertices. The reduction does not yield induced interpolation or a proof from GCH alone. I did not audit the forcing construction giving simultaneous instances.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED. No use seen. Eventual pairwise separation does not provide quantitative decorrelation.
- Galvin's chromatic interpolation question (2026-12-26) · PROVED transfer. The source leaves open whether GCH alone suffices.
