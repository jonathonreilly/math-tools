---
name: Averaging the reciprocal of one marked gas factor
does: Controls an insertion divided by a signed sum using a positive comparison that erases one component.
use_when: Short components have positive sums, but the pointwise lower bound on one such sum is too small for a relative error estimate.
kind: comparison
field: Constructive quantum field theory
status: proved
checked: Codex derived the abstract implication by hand. The Wilson application uses cited blocking estimates and has not been run in Lean.
source: Adaptation of the positive comparison in https://github.com/marikgoldstein/qed3-mass-gap/tree/9157b41/polyakov §9 (9.7), with the repair of unwind-20261224.md of the YM4D record Appendix C. The marked version is in astra63-polyakov.md §8.4.
found: 2026-12-28
---

## Statement

Let $\mu$ be a probability law and $T$ an event. On $T$ suppose that in $|z|\le r$, $r>0$,
\[
 G(z)=(1+E(z))\prod_C a_C(z),\qquad |E(z)|\le\delta<1 ,
\]
with a finite product, analytic terms measurable in the sample and $a_C(0)>0$. Suppose $|a'_C(0)|\le M$ and only one component can have nonzero derivative. Partition the samples with such a component into countably many records $T_j$, writing $a$ for that component's value at zero. Suppose
\[
 1_{T_j}\,d\mu/a\le c_j\,d\nu_j,\qquad \sum_j c_j\nu_j(T_j)\le B
\]
for positive measures $\nu_j$ and $c_j\ge0$. Then
\[
 \int_T |G'(0)/G(0)|\,d\mu\le M B+\delta/(r(1-\delta)).
\]

## Why it works

Differentiate before taking absolute values. In the logarithmic derivative only the marked short factor costs a reciprocal. Integrate it against the same law in which that factor occurs and apply the comparison on each record. Cauchy's estimate pays for the remaining analytic error.

## Limits

A uniform pointwise estimate on $E(0)$ alone gives no derivative control. The comparison must pay for all choices of the marked component. Outside $T$ the conclusion requires a separate bound.

## Tried on

- Four-dimensional Wilson insertions (2026-12-28). Worked in astra63-polyakov.md (55)–(57). The affected component lies near the test. Filling it leaves the other factors unchanged. The proof would lose a volume factor if the first vertex could be anywhere.

The file astra63-polyakov.md is at https://github.com/jonathonreilly/qubit-lattice-axiom-framework/blob/claude/ym4d-hard-route/.claude/science/physics-loops/ym4d-hard-route-20261030/library/astra63-polyakov.md
