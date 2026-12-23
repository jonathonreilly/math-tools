---
name: Summing mixed differences of block contractions
does: Control every injection of several changes into orthogonal blocks without paying for the number of blocks.
use_when: Many perturbations recur in an operator product but each acts only on its own direct summand.
kind: bound
field: Hilbert space analysis
status: proved
checked: Codex checked the block identity, induction after deleting a mark and a falling-factorial refinement.
source: https://github.com/anthropics/crypto-notes/blob/a9d52cd52f439085d5bcb306a8c318cd258878e9/notes/000095-quantum-collisions-need-memory/quantum-collisions-need-memory.pdf §6.2, Lemma 6.2, p. 11
found: 2026-12-22
---

## Statement

**PROVED** (Lemma 6.2). Start with a unit vector. Interleave $d\ge1$ block diagonal unitary steps on an orthogonal decomposition $I=\sum_{j=1}^m P_j$ with fixed isometries. For each mark $i$ in a finite set $A$, step and block, preassign a replacement of norm at most $r_i\le1$ differing from the original block by norm at most $b_i$. For an injection $J:A\to[m]$, let $v_{J,B}$ be the output replacing the blocks $J(i)$ for $i\in B\subseteq A$ at every step. Then
$$
 \sum_J\left\|\sum_{B\subseteq A}(-1)^{|A|-|B|}v_{J,B}\right\|^2
 \le e\prod_{i\in A}\frac{d\,b_i^2}{1+1/d-r_i^2}.
$$
The same inequality holds for block contractions by the argument below.

## Why it works

**CHECKED**. Put $\eta=1+1/d,\ c_i=b_i^2/(\eta-r_i^2)$. In a marked block the alternating difference becomes the replacement applied to the old difference plus the block change applied to the difference omitting $i$. Use
$(r_i a+b_i x)^2\le\eta(a^2+c_i x^2)$.
For fixed $J|_{A-i}$ the lower difference is independent of the missing location, so its squared projections sum to at most its squared norm. Thus the sum $Z_A(s)$ after $s$ steps obeys
$Z_A(s+1)\le\eta(Z_A(s)+\sum_i c_i Z_{A-i}(s))$.
Initially only the empty term is one. Induction gives $\eta^s(s)_{\underline{|A|}}\prod c_i$ as an upper bound using falling factorials, hence the claim. This also shows exact vanishing for more marks than steps.

## Limits

The argument needs disjoint blocks at each step and changes specified independently of the other marked locations. For $r_i=1$ it costs $d^2 b_i^2$ per mark. An overlap of spatial supports is different from an orthogonal decomposition.

## Tried on

- Yang–Mills (2026-12-22) — **ARGUED**, open for summing insertions in orthogonal representation sectors at a cut. Check first whether propagation is block diagonal at the perturbed step, and whether $d b_i^2/(1+1/d-r_i^2)$ stays small. Individual plaquette multiplications generally mix the proposed sectors. No spatial counting estimate follows automatically.
