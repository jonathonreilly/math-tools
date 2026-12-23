---
name: Simultaneous cut-rank bounds via tensor networks
does: Convert a decomposition using different low-rank cuts into one system of metric inequalities.
use_when: Each summand has a cheap cut, but no single flattening controls them all.
kind: bound
field: Algebraic complexity
status: proved
checked: Codex checked the two-hub construction and the logarithmic sum penalty. No verification of the spectral dichotomy.
source: https://github.com/anthropics/formal-math/blob/main/vp-vnp/paper.pdf §2.2, equations (2.3)–(2.4), pp. 7–8
found: 2026-12-22
---

## Statement

**PROVED** Work over one field with tensor parties $p$ of dimensions $n_p$ and extra auxiliary parties (trivial factors allowed). Suppose a nonnegative tensor value $\varphi$ is monotone under local linear restriction, subadditive on sums, multiplicative on products with local indices grouped, and values a size-$q$ identity wire $u,v$ by $q^{d(u,v)}$. Use logs base two. If $T=\sum_{a=1}^sT_a$ is a product of identity wires of total length $\ell=\sum_{uv}d(u,v)\log q_{uv}$ and each $T_a$ has flattening rank at most $r_a\ge1$ across its own bipartition $S_a,S_a^c$, then for any simultaneous choice of two auxiliary parties $u_a,v_a$ per split,
$$\ell\le\log s+\max_a\left(\sum_{p\in S_a}d(p,u_a)\log n_p+
\sum_{p\notin S_a}d(p,v_a)\log n_p+d(u_a,v_a)\log r_a\right).$$

## Why it works

**CHECKED** Factor each flattening as $XY$ across an internal index of length $r_a$. Send each external index to its assigned hub on an identity wire, connect hubs by the internal wire, and use the entries of $X,Y$ as linear functionals at the hubs. Contraction gives exactly $T_a$. Apply monotonicity and bound a sum of $s$ nonnegative values by $s$ times the largest. The source uses at most $2^k$ balanced cuts for $k$ variable groups. Its flat case uses one metric containing all required hubs.

## Limits

Different functionals for different summands do not suffice. A general tensor lacks an exact wire length. This inequality is a component of the flat case. The paper obtains a second route via a universal weighted program when the relevant metric averages contract. No Boolean circuit conclusion follows.

## Tried on

- Yang–Mills (2026-12-22) — ARGUED. At most a lower-bound test for proposed efficient tensor representations. It has no trace-norm or spectral decay guarantee.
- Tensor rank of matrix multiplication (2026-12-22) — ARGUED. Test the length deficit for the triangle of wires for every allowed cut. A single cheap unpenalized split defeats this witness.
