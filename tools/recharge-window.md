---
name: Packing full-recharge deadlines into a common window
does: Derives a fleet lower bound valid under independent continuous timetable shifts by charging unavoidable virtual work.
use_when: Reusable machines replenish linearly when idle and each line shifts all its trips together.
kind: bound
field: Scheduling and operations research
status: proved
checked: Codex checked the continuous-time reduction and overlap minimization. Instance schedules and enumerated optima were not replayed.
source: https://doi.org/10.5281/zenodo.25648455 p. 1 and archive charging/README.md, lower bounds
found: 2026-12-26
---

## Statement

**PROVED.** At one hub identical vehicles start full, have range \(B>0\) driving minutes, recharge linearly from empty in \(R>0\) idle minutes with unlimited capacity at the hub, and perform nonoverlapping round trips. For duration \(0<d\le B\) and shifted start \(s\) set \(p=d(1+R/B),\ l=s+d+R-p\). In a window \([a,b]\) of positive length charge
\[
 c(s,d)=\max(0,\min(p,b-a,s+p-a,b-l)).
\]
For lines \(j\) with common shifts in compact sets \(S_j\), fleet size is at least
\[
 \left\lceil\frac{\sum_j\min_{u\in S_j}\sum_{i\in j}c(s_i+u,d_i)}{b-a}\right\rceil .
\]

## Why it works

**CHECKED.** Let \(F\) be next full time if the bus stays idle. Its departure debt in charging minutes is \((F-s)_+\), so after a trip \(F'=\max(s,F)+p\le s+d+R\). Virtual intervals from \(\max(s,F)\) to \(F'\) are disjoint on a bus even if the real trip starts earlier. The least possible overlap for a start in \([s,l]\) occurs at one endpoint and equals the displayed charge. Sum before minimizing to preserve timetable coupling. For a shift interval it suffices to check endpoints and all piecewise-linear breakpoints.

## Limits

This is necessary only. Physical nonoverlap and actual battery evolution must still be verified for an upper witness. Deleting trips when a line crosses midnight invalidates the fixed sum. Finite plug availability cannot improve the optimum.

## Tried on

- **ARGUED · Yang–Mills (2026-12-26), no use identified.** A signed path expansion has neither nonnegative compulsory work nor a serial recharge constraint.
