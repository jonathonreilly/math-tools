---
name: Rigidifying overlapping finite subsets by disjoint complete adjacency
does: Force a finitely supported automorphism to fix even the vertices meeting its support.
use_when: A homogeneous graph has fresh copies of every finite pattern but only internal maps matter.
kind: rigidity
field: Set theory without choice
status: proved
checked: Codex checked the fresh-copy argument for both directions of a permutation and overlapping moved sets.
source: https://arxiv.org/pdf/2612.36507v1 §7 pp. 13–14, Lemmas 20–21, with Lemma 13 in §5
found: 2026-12-28
---

## Statement

PROVED for the graph in the symmetric extension. Here are sufficient hypotheses abstracted from the proof. Fix a symmetric relation \(E\) on \(U\), finite \(P\subset U\), and nonempty \(B\subset[U\setminus P]^n,\ n>0\). Assume that for finite \(Q\supset P\) and distinct \(A,A'\in B\), one can find \(T\in B\) outside \(Q\cup A\cup A'\) completely adjacent to \(A\) and missing an adjacency to \(A'\). Assume every automorphism \(f\) under consideration has finite \(Q\supset P\) such that for every \(T\in B\), membership in \(f(T)\) and \(f^{-1}(T)\) is constant on each type over \(Q\cup T\), with infinitely many realizations of each type off this base. Then the relation on \(B\)
\[
 A\sim T\quad\Longleftrightarrow\quad A\cap T=\varnothing,\quad A\times T\subset E
\]
has only the identity among those automorphisms.

## Why it works

CHECKED finiteness forces \(f(T),f^{-1}(T)\subset T\cup Q\). For \(T\cap Q=\varnothing\) apply the inverse inclusion at \(f(T)\) to get \(T\subset f(T)\), hence equality. If \(A'=f(A)\ne A\), choose \(c\in A'\setminus A\). In the paper copy a member over the original parameters while prescribing all edges to \(A\) and no edge to \(c\). This produces a fixed distinguishing vertex even when \(A\cap A'\ne\varnothing\).

## Limits

The support assumption is internal to the model. Arbitrary external automorphisms of a countable homogeneous graph need not obey it. No independent forcing or consistency check here.

## Tried on

- Yang–Mills (2026-12-28) — ARGUED no use seen. Gauge transformations need not have a finite support bound of this kind.
