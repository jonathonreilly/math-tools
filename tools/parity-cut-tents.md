---
name: Parity cost from a sum of cut costs
does: Realizes a parity penalty up to a constant and a single pair-correlation term.
use_when: Every edge rewards agreement but a balance condition makes the pair term nearly constant.
kind: construction
field: Graph cuts and approximation hardness
status: proved
checked: Reader rederived the identity by counting the change of slope and checked balance slack. The hardness reduction was not replayed.
source: Cost identity https://github.com/anthropics/crypto-notes/blob/a9d52cd52f439085d5bcb306a8c318cd258878e9/notes/000185-minimum-bisection-no-ptas/tex/graph.tex#L1-L23 | Bisection construction https://github.com/anthropics/crypto-notes/blob/a9d52cd52f439085d5bcb306a8c318cd258878e9/notes/000185-minimum-bisection-no-ptas/tex/graph.tex#L24-L48
found: 2026-12-22
---

## Statement

PROVED · For \(n\ge2\) even and \(a\in\{0,1\}\), place \(n\) binary terminals \(b_i\) and two fixed opposite anchors. For each \(0\le j\le n\) of parity different from \(a\), join one new vertex to every terminal with weight one and to anchors 0 and 1 with weights \(j,n-j\). Let \(w=\sum b_i\) as an integer. The minimal auxiliary cut cost is
\[
\psi(w)=\sum_{j\not\equiv a\ (2)}(n-|w-j|)
=C-\tfrac14\sum_{i<i'}(-1)^{b_i+b_{i'}}+\tfrac12 1_{\{w\not\equiv a\ (2)\}},
\]
where the sum runs from 0 to \(n\) and \(C=\psi(0)+\binom n2/4-a/2\).

## Why it works

CHECKED · The two placements cost \(w+n-j\) and \(n-w+j\). The lower envelope has second difference \(-2\) at \(j\) and zero elsewhere. The pair sum is \(((n-2w)^2-n)/2\). Substituting gives the same second differences, \(-1+(-1)^{w+a}\). The difference is affine, symmetric about \(n/2\) and zero at zero. Add one isolated vertex per auxiliary vertex to balance their placements when the weighted terminals and anchors already balance. For an ensemble with mean pair sum bounded by \(\xi\) in absolute value, mean cost recovers half the violation rate up to the mean constant and error \(\xi/4\).

## Limits

CHECKED · The pair term cannot be dropped without a separate estimate. Balance over the whole graph need not balance the terminals of each gadget. The note uses spreading of pair tests across equations. The proof of symmetry needs even arity.

## Tried on

- Yang–Mills (2026-12-22) · ARGUED, failed for direct use. Summing over a fluctuating auxiliary sign produces a log-sum-exp contribution. Taking the cheaper side is a zero-temperature operation and loses the entropy required at finite coupling.
