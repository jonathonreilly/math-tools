---
name: Sharp uniform compression of a jittered demand curve
does: Convert release jitter into a common execution-time inflation and lift sharp counterexamples back.
use_when: Jobs have different jitter fractions and priority order must survive a change of clock.
kind: comparison
field: Real-time scheduling
status: proved
checked: Codex checked the ceiling breakpoints, priority order and directed rounding.
source: https://arxiv.org/pdf/2612.35888v1 §4 Lemmas 21, 23–25 and Thms. 4–5, pp. 11–14
found: 2026-12-26
---

## Statement

PROVED using CITED critical-instant and Liu–Layland results. On a preemptive unit-speed uniprocessor take independent sporadic tasks with positive integer costs $C_i$, periods and relative deadlines $T_i$, and integer release delays in $[0,J_i]$, $0\le J_i\le T_i-C_i$. Deadlines run from the triggering event. Use rate monotonic priorities (shorter period first, fixed tie order). Set $s=\max J_i/T_i$. All deadlines hold if
$$
\sum C_i/T_i\le(1-s)n(2^{1/n}-1).
$$
For each rational $0\le s<1,\ n\ge2$, failing integer examples with this maximum approach the bound from above.

## Why it works

CHECKED. The response test for task $i$ needs some $0<t\le T_i-J_i$ with $C_i+\sum_{j<i} C_j\lceil(t+J_j)/T_j\rceil\le t$. For $T>J\ge0$, $k=\lceil t/(T-J)\rceil$ implies $t+J\le kT$ since $k\ge1$. Compress time by $t=(1-s)u$. Now the zero-jitter test with unchanged periods and costs $C/(1-s)$ suffices. The two ceilings actually agree up to $2(T-J)$, including the first breakpoint.

For sharpness start with $T_i=2^{(i-1)/n},\,T_{n+1}=2,\ C_i=T_{i+1}-T_i$. The last demand equals the next breakpoint on each interval ending at a period. For $s=p/q$, scale by large $N$, round periods down to multiples of $q-p$, costs up, and add one to the last cost. The last demand strictly exceeds time throughout its window. Stretch periods by $1/(1-s)$ and assign jitter equal to the stretch increment. The ratio of extreme original rounded periods is below two, so the last test is identical.

## Limits

Equality beyond the second interval is unsafe. Individually shortening periods could reorder tasks. I did not check the separate complexity reduction.

## Tried on

- Yang–Mills (2026-12-26). ARGUED. No direct application. The clock comparison needs ordered positive ceiling counts and a relative delay budget. Neither is available for signed surface contributions.
