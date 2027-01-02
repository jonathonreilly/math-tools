---
name: Finite witnesses from flags at individual comparison times
does: Choose finitely many weighted flags and their own evaluation times before seeing a long trajectory, even when limiting invariants jump.
use_when: Each fixed flag has asymptotic estimates but only its finite-time log potential is continuous in the flag.
kind: local-to-global
field: Kähler geometry
status: proved
checked: Codex checked the rounding bound, basis-free continuity argument and order of quantifiers.
source: https://arxiv.org/pdf/2612.37556v1 pp. 20–23, (4.18)–(4.22) and (5.1)–(5.2b)
found: 2026-12-31
---

## Statement

PROVED selection step in Theorem 5.1, isolated from the geometric estimates. Fix $k>0$, a finite-dimensional Hilbert space, a compact space $X$ with continuous nonzero evaluation covectors $e_x$, and a compact family of flags in a finite disjoint union of integer weight types. In an adapted orthonormal basis $f_i$ with weights $l_i$, the flag subspaces are the spans of all vectors of weight at most $l$. Put
$$v_s(F)(x)=k^{-1}\log\sum_i e^{-sl_i}|e_x(f_i)|^2.$$
For any $S,\epsilon,\eta>0$, allow **each** flag $F$ a choice $s_F\ge S$ meeting any required tests on that center. Assume such choices exist. There is a finite list of centers with times and $R_0=\max_i s_{F_i}$ so every measured flag $F'$ and every horizon $R\ge R_0$ admit a same-type center $F_i$ for which the maximal distance of corresponding orthogonal projections in operator norm is $<\epsilon$ and
$$\|v_{s_{F_i}}(F')-v_{s_{F_i}}(F_i)\|_\infty<\eta.$$
For weights obtained as $l_i=\lfloor\mu_i\rfloor+c$ with common integer $c$, the change from real weights $\mu_i$ lies in $[-sc/k,s(1-c)/k]$ for $s\ge0$.

## Why it works

CHECKED. For distinct weights $l_1<\cdots<l_m$ write the weighted form as $e^{-sl_m}I+\sum_{j<m}(e^{-sl_j}-e^{-sl_{j+1}})P_{F_{l_j}}$. At fixed time its evaluation is uniformly positive on $X$, independent of basis. Choose the time first, then the open neighborhood, then a finite subcover. The rounding estimate follows termwise before taking the logarithm. The paper tests the asymptotic slopes only at centers, using finite-time comparisons for the measured flag.

## Limits

One cannot exchange the maximum over **selected** times with a uniform convergence assertion. The horizon and list may depend badly on dimension and requested accuracy. I did not verify the adjoint model, energy slope or metric existence arguments.

## Tried on

- Yang–Mills (2026-12-31). ARGUED, untested as a uniformization step for a fixed coarse boundary space. Reject if the required flag dimension grows with inverse spacing or if no fixed-flag estimate exists. It cannot by itself prove the needed contraction.
