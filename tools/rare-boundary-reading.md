---
name: "Failure of uniform postselection mixing with stretched tails"
does: "Construct a fast-decaying quantum interaction whose low-temperature conditional influence stays maximal."
use_when: "A proof passes from small interaction tails or additive correlations to estimates uniform in all boundary readings."
kind: "counterexample"
field: "Quantum statistical mechanics"
status: "proved"
checked: "Scan author checked the first-flip amplification and the passage from rare projectors to both mixing obstructions."
source: "Capel, Alhambra and Pérez-García, https://arxiv.org/pdf/2612.37553#page=5, (12)–(15), Main result 3 and Appendix B."
found: 2026-12-23
---

## Statement

At sites of the line take basis $0,1,b,f$, rank-one projections $\Pi$ onto its elements and $X=|0\rangle\langle1|+|1\rangle\langle0|$. For $0<\gamma<1$, sum interactions $-e^{-s^\gamma}\Pi_i^1 X_{i+s}-e^{-s} X_i\Pi_{i+s}^f$ for $s\ge1$. In the infinite-volume thermal state of the paper at sufficiently small positive temperature, for every minimum separation $r\ge1$ the supremum of $|\omega(AC)/\omega(A)-\omega(C)|$ over finite intervals that far apart, $A\ge0$, $\omega(A)>0$, $\|C\|\le1$, equals two. For positive $C$ of positive mean the relative error divided by $\omega(C)$ is unbounded.

## Why it works

Postselect many widely separated zero intervals among blanks. Compare a distant blank with an emitter by counting first flips in each interval. The loss compounds over exponentially many intervals. A separate return-weight bound excludes paths that miss intervals. The probability of no blanks in the target tends from zero to one under that conditioning.

## Limits

The selected region grows extremely rapidly. The example uses noncommuting interactions and stretched tails. It gives no failure at a fixed support size or for finite range.

## Tried on

- Yang–Mills mass gap (2026-12-23). Failed as a generic justification for replacing a fine-law expectation by a worst exterior. Check the maximum support allowed and the cost of rare readings before making that substitution.
