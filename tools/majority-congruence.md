---
name: One-vector tests for subspace congruence
does: Stable majority colors and bounded translation patterns compress arbitrary spans to a bounded number of generators.
use_when: Equivalence is known only after adjoining one extra vector.
kind: local-to-global
field: Combinatorics and model theory
status: proved
checked: Two-order averaging and simultaneous row and column witnesses by Codex (hand check)
source: https://hexagonmath.org/2612.05815v2 §5, Lemmas 5.2–5.3, pp. 8–10
found: 2026-12-22
---

## Statement

PROVED. Color a field $L$ containing finite $F$ of size $Q$, where multiplication by each element of $L^\times$ permutes colors. All subspaces below have finite dimension over $F$. Every finite-dimensional $F$-subspace $W$ has a color $C(W)$ missing at most fraction $e$. Suppose $2e+1/Q<1/2$, $n2^ne<1$ for a fixed integer $n\ge2$, and no $n$ tests $u\mapsto[\chi(z_i+u)=h_i]$ realize all binary patterns. Define $A\sim B$ by equality of $C(A+Ft)$ and $C(B+Ft)$ for all $t\in L$. This is a congruence for sums and for products (linear spans of pairwise products). Every finite spanning list reduces to at most $n-1$ of its members up to $\sim$.

## Why it works

CHECKED. For uniform independent $a\in A,w\in W,\lambda\in F$, condition $a+\lambda w$ first on $w$ and then on nonzero $\lambda$. The two predictions $C(A+Fw),C(A+W)$ disagree with probability at most $2e+1/Q$. Apply this to both equivalent spaces. A common correct $w$ exists. Replace $W$ by $W+Ft$ to get congruence. Products follow by summing scaled copies.

If no deletion from $a_1,\dots,a_n$ works, choose $t_i$ witnessing failure, set $A_i=\mathrm{span}(a_j:j\ne i)+Ft_i$ and $B_S=\mathrm{span}(a_j:j\in S)$. Choose independently $z_i\in A_i,u_S\in B_S$ uniformly. A union bound over $n2^n$ entries simultaneously realizes every $C(A_i+B_S)$ as $\chi(z_i+u_S)$. Its value detects $i\in S$, impossible. Iterate using congruence.

## Limits

The theorem preserves responses to extra vectors, not the subspaces themselves. A merely pointwise majority with a large error is insufficient. I did not verify Lean definability of the finite tests.

## Tried on

- Yang–Mills (2026-12-22) — ARGUED. No direct use seen. Majority equality discards small components that can matter in a trace.
- Shelah's conjecture (2026-12-22) — PROVED use as reported. Bounded spans convert the union of stabilizers into a bounded-arity definition.
