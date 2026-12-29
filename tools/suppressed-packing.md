---
name: Compensated packing under suppression of one neighborhood
does: Compute a vertex inclusion probability under a modified law and bound load crossings despite simultaneous removals.
use_when: The packing process deletes closed neighborhoods, with bounded damage to any surviving neighborhood from an outside choice.
kind: concentration
field: Probabilistic combinatorics
status: proved
checked: CHECKED (Codex) by restoring the hazard, checking the product drift with arbitrary damage cap and deriving the crossing bound.
source: https://github.com/Javilop/erdos-719-packing-bound/blob/9fe8702739bab35d793ebe7be0ee103bd570ef4d/paper.pdf pp. 14–16, §§14–16, eqs. (16)–(18)
found: 2026-12-28
---

## Statement

PROVED with cap four. CHECKED general form. On a finite graph with no births, select live $g$ at predictable positive rate $q_g$, deleting its live closed neighborhood. Put $H_g=\sum_{a\in N[g]\ {\rm live}}q_a$. Delete $g$ alone at rate $K_g-H_g\ge0$. Allow extra scheduled deletions. Assume bounded rates up to a bounded horizon, continuous surviving weights, absolutely continuous between events, and $(\log q_g)'=K_g-d_g$ between events, $q_g(0)=z_g$, $d_g$ constant. Suppress all selections in $N[f]$ and the individual deletion of $f$. If $\tau$ is its scheduled exit or the horizon under that law, then
$$\Pr(f\text{ selected})=z_f E_f\int_0^\tau e^{-d_ft}\,dt.$$

For $S\subset N[f]\setminus\{f\}$, let $R_g$ be the sum of live $q_a$ on $N[f]\cap N[g]$. Suppose each remaining random event removes at most $b\ge1$ members of $S$. For positive continuous adapted factors $\beta_g$ starting at one, absolutely continuous between events with $(\log\beta_g)'\le d_g-R_g$, and $\alpha>0$, the process $\prod_{g\in S\ {\rm live}}(1+\alpha\beta_g q_g)^{1/b}-1$ has nonpositive drift until $\tau$. Use bounded factors on the stopped interval.

## Why it works

CHECKED. Restore suppressed events by an independent unit exponential against integrated $K_f$. Selection has density $q_f(t)e^{-\int_0^t K_f}=z_f e^{-d_ft}$. For $x_g=\alpha\beta_g q_g$, AM–GM on inverse factors padded with ones bounds the relative product jump by $-\sum_{g\ {\rm removed}}x_g/[b(1+x_g)]$. Each random removal hazard is $K_g-R_g$, paying the continuous derivative. If the product minus one hits $A>0$ by the stop, its probability is at most its initial value divided by $A$.

## Limits

ARGUED. Each distinguished row has its own suppressed law. Combining selections from those laws would invalidate the packing. The draft uses a distance-two intersection count for $b=4$. I did not verify the large parameter hierarchy, sample pruning or final asymptotic.

## Tried on

- Yang–Mills (2026-12-28) — ARGUED no direct application. Overlapping Wilson polymers can hit an unbounded number of neighbors. The exponent $1/b$ then deteriorates with the cutoff.
- Tuza-type covering problems (2026-12-28) — ARGUED test the maximum number of neighbors deleted by a disjoint choice before designing weights.
