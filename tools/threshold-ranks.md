---
name: Tied ranks for well-founded threshold rules
does: Check a three-valued well-founded model without expanding weighted threshold rules into conjunctions.
use_when: Positive circular failure is legitimate but circular derivation or negation is not.
kind: logic
field: Logic programming
status: proved
checked: CHECKED by Codex by deriving both inclusions from the stage operator and testing a positive self-loop
source: https://hexagonmath.org/2612.09490v1 §5.2 pp. 6–7, Definition 2 and Theorems 7–9
found: 2026-12-29
---

## Statement

PROVED. Let S have n atoms and a finite set of rules, each with one head, natural weights on positive and negative premises, and a natural threshold. A rule fires on (X,Y) when positive weights of atoms in X plus negative-premise weights of atoms in Y reach threshold. Let \(\Gamma(T)\) be the least set closed under firing with \(Y=S\setminus T\) fixed. Starting with two empty sets, add heads firing on the current (T,F) to T and \(S\setminus\Gamma(T)\) to F simultaneously until stable.

A proposed disjoint (T,F), \(U=S\setminus(T\cup F)\), is that limit iff there exist ranks in \(\{0,\ldots,n-1\}\) satisfying the following. Subscripts compare ranks to that of the head a.

* Every rule firing on (T,F) has head in T. Each a in T has a rule firing on \((T_{<a},F_{<a})\).
* For a in F no rule for a fires on \((S\setminus F_{\le a},S\setminus T_{<a})\).
* Each a in U has a rule firing on \(((T\cup U)_{<a},S\setminus T)\).

## Why it works

Induct by rank. False atoms through a given rank cannot be first derived in the final reduct, even granting every atom outside that false prefix. Then the positive witnesses give the true atoms. Conversely the last two tests and true witnesses prove \(\Gamma(T)=S\setminus F\) by closure and rank-ordered derivability. The stage iteration cannot escape (T,F). For existence rank decided atoms by decision round, then undecided ones by their final reduct derivation, compressing ties. Count permitted weights in one scan.

## Limits

The weak comparison is only on the false positive-premise block. A lone rule \(a\leftarrow a\) requires that tie for falsity. The tests assume monotonicity of admitted weights. Operation counts need an arithmetic cost model. No Lean replay of the source.

## Tried on

- Yang–Mills (2026-12-29) — ARGUED. No direct use seen. The finite logic test can check a reduction only after the analytic inequalities have been established.
