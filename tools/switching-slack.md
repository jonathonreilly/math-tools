---
name: Moving cutoffs in switching counts
does: Convert a switch with bounded side effects into a Poisson moment bound on a truncated event.
use_when: A reverse degree estimate holds only on typical configurations and a forward move can leave the typical set.
kind: counting
field: Random graph colouring
status: proved
checked: Weighted recurrence and boundary direction by hand (Codex)
source: https://hexagonmath.org/2612.08071v1 §4, Theorem 4.1, steps 1–3, pp. 27–28
found: 2026-12-26
---

## Statement

PROVED in the overlap-table setting. CHECKED general form. On a uniform finite space let $m$ be a nonnegative integer statistic. Within an admissible subset take $E_j=\{m=j,\ |Q|\le B-jd\}$, $0\le j\le J$, $B\ge Jd\ge0$, $d\ge0$. From each member of $E_j$, $j>0$, count at least $aj$ marked moves to admissible states with statistic $j-1$ and change in $Q$ at most $d$ in modulus, $a>0$. Count incoming marks with multiplicities, at most $b$ at any member of $E_{j-1}$. For $t\ge0$,
\[
 \mathbb E[e^{tm}1_{\cup E_j}]\le \Pr(\cup E_j)\exp((b/a)(e^t-1)).
\]
Outside this union but still admissible with $m\le J$, add at most $e^{tJ}\Pr(|Q|>B-Jd)$.

## Why it works

CHECKED. The allowable band grows by precisely the cost of a move. Hence $ajP_j\le bP_{j-1}$ for $P_j=\Pr(E_j)$. Sum against $z^{j-1}$ and integrate $F'(z)\le(b/a)F(z)$ for $F=\sum P_jz^j$ from 1 to $e^t$. This keeps the factor $e^t-1$.

PROVED application. Permute column labels among fixed rows with margins $r_i,c_j$ of total $N$, maximum $s$. For tables with entries at most two, $m$ counts doubles. Swap one of the two occupants with a singleton across a rectangle with empty cross cells. At least $2m(N-2J-2s^2)$ choices survive. The reverse count is at most $\sum L_{ij}(r_i-1)(c_j-1)$ for table $L$. Center each margin factor by its size-biased mean to obtain $Q$ and add back the product of means times $N$. A swap changes $Q$ by a product of two margin differences, bounded by $s^2$.

## Limits

Need positive forward slack, an independent upper tail beyond $J$, and concentration strong enough after tilting. The paper also uses a different small-density induction and a heavy-cell decomposition. I did not check those global errors.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED. No direct use seen. A positive distribution on marked winding surfaces with comparable forward and reverse weights would be needed. A signed recoupling coefficient already defeats naive counting. Untested.
- Random graph chromatic concentration (2026-12-26) — PROVED use in the light overlap regime. ARGUED extension above the lottery threshold would fail if rare large cells already dominate the second moment.
