---
name: Recovering discarded path costs with pair potentials
does: Certifies a global path maximum using only projected counts and local shape minimizations.
use_when: Fine states are expensive but a single transition changes only a few local shapes.
kind: computation-to-proof
field: Exact algorithms and sorting
status: proved
checked: CHECKED the telescoping inequality and its sign by hand. No certificate replay.
source: https://hexagonmath.org/2612.05750v1 §§3–4, rank paths and pair potentials
found: 2026-12-22
---

## Statement

PROVED in the chain setting, CHECKED abstraction. In a finite acyclic path problem let state $M$ have cyclically indexed shapes $A_i$ and projected counts $v_i=|A_i|$. A step $M'\to M$ adds one element $z$ to shape $r$ and scores $c(v,r)-L-J$ with $J\ge0$. Let $a=r-g,b=r+g$ be distinct from each other and $r$, and $L$ determined by the changed local triple. Choose $\lambda>0$ and $P(M)=\sum_i P_i(A_i,A_{i+g})$ zero at the initial and terminal states. For each projected edge compute
$$w=\min\{\lambda L+P_a(U,X)-P_a(U,X')+P_r(X,V)-P_r(X',V)\}$$
over triples with the indicated final counts and $X'=X\setminus\{z\}$, using any local constraints that admit every actual transition. Keep all reachable projected edges. The maximum complete score is at most the projected longest path with weights $\lambda c-w$ divided by $\lambda$.

## Why it works

CHECKED. Evaluate the minimum at the actual triple. Then $w\le\lambda L+P(M)-P(M')$. Sum after subtraction. The two endpoint potentials cancel. For fixed $X,z$ one can minimize separately on the two sides when compatibility is pairwise. In Shellsort the revealed positions form shapes by residue, $L=(|X\cap[0,z)|-1)_+$, and compatibility encodes predecessor closure at the preceding gap. Fit potentials however convenient, then verify local minima independently.

## Limits

ARGUED. A relaxation may admit too many fictitious edges. At an unfinished path the upper bound needs the terminal correction $+P(M)$. This is the general path argument, separate from the paper's 48-key bit-column proof. I did not replay its large computations.

## Tried on

- Yang–Mills (2026-12-22). ARGUED, open. Try an adjacent-block potential on [the conditional recursion (6)](../work/2026-12-22/b05/trace-test.md). Test different relative orientations with equal individual traces first. A projected bound must cover every compatible orientation. For log sums, include multiplicities and entropy before applying a path bound.
- Optimal sorting networks (2026-12-22). ARGUED, open. Project by prefix output counts and test the bound against distinct shapes with identical counts.
