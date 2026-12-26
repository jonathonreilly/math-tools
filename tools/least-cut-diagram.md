---
name: Least cut data for two quantifier blocks
does: Replace a search over realizations of universal names by tests on pairs of names.
use_when: The existential part of a diagram is monotone in available witnesses below upper bounds.
kind: logic
field: Order theory and computational complexity
status: proved
checked: CHECKED by Codex on both implications in the minimal completion and the empty-upper exception.
source: https://hexagonmath.org/pdf/2612.08169v1 pp. 4–8, Theorems 3.1, 4.2 and Lemma 4.1
found: 2026-12-26
---

## Statement

PROVED. Consider a join semilattice with bottom, no greatest element, realizing every finite lattice by embeddings preserving bottom and the actual binary joins and meets. Assume the following signed-system criterion. For parameters and unknowns, add all true parameter comparisons and bottom edges to the positive inequalities, and take reachability. A finite conjunction of these inequalities and requirements \(x\not\le\bigvee Y\), finite \(Y\ne\varnothing\), is solvable iff no false parameter comparison is forced and for each negative requirement \(x\) reaches no member of \(Y\) and the following cut passes. With \(U\) the parameters reachable from \(x\) and \(L\) the parameters reaching a member of \(Y\), some \(f\) satisfies \(f\le U\) (below every member) and \(f\not\le\bigvee L\). Empty join means bottom.

To test a universal-existential sentence with Boolean combinations of comparisons, equality and joins of universal terms only, enumerate preorders of universal subterms and bottom respecting leastness and each named least upper bound. Quotient to a poset \(P\). For each preorder require some disjunctive branch in negation normal form to pass the criterion. Empty \(U\) passes. For nonempty \(U\) replace each cut by
\[
 \exists p,q\in P:\quad p\le U,\quad L\le q,\quad p\not\le q .
\]

## Why it works

CHECKED. Such a pair works in every realization since \(q\) bounds the join. For simultaneous necessity realize the Dedekind–MacNeille completion in the ambient semilattice. With arrows for common bounds, closed sets \(V=(V^\uparrow)^\downarrow\) form a lattice. The principal downsets preserve the specified operations. The largest possible lower bound for \(U\) is represented by \(U^\downarrow\), while the join of \(L\) is \((L^\uparrow)^\downarrow\). Noncontainment gives exactly the displayed pair. This one realization minimizes successful cuts across **all** branches. With empty \(U\), use absence of a greatest element directly.

## Limits

The criterion is a hypothesis to verify for each order. The source proves it for polynomial-size oracle circuits and bounded-round oracle NC¹ and TC⁰ degrees by disjoint length columns and protecting failed reductions beyond each budget's query lengths. An order embedding alone can acquire extra ambient lower bounds. I did not audit the random-language representation or circuit compilation.

## Tried on

- Yang–Mills (2026-12-26). ARGUED. No direct use. A partial order of sufficient estimates lacks the signed-system realization theorem.
