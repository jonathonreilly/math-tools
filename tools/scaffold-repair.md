---
name: Metric repair from pendant heights and projective profiles
does: Keep resolved distances exactly while completing the rest to a metric with four-point defect at most nine times the tolerance.
use_when: A small anchor set fits the metric but nearby points can share an unseen branch.
kind: local-to-global
field: Metric testing
status: proved
checked: Codex checked the one-sided clipping cases, shortest paths and wedge counts. Tight-span inheritance is cited.
source: https://arxiv.org/pdf/2612.35889v1 §6 Lemma 29, §7 Lemmas 31–36 and Thm. 34, pp. 33–39
found: 2026-12-26
---

## Statement

PROVED. Let $d$ be a strict metric on $N$ points. Write $\delta$ for half the maximum difference of the largest two of the three opposite pair sums on four points (zero for fewer than four). Fix $\tau>0$ and $S$ of size at least two with $\delta(S)\le\tau$. Call $x$ consistent if $\delta(S+x)\le\tau$. Keep every distinct pair $xy$ with $\delta(S+x+y)\le\tau$ and
$$
\Theta_{xy}=\min_{u\ne v\in S}\{\max(d_{xu}+d_{yv},d_{xv}+d_{yu})-d_{uv}\}\le d_{xy}+2\tau .
$$
There is a strict metric agreeing on all kept pairs with $\delta\le\delta(S)+8\tau$. Starting with two anchors and adding $j$ uniform independent draws with replacement, the expected number of jointly consistent pairs failing the prediction is at most $N^2/(j+2)$, counting zero after the anchor test fails.

## Why it works

Put $f_x=d(x,\cdot)|_S$, $\rho_{xy}=\tfrac12\operatorname{osc}(f_x-f_y)$, $\lambda_x=\tfrac12\min_{u\ne v}(f_x(u)+f_x(v)-d_{uv})$. For consistent $x$, iterate $f\mapsto(f+f^*)/2,\ f^*(a)=\max_b(d_{ab}-f(b))$ from $f_x-\lambda_x$. Feasibility keeps the iteration decreasing to an extremal profile. The minimizing pair stays tight and its four-point inequalities bound each coordinate loss by $2\tau$. The iteration contracts half-oscillation weakly by order reversal of conjugation. On extremal profiles this distance is sup distance. Thus $\rho$ lies between the tight-span distance and that distance plus $2\tau$. CITED. The tight span preserves $\delta(S)$.

CHECKED. For a kept pair put $r=\lambda_x+\lambda_y+\rho_{xy}-d_{xy}$. Testing the minimizing anchor pairs for $x,y$ bounds $\Theta$ between the sum of heights and that sum plus $\rho$. Hence $r\ge-2\tau$. Also $r\le\lambda_x+\lambda_y$. If $\rho>\tau$, its extremizing anchors force $r\le2\tau$ by the four-point inequality. Otherwise $r\le3\tau$ by prediction and $r\le\tau+2\min\lambda$ by Lipschitz continuity of heights. Thus $r\le\sum_{z=x,y}\min(\lambda_z,2\tau)$ in all three cases of zero, one or two clipped heights.

Add pendant lengths $(\lambda_x-2\tau)_+$ to $\rho$ off the diagonal to get $m$. This preserves defects and $m\le d\le m+6\tau$ on kept pairs. Give those edges length $d$, others $m+6\tau$, and take shortest paths on consistent points. Any detour using a changed edge pays the entire slack. All distances remain in the same one-sided band. Attach inconsistent points as leaves.

## Limits

CHECKED. Among unresolved $ij,ik$, adding $j$ removes $ik$ or vice versa. For any anchor $u$, either the quadruple fails or one of the two matchings containing $ij,ik$ is within $2\tau$ of the largest. Each wedge thus contributes a deletion, with multiplicity at most two. Including endpoints, $M$ unresolved pairs yield at least $2M+\frac12\sum_i\binom{d_i}{2}\ge M^2/N$ deletion incidences for unresolved degrees $d_i$. Jensen gives the recurrence $a_{j+1}\le a_j-a_j^2$ for expected density divided by $N^2$, starting below $1/2$. This only counts prediction failures. Inconsistencies still cost edits. I did not check the query lower bounds.

## Tried on

- Yang–Mills (2026-12-26). ARGUED. No direct application. Check four-point defects on four boundary states first. Even a tree approximation to a distance would still need a comparison with signed amplitudes.
