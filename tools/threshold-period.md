---
name: A bounded period from two block endpoints
does: Force a size-independent period for biased majority fixed points on cycles.
use_when: A cyclic local threshold constraint must exclude nonconstant solutions at infinitely many lengths.
kind: rigidity
field: Extremal graph theory
status: proved
checked: Codex checked the shift and coprime summation algebra by hand. Separate search cases not replayed.
source: https://doi.org/10.5281/zenodo.25655602 §§2–3 pp. 1–2, Proposition 4 and Theorem 1
found: 2026-12-26
---

## Statement

PROVED. For integers $1\le\theta\le k$, let $b$ be a periodic binary word on $\mathbb Z$ satisfying
$$b_i=1\iff S_i=\sum_{j=i-k}^{i+k} b_j\ge\theta.$$
Then $b$ has a period $1\le D\le k(k+1)$. Thus on a cycle of length $n$ with every prime factor larger than $k(k+1)$ it is constant.

## Why it works

CHECKED. For a nonconstant solution index its maximal runs of ones by $[u_j,v_j]$. At either end the sum equals $\theta$. At entry, $b_{u_j+k}=1,b_{u_j-k-1}=0$, and at exit $b_{v_j-k}=1,b_{v_j+k+1}=0$. The run containing $u_j+k$ ends by $v_j+k$. Another start before or at $v_j+k+1$ would shift back by $k+1$ into run $j$. The next run cannot end before $u_{j+1}+k$, since its end shifted back by $k$ would land in the gap. Hence the run index advances by a fixed $m$, with $1\le m$ (else $\theta\ge k+1$) and $2m\le k$.

Put $c_{j+1}-c_j=v_j-u_j+1$. Counting at the endpoints of run $j+m$ gives
$$\theta=c_{j+2m}-c_j+u_{j+m}+k-u_{j+2m}+1
=c_{j+2m+1}-c_j-v_{j+m}+k+u_j.$$
Subtract the first count from the second shifted by $m$. Then $c_{j+m}-c_j$ has period $p=2m+1$, and the first count gives the same for $u_{j+m}-u_j$. Sum $p$ such increments at stride $m$. Coprimality makes each sum independent of $j$. Run lengths repeat after $pm$ runs and starts translate by $D\le pk$.

## Limits

At $\theta=k+1$ arbitrarily long alternating runs of zeros and ones of unequal lengths greater than $k$ can persist. For graph use replace each cycle site by a clique of size $t$ and connect all sites at distance at most $k$, $n\ge 2k+1$. Identical closed neighbourhoods force common class in a partition with internal minima $s,d-s$, $d=t(2k+1)-1$. The threshold is $\lfloor s/t\rfloor+1$ after choosing the smaller side requirement.

## Tried on

- Ban–Linial internal partitions (2026-12-26) — PROVED counterexamples for $1\le s<tk$ on these cycles. The balanced open case hits the excluded threshold.
- Yang–Mills (2026-12-26) — ARGUED, no use seen. Even a binary projection of a Gibbs field lacks the deterministic endpoint rule.
