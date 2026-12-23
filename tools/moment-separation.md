---
name: Polynomial separation with unknown positive background
does: Decide exact distinguishability of two moment profiles with adversarial contamination.
use_when: Raw moments have interval errors and unobserved positive mass may sit anywhere below an edge.
kind: comparison
field: Approximation theory
status: proved
checked: Scan author checked propagation to interval-valued Gram tests
source: Hexagon 2612.04169v1 [Lin Tao, §1 (1.1) and Theorem 1.1](https://hexagonmath.org/pdf/2612.04169v1) [2026-12-19 L438–456](https://github.com/jonathonreilly/qubit-lattice-axiom-framework/blob/claude/ym4d-hard-route/.claude/science/physics-loops/ym4d-hard-route-20261030/library/prior/arxiv-scan-2026-12-19-astra63.md#L438-L456)
found: 2026-12-19
---

## Statement

For probability profiles $\pi_0,\pi_1$ on $[0,U]$, $L>0,0<b,w<1$, move mass $w$ by $T(u)=b+u/L^2$ and allow each profile a positive background of mass at most $B=1-w$ on $[0,b]$. With independent errors at most $\delta$ in moments $0$ through $N$, data sets are disjoint iff some $p(x)=\sum_{j=0}^N a_jx^j$ has $w|\int p(T(u))d(\pi_1-\pi_0)|>B(\max(0,\max_{[0,b]}p)-\min(0,\min_{[0,b]}p))+2\delta\sum|a_j|$.

## Why it works

Strictly separate two compact convex moment sets. A background can vanish or concentrate on one extremizer. Each error box has support function $\delta\|a\|_1$.

## Limits

No moving-endpoint asymptotic is required. With correlated moment errors use the actual support function.

## Tried on

- Yang–Mills mass gap (2026-12-19): Worked for pricing a [moment filter](moment-filter.md). If the central value is nonnegative and the interval charge exceeds target, this particular certificate fails. Samples alone give no rigorous enclosure.
