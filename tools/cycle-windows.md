---
name: Cycle length intervals and excess volume on cubic bases
does: Transfers forbidden lengths to a weighted base and lower-bounds repeated length in its unfolded balls.
use_when: Small three-port gadgets have contiguous path spectra and the base graph is unknown.
kind: bound
field: Extremal graph theory
status: proved
checked: Codex checked projection, interval addition, averaging and the square example
source: https://hexagonmath.org/2612.08077v1 §§1–3, length table and unfolded volume argument
found: 2026-12-26
---

## Statement

**PROVED** for the listed gadgets. **CHECKED** general form. Replace vertices of a nonempty finite simple cubic graph by disjoint connected three-port gadgets with one external edge per port (a single vertex may carry all three). Suppose the possible lengths of a simple path from port $e$ to port $f$ plus one external edge are all integers in $[a(v,e)+a(v,f),s_v]$, with integral endpoints, positive arms and upper bound independent of turn. Put $w(uv)=a(u,uv)+a(v,uv)$, $L=\sum_e w(e)$, and let $n$ count base vertices. Above a simple cycle $C$ the exact interval is
$$[\sum_{e\in C}w(e),\,\sum_{v\in C}s_v]\cap\mathbb Z.$$
Check internal cycles separately.

For each base vertex unfold nonbacktracking walks to metric radius $R>0$. Sum the excess of unfolded length over image length over roots. It is at least
$$3nR-nL+\sum_{j=1}^k 2^{j-1}(3nR-2jL)_+$$
for any integer $k\ge1$.

## Why it works

**CHECKED.** A simple external cycle crosses each visited three-cut exactly twice. Internal paths can be chosen independently, giving interval addition. Each unfolding has three initial rays and adds one ray of length $(R-w(P))_+$ per reached nonempty prefix $P$. Among $3n2^{j-1}$ directed prefixes, each step has mean weight $2L/(3n)$ by regularity. Apply convexity and subtract at most $nL$. For $R=17/2$ with integral lengths, $(R-x)_+\ge(9-x)/2$ additionally holds at integers.

## Limits

**CHECKED.** A base square with three singletons and a triangle lifts to lengths five and six only. Thus a square is not by itself a forbidden-length certificate. At four ports a cycle can visit twice. Repeated volume still needs a separate upper bound. I did not check the finite searches or the restricted minima.

## Tried on

- **Yang–Mills (2026-12-26), no use seen.** Plaquette surfaces can branch and revisit the same block. The essential three-cut argument fails.
- **Erdős–Gyárfás conjecture (2026-12-26), open.** In a candidate substitution first look for a power of two in one lifted interval, then compare compulsory repeated volume to permitted short cycles.
