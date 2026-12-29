---
name: Breaking branching criticality by supported row tilts
does: Reduce almost-sure extinction to a strict radius test while retaining the support graph.
use_when: Critical components have identical means but some reproduce exactly one internal child.
kind: decay-and-gaps
field: Branching processes
status: proved
checked: CHECKED by Codex (checking strictness on a minimal Perron weight and the supercritical margin).
source: https://hexagonmath.org/2612.07469v1 §§5–6, survival and perturbation theorems
found: 2026-12-27
---

## Statement

PROVED. For an independent multitype Galton–Watson process with $n$ types, each type $i$ has a finite list of supported offspring vectors $k_{io}\in\mathbb N^n$, all probabilities positive. Suppose the mean matrix $M$ admits an integer $D\ge1$ with $DM$ integral in $[0,U]$ for integer $U$. Define
$$
\eta=[8D n!(D+U+1)^n]^{-1},\qquad M^\sigma_i=(1-\eta)M_i+\eta k_{i,\sigma(i)}.
$$
From one initial type $j$, extinction occurs almost surely iff some selection of one supported outcome per type gives $\rho(M^\sigma_{RR})<1$, where $R$ is reachable from $j$ in $M$, including $j$.

## Why it works

PROVED. Survival requires a reachable strongly connected block of radius above one or a block always producing exactly one internal child. The survival fixed point on a last positive component is bounded above by its mean action by the union bound. Equality at criticality forces at most one internal child and irreducibility then forces one.

CHECKED. The tilt preserves the graph. On a critical irreducible block minimize the dot product with a positive right Perron vector $v$ in each row. If the tilted radius stays one, the positive left eigenvector forces equality in every row. A minimum equal to the mean makes every outcome have internal weight $v_i$. A minimum-weight type must have exactly one child of minimum weight in the block. This set is closed, so the block is singular. Subcritical blocks use the same minimizing choice. For a supercritical block, integer determinant separation applied to $DM$ at $D$ gives radius $>1+4\eta$ before the tilt, and $(1-\eta)(1+4\eta)>1$.

## Limits

External children do not count in the singularity test. An exactly-one law and an equal zero-or-two law have identical one-type means. The tilted margin is artificial and is not a decay rate for the original critical law. Game reductions and Lean source were not checked.

## Tried on

- Yang–Mills (2026-12-27). ARGUED, failed as a direct gap argument. The critical zero-or-two example passes the tilt test while its survival probabilities obey $p_{t+1}=p_t-p_t^2/2$ and decay subexponentially. A comparison must deliver a rate in the original process.
