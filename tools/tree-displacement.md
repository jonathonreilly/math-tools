---
name: Forced branching of Fourier support in a tree
does: Bounds a root shift by short internal shifts and a strongly discounted sum of leaf shifts.
use_when: Characters detected at a parent either have small period on a cheap motion or must spread to many descendants.
kind: comparison
field: Metric geometry
status: proved
checked: Codex checked complete periods, union over nodes and the leaf discount
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Tree-Constructions-for-the-l1-Distortion-of-Binary-Edit-Distance-September-27-2026/paper.pdf §3, Finite-group displacement and Finite obstruction, and §5, Torus detection inequality
found: 2026-12-26
---

## Statement

**PROVED** in the nested-period construction. **CHECKED** following general form. Use a finite rooted tree with all leaves at depth $k\ge1$, a product of finite cyclic groups indexed by leaves, leaf coordinate generators $w_u$, and at each internal node $v$ put $u_v=\sum_i w_{vi}$ over children and $w_v=R_v u_v$ with integer $R_v$. Fix integers $J,b\ge1$. Assume whenever a character is nontrivial on $w_v$ but on fewer than $b$ child generators, its value on $u_v$ has order at most $J/2$. Then for any $\ell_1$ map on the product, with $V(z)$ its uniform mean translation distance,
\[
 V(w_{\rm root})\le \frac4J\sum_{v\ {\rm internal}}\sum_{s=1}^J V(su_v)
 +2 b^{-k}\sum_{u\ {\rm leaf}}\mathbb E_{t\bmod\operatorname{ord}(w_u)}V(tw_u).
\]

## Why it works

Cut decomposition and Parseval make $V$ a positive mixture of $|1-\chi|^2$. Nontriviality on $w_v$ implies nontriviality on $u_v$. A period of size at most $J/2$ fills at least half the test interval with complete cycles of mean two. Otherwise every active internal node must have at least $b$ active children or some test already paid. Thus a root-active frequency still unpaid has at least $b^k$ active leaves. Their complete averages are two each, paying the maximal multiplier four. **CHECKED** overlaps are harmless with positive coefficients.

In the finite example take $20k$ children and $Q_o=2,\ Q_{vi}=Q_v p_{j,i}$ at depth $j$, with distinct primes over depth/index pairs in $[k^4,k^5]$, $R_v=\prod_i p_{j,i}$ and leaf orders $Q_u$. Disjoint supports give the prescribed orders by lcm. Fewer than $k$ active children imply order at most $2k^{10k}$, so $b=k,J=4k^{10k}$ work. Row lists of length $k^{20k}$ indexed by translates along $u_v$ make tests inexpensive. A nonzero row offset cannot be divisible by half the new primes. Ordered tags therefore retain at least a $4^{-k}$ fraction of root deficit.

## Limits

Each internal test is charged in full. For a torus one must first exclude unbounded frequency sums. **PROVED** variant in §5 for integer $Q=k^{12k}$ and the shifts in §4. Average subtree translations $\eta$ uniformly on $[0,1/Q]$. The mean multiplier $1-\cos(2\pi s\eta)$ exceeds $1/2$ when $|s|\ge Q$. The remaining bounded sums are handled by congruence tests, then the same leaf argument. The finite proof does not automatically extend to a noncommutative action.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED, open only as a necessary test of a proposed decomposition. Ask if a surviving boundary representation must occupy many descendants. In SU(2), one fundamental child and all other children trivial can carry the parent fundamental, so fusion alone fails. Any extra suppression must come from the action.
