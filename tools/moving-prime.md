---
name: Marking a prime at a moving cutoff
does: A monotone maximum over divisor splits has a short-window bound with no divisor multiplicity.
use_when: An existential divisor cutoff makes the admissible set disconnected.
kind: counting
field: Analytic number theory
status: proved
checked: Monotone inverse-image and marked weight estimate by Codex (hand check)
source: https://hexagonmath.org/2612.05803v1 §16, equations (16.1)–(16.2), p. 33
found: 2026-12-22
---

## Statement

PROVED in the paper's weights. CHECKED version. Let $R=AB$ be squarefree, $\log R\ge cL>0$ and $F,Y>0$ fixed. Put
$M(R)=\max_{DE=R,\ E\le Y}(\log F-3\log D)$, empty maximum $-\infty$. Give each factor weight $w(A)/A$, $w$ nonnegative multiplicative on squarefree numbers. Suppose unmarked factors and factors with one prime removed lie in a set with total such weight at most $H$, and $\sum_{\log p\in J}w(p)\log p/p\le K$ for every unit interval $J$. Then the total product weight with $M(R)-\log R$ in any unit interval is at most $2KH^2/(cL)$.

## Why it works

CHECKED. Majorize one by $\sum_{p\mid R}\log p/(cL)$. Fix the unmarked factors. As the marked prime increases, each split either loses eligibility or stays eligible with nonincreasing score. The maximum minus $\log R$ decreases at least unit speed in $\log p$. Eligible marks therefore lie in an interval of length at most one. Sum both choices of marked side.

## Limits

The winning split can change. Monotonicity must hold for every labelled split separately. Multiple prime occurrences need a separate cost. I did not check the later signed reference-term estimates.

## Tried on

- Yang–Mills (2026-12-22) — ARGUED. No direct use seen. Wilson blocking has no known monotone score under a freely variable prime mark.
- Quadratic parity problem (2026-12-22) — PROVED use. This pays for a moving boundary once even if many divisors witness the same deletion.
