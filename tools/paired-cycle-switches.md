---
name: Pairing arc imbalances for exact cycle lengths
does: Convert disjoint cycles with unequal arc lengths into chains with one common adjustment step.
use_when: Paths have fixed exits, a bounded short arc and a large uncontrolled base length.
kind: construction
field: Extremal graph theory
status: proved
checked: Switch subtraction and attachment residues by Codex
source: https://hexagonmath.org/2612.07624v1 §3 A common switch step and §§4–5
found: 2026-12-26
---

## Statement

PROVED construction step. Take disjoint simple cycles of circumference $r_i$ with three separate exits $a_i,b_i,c_i$ in that order. Write $p_i$ for the forward $a_i b_i$ length. Suppose the forward $b_i c_i$ lengths agree at $d\ge1$ and $2p_i-r_i$ agrees. Pair them. Route through $a,b$ in the first and $a,c$ in the second, with fixed externally disjoint links meeting only the prescribed ends. Then a chain of $k$ pairs realizes every length $b+2dj$, $0\le j\le k$, where $b$ uses the shorter paired choices.

## Why it works

CHECKED. The two sums are $p_1+r_2-p_2-d$ and $r_1-p_1+p_2+d$. Subtraction cancels the imbalance exactly. With $d\le B,r_i\le R$ there are at most $B(2R+1)$ types. Fix the common $d$ before asking for a target.

For closure let $m=2d$. Route a complete bipartite auxiliary graph between disjoint vertex paths, using internally disjoint edge paths with distinct attachments. Color each edge by its base length and both attachment coordinates modulo $m$. In a monochromatic $K_{m,m}$ a Hamilton cycle uses $2m$ equal length residues and all joining segments have length divisible by $m$. A target multiple of $m$ up to $km$ above this base is attained by adjusting one chain with $k$ pairs.

## Limits

Disjointness must cover unused alternatives. One needs room for the monochromatic subgraph and a base below the target. The paper greedily subtracts segments of a reserved path to achieve the latter. I did not check the expansion and routing constants throughout.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED. No direct use. Matching walk lengths does not control Wilson amplitudes or multiplicities.
