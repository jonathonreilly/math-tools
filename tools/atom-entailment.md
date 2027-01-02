---
name: Entailment by transporting positive atoms
does: Reduce a probabilistic separation entailment to containment and mass equations.
use_when: Both assertions have a least model described by finitely many positive cells.
kind: logic
field: Probabilistic program logic
status: proved
checked: Assistant checked inclusion after completion and the independence feasibility test
source: https://arxiv.org/pdf/2612.36950 §§3.2–4, Thm 4.5 pp. 11–12 and Appendix C pp. 30–31
found: 2026-12-29
---

## Statement

PROVED (closed finite-distribution fragment). On a fixed countable state set use complete probability spaces ordered by extension of events and agreement of measures. Assertions are upward closed. Suppose each of \(P,Q\) is impossible or has a least model with finitely many positive atoms. Here atoms mean the cells of states indistinguishable by measurable events. Write those of \(P\) as \((A_i,p_i)\) and of \(Q\) as \((B_j,q_j)\). Then \(P\) entails \(Q\) iff \(P\) is impossible or both exist and
\[
 \forall i\ \exists! j:\ A_i\subseteq B_j,\qquad q_j=\sum_{i:A_i\subseteq B_j}p_i\quad(\text{every }j).
\]
For a law \(E\sim\mu\) use nonempty fibers of every positive weight, failing if any is empty. For independent separating product take every positive pairwise intersection with product weight, failing on any empty one. For a finite conditioning mixture with branches forcing distinct values of one common expression, take the disjoint lists scaled by the positive branch probabilities, requiring feasibility on each such branch.

## Why it works

CHECKED. Test entailment on the least antecedent. A positive atom cannot split over measurable cells, nor lie in a null cell. In reverse, each target atom consists of whole source atoms and a subset of the source null remainder, measurable by completeness. For a product, independence prescribes every intersection mass, and the partition with precisely these masses realizes it. Containments are universal tests on states, so the remaining mass equations can be compiled using Boolean choices.

## Limits

ARGUED. Finite support does not decide arbitrary predicates on states. A disjunction may have incomparable minimal models. I did not verify the solver, its search heuristics or the whole rule calculus.

## Tried on

- Yang–Mills (2026-12-29) — ARGUED, no direct use. A finite labeling of continuous holonomies can verify consistency of coarse events but does not preserve the full transfer operator.
