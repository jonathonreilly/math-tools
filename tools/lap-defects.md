---
name: Restarting a flip process with inert defects
does: An exact visit correspondence and a finite defect test propagate a later lap forever.
use_when: A perturbed initial board reaches a known growing orbit with leftover marks.
kind: local-to-global
field: Discrete dynamics
status: conditional
checked: Set recurrence for the residual marks by Codex (hand check)
source: https://hexagonmath.org/2612.05791v1 §7, Proposition 7.1, pp. 6–7
found: 2026-12-22
---

## Statement

PROVED conditional on a visit identity (CITED there). Suppose prescribed laps have matching end and next start poses, and the ordered binary reads obey $T_{k+1}(z)=T_k(f(z))$ for every site, $k\ge m$. Each read flips that site. Let $S$ be the sites in lap $m$. Delete from the initial black set $X$ all sites whose forward $f$-orbits, including time zero, miss $S$, leaving $C$. Check the actual lap $m$ on $C$ and call its output $C'$. Put $E(A)=f^{-1}A$. Require $C'=E(C)\sqcup D$ and
$\bigcup_{j\ge1}f^j(D)$ disjoint from $D\cup S$. Then the process from $X$ follows every prescribed lap.

## Why it works

CHECKED. Deleted marks can never be read. Write $A$ for the odd-visit set at lap $m$. At lap $m+n$ it becomes $E^n A$. The board before that lap, ignoring deleted marks, is $E^n C$ plus the symmetric difference of $E^iD$ for $0\le i<n$, by iterating $C\triangle A=E(C)\triangle D$. Every extra set misses $E^n S$. Thus each initial read and every subsequent flip is correct.

## Limits

This proof needs only avoidance of $S$ for those forward images. Avoidance itself needs a proof beyond a finite prefix. I did not reprove the cited all-laps identity or check minimal board sizes.

## Tried on

- Yang–Mills (2026-12-22) — ARGUED. No direct use seen. A Wilson sum averages configurations, with no deterministic site itinerary.
