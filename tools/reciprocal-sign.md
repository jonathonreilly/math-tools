---
name: Sharp potential bounds from reciprocal biased differences
does: Convert paired measurements with unknown common bias sign into sharp simultaneous bounds on a vertex potential.
use_when: Measurements in opposite directions are both available and the sign of selection can vary by pair.
kind: bound
field: Econometrics
status: proved
checked: CHECKED the equivalence, sharpness and the graph certificate by hand. Sampling and coverage claims were not checked.
source: https://arxiv.org/pdf/2612.39980 §§3–4, Theorem 1 and Proposition 1, pp. 18–21
found: 2026-12-26
---

## Statement

PROVED. On a finite connected multigraph, record two real numbers for each pair, $m_{jk}=x_k-x_j+s_{jk}$ and $m_{kj}=x_j-x_k+s_{kj}$. Normalize $\sum x_j=0$. Assume only $s_{jk}s_{kj}\ge0$ on each pair. Then the **exact** feasible set is the intersection of that hyperplane with
$$\min(m_{jk},-m_{kj})\le x_k-x_j\le\max(m_{jk},-m_{kj}).$$
Every contrast has a closed interval of possible values if feasible. Minimize and maximize it by linear programming. Vanishing pair sums force all biases to vanish, but can still be inconsistent on cycles.

## Why it works

CHECKED. For difference $d$, the product is $(m_{jk}-d)(m_{kj}+d)$, nonnegative precisely between the roots. Set the biases to those factors for every feasible potential, simultaneously. Connectivity bounds every difference, hence the normalized polytope is compact. The paper also constructs potential wages for every such choice under its additive model.

CHECKED graph implementation. For interval $[l,u]$ give arc $j\to k$ length $u$ and reverse length $-l$. A negative cycle refutes the model by summation. Otherwise distances from $j$ achieve the upper bound on $x_k-x_j$ by the triangle inequality after recentering. Distances from $k$ give the lower bound. Use all parallel arcs.

## Limits

A small least-squares residual alone cannot bound bias. An arbitrary gradient is absorbed into the fitted potential. A tree cannot check cycle consistency. The intervals concern population means.

## Tried on

- Yang–Mills (2026-12-26). ARGUED. Forward and reverse Jensen estimates of free-energy increments give paired inequalities, but each can pay a bulk relative entropy. Kill the direct route if summing the edge widths on the two boxes still costs order volume after subtraction. No uniform cancellation obtained.
