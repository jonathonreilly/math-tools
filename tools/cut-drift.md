---
name: Finite clearing time across accumulating event times
does: Turn a drift estimate on successive events and a one-sided estimate at their accumulation points into permanent entry by a fixed time.
use_when: A return map can execute infinitely many transitions in finite time and some transitions go straight to the target without decreasing the potential.
kind: local-to-global
field: Reflected fluid networks
status: proved
checked: Codex by hand, propagation through both kinds of event and the last-visit argument
source: https://hexagonmath.org/2612.08159v1 §4 Cuts, induction and stage lemmas, then Stages 4 and 5
found: 2026-12-26
---

## Statement

PROVED, with a general clock constant. Let $C\subset[r_0,\infty)$ be closed, $r_0\in C$. Each event is either isolated with a next event $s^+$, or has other events arbitrarily close on its right. On ordered event pairs let $H$ be additive with $H(s,t)\ge c(t-s)$, $c>0$. Let $T\subset C$ be closed, $\gamma>0$, and $V:C\to[0,\infty)$ continuous at the nonisolated events and zero at the nonisolated events in $T$.

* At an isolated event in $T$ require $s^+\in T$.
* At an isolated event outside $T$ require either $s^+\in T$ or $V(s^+)\le V(s)-\gamma H(s,s^+)$.
* At a nonisolated event outside $T$ require $V(t)\le V(s)-\gamma H(s,t)$ at all sufficiently close later events.

Then every event $t>r_0+V(r_0)/(c\gamma)$ is in $T$. No continuity of $H$ beyond the stated hypotheses is needed for this formulation.

## Why it works

CHECKED. On a target-free interval of events track $V(u)+c\gamma(u-r)$, using ordinary elapsed time to guarantee continuity at accumulation points. The supremum of the initial portion on which this stays below its starting value is an event by closedness. Its value satisfies the same bound by continuity at a left limit. If short of the endpoint, either the successor step or the right-neighborhood estimate extends the bound. Thus a late event $t$ has some target event before or at it. If $t\notin T$, take the last such $a$. It cannot be isolated. Take events $r\downarrow a$ from the right before $t$. Then $V(t)+c\gamma(t-r)\le V(r)\to0$, impossible.

PROVED application. The paper's clock gives $c=1/3$. In the memory stage a scale $L$ grows by at most $G\ge1/2$ per step while the remaining integer lifetime $\rho\le n_*$ drops by at least one. The potential $(2G)^\rho L$ falls by at least half of $L=H(s,s^+)$ and tends to zero when the scale does. It can jump in the integer coordinate.

## Limits

The conclusion concerns event times. One still has to control excursions between them. Dropping the right-hand estimate can allow departure from a limit point. A uniform bound on the remaining lifetime in the application is substantive. I did not audit the full reflected network realization.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED. No current use. An argument by repeated good scales needs a genuine decrease in a clock that dominates physical progress, including on arbitrarily fine meshes. Scale selection by itself supplies neither decrease nor invariance.
- Finite-time accumulation in hybrid systems (2026-12-26) · ARGUED. Test the no-return condition at the limit state separately from the transition rule at ordinary events.
