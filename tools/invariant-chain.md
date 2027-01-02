---
name: Paying for nearby pairs from the ends of an invariant chain
does: Find a common symmetry-fixed approximation to a family of bounded directed diameter.
use_when: A modular lattice admits fixed approximate minimizers for different asymmetric distance penalties.
kind: local-to-global
field: Modular lattices
status: proved
checked: CHECKED the layer rank identity, pair counts and cancellation by hand. The common-measure lemma is cited. Lower-bound data not rerun.
source: https://hexagonmath.org/2612.09693v1 §§2–4, invariant chain, one orbit and arbitrary families
found: 2026-12-29
---

## Statement

PROVED. In a modular lattice write $d(a,b)$ for interval length from $a\wedge b$ to $a$, possibly infinite, and $\delta=d+d^{\mathrm{op}}$. Suppose a nonempty family has $d(a,b)\le r$ for all ordered pairs, integer $r\ge1$. Let $H$ be its setwise stabilizer in the automorphism group. There exists an $H$-fixed $w$ with $\sup_a\delta(a,w)\le\lfloor14r/5\rfloor$. With $m$ orbits one can also use $\lfloor(3-1/m)r\rfloor$. For one orbit the bound is $2r-1$.

## Why it works

CITED Polishchuk–Ryan. For $n=27N$ use one finitely supported law on the family and a decreasing fixed chain $s_j$ nearly minimizing the expected $(1-t)d(a,s)+t d(s,a)$ at levels within $1/(n(n+1))$ of $j/(n+1)$, error $n^{-3}$. PROVED. Comparing with joins and meets layer by layer gives each member mean distance at most $U_n=(2r+2/n^2)(n+1)/(n-1)$. For one orbit, swapping independent samples preserves the two boundary contributions, saving at least one unless fixed elements sandwich the orbit. In that case apply the cited finite-rank result to the interval.

For farthest $a_i$ at $s_i$, put $c_{ij}=\delta(a_i,s_j)$. The diagonal pair sum exceeds the cross sum by at most $2\min(r,\delta(s_i,s_j))$. Indeed for $p\le q$ the difference $\delta(a,p)-\delta(a,q)$ equals twice the length from $p$ to $(a\wedge q)\vee p$ minus the layer length. Projecting onto this layer cannot increase directed distance.

CHECKED. Keep the central $25N$ indices, of total chain length $\Lambda$. Each retained row costs at most $27NU_n-N\Lambda$ by pairing discarded ends. Ordered pairs with index gap below $5N$ use at most $5N(5N-1)\Lambda$ in chain distances, covered by the savings. The remaining $20N(20N+1)$ pairs cost $r$ each after dividing by two. Divide by $(25N)^2$ and pass to the limit. For $m$ orbits use all pairs and save the at least $1/m$ fraction with equal representatives.

## Limits

Controls total distance only. It does not prescribe which directed error is smaller. The lower examples in §5 rule out a general constant of two according to the paper.

## Tried on

- Yang–Mills (2026-12-29) · ARGUED. For subspaces the distance counts lost and gained dimensions. One could test a family of low-mode spaces under gauge transformations. Kill the approach if one transformation changes many directions despite tiny angular error. Even fixed rank error one may hide a slow state. No direct trace bound.
