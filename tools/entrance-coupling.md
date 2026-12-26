---
name: Power decay from one-scale overlap and an overshoot moment
does: Convert a fixed overlap of entrance distributions into a power bound on distant observations in a decreasing chain.
use_when: A recursion descends through scales, convergence has no known rate and a jump may skip many scales.
kind: decay-and-gaps
field: Renewal theory
status: proved
checked: Codex checked the induction and derived a maximal-coupling version allowing any fixed positive overlap.
source: https://arxiv.org/pdf/2612.41078v1 pp. 42–46, (4.26)–(4.28) and Lemma 4.10, especially (4.44)–(4.45)
found: 2026-12-26
---

## Statement

PROVED in the paper for visit probabilities using a weighted difference bound. CHECKED general version. Let a Markov chain on positive integers strictly decrease until it stops at one. Write $H_b(i)$ for the law of its first state at most $b$ from $i$. Fix integers $A\ge2,b_0\ge1$. Suppose whenever $b\ge b_0$, $i,j\ge Ab$,
\[
 \|H_b(i)-H_b(j)\|_{\rm TV}\le\theta<1,\qquad
 E_{U\sim H_b(i)}(b/U)^s\le C
\]
for fixed $s>0$, with total variation equal to half the $\ell^1$ distance. For any $m\ge1$ let $F_m(i)$ be the expectation of a real payoff in $[0,1]$ depending only on the path starting at its first entrance into $[1,m]$, including that state. For any $0<\omega<s$ with
\[
 (2A)^\omega\theta^{1-\omega/s}(2C)^{\omega/s}\le1
\]
one has $|F_m(i)-F_m(j)|\le(2A\max(m,b_0)/\min(i,j))^\omega$. Some such $\omega$ always exists. In particular there is a limit at infinity with the same error bound.

## Why it works

CHECKED. Use induction on $h=\min(i,j)$. Below $2A\max(m,b_0)$ the bound is trivial. Otherwise take $b=\lfloor h/A\rfloor$ and maximally couple entrance states $U,V$ by first matching common probability masses. The strong Markov property reduces the difference to $E[F_m(U)-F_m(V)]$. On disagreement the inductive bound loses $(h/\min(U,V))^\omega$. Hölder pays for it by the displayed factor because $h/b\le2A$ and the larger inverse power is at most the sum of both. Agreement costs zero.

PROVED. The paper builds the chain from a positive recurrence $y_1=1$, $y_j=\sum_{k<j}C_{jk}y_k>0$ with nonnegative entries. Use $Q(j,k)=C_{jk}y_k/y_j$. The $(i,k)$ entry of $(I-C)^{-1}$ is the probability of visiting $k$ from $i$ times $y_i/y_k$, since factors telescope along paths and visits never repeat. Its entrance estimates come from block renewal limits and control of long logarithmic jumps.

## Limits

The overlap bound must hold jointly across starting states at the same threshold. Small mean jump size alone does not rule out disjoint residue classes. The paper's block estimates require more than the bounded payoffs treated here. Its renewal and martingale limit theorems were not independently rebuilt.

## Tried on

- Yang–Mills mass gap (2026-12-26) — ARGUED, untested. Try a positive backward recursion for a scale-dependent Wilson observable after removing the common bulk contribution. First look for a conserved flux giving disjoint entrance supports, then for a uniform negative moment of the entered scale. A signed recursion or loss of configuration data in the index prevents this use. A power in the scale ratio is not by itself a physical mass gap.
