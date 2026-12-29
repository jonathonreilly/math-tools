---
name: Minimal relations from weighted rewrite cycles
does: Read abstract freeness, relations and the reciprocal Hilbert series from fixed vectors on context-free cycle representatives.
use_when: One control symbol moves through a word deterministically and relations can recur in arbitrary exterior contexts.
kind: algebraic
field: Free associative algebras
status: proved
checked: CHECKED finite-support flow, tensor extension and Hilbert-series calculation by hand. Machine reductions and standalone Lean developments not replayed.
source: https://github.com/egilburg/aimath/blob/56a06c70a330663beb88aa97003da6e7034fc280/abstract_freeness/undecidability_of_abstract_freeness_on_two_letters/undecidability_of_abstract_freeness_on_two_letters.pdf §§3,7 pp. 3–4,11–12 and https://github.com/egilburg/aimath/blob/56a06c70a330663beb88aa97003da6e7034fc280/abstract_freeness/deciding_abstract_freeness/deciding_abstract_freeness_in_free_associative_algebras.pdf §§3–4 pp. 2–3
found: 2026-12-28
---

## Statement

PROVED. Over any field take finite disjoint tape and marker alphabets. Each indexed rule replaces a length-two word containing one marker and one tape letter by another such word. On words with one marker count every occurrence with its exterior tape words as an edge. Require outdegree at most one including multiplicity. Assign $W_\rho\in GL_r$ to each rule, $r\ge1$. Use $r$ copies of each marker and generate a unital subalgebra by the $s$ tape letters and $q$ rule generators ($q$ equals $r$ times the number of rules) $L_\rho^{(j)}-\sum_i(W_\rho)_{ij}R_\rho^{(i)}$ in the free algebra.

Count simple directed cycles up to rotation, stripping all tape outside the least interval of inspected cells. For each resulting core $C$ let $n_C$ count tape cells, excluding the marker, $E_C=\ker(I-W_k\cdots W_1)$ in traversal order. A basis of each $E_C$ gives a minimal set of defining relations on this list, by summing contextual rule symbols with coefficients transported around the cycle. In ambient word length,
$H^{-1}=1-st-qt^2+\sum_C\dim(E_C)t^{n_C+1}$.
If one-cell tapes have no cycles, abstract freeness is equivalent to every $E_C=0$.

## Why it works

CHECKED. In the free tape bimodule on rule symbols, a finitely supported kernel vector balances outgoing vectors against incoming transported vectors. Every touched vertex needs an incoming edge. Outdegree at most one then forces disjoint cycles. Unique stripping makes the kernel free as a bimodule on the core spaces. Its image $U$ in the marker bimodule is free separately on both sides by choosing a homogeneous complement to all one-letter prefixes, or suffixes. Thus tensor powers embed one factor at a time and the algebra is the tensor algebra on $U$ over the tape algebra $S$. The kernel in marker degree one modulo exterior positive tape words proves minimality. With $H_S=(1-st)^{-1}$, $H_U=H_S^2(qt^2-\sum_C\dim E_C\,t^{n_C+1})$ and $H=H_S/(1-H_U/H_S)$.

Without one-cell cycles the displayed generators are independent modulo the augmentation ideal squared. In a hypothetical free basis translated to have zero augmentation their linear parts would be a basis. The lowest word-length part of a relation could then never vanish.

## Limits

ARGUED. Enumerating all cores can run forever. With branching, a finite dependence can occur without a directed cycle. A one-cell relation can simply remove a redundant generator.

## Tried on

- Yang–Mills (2026-12-28). ARGUED · No direct use. Gauge transport is invertible but the loop equations branch. The outdegree test already fails.
