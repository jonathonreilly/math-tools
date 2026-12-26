---
name: Moment obstruction to a symmetric convolution root
does: Rule out near saturation by forcing a limiting autocorrelation whose symmetric square root has an impossible moment matrix.
use_when: A sharp relaxed kernel may fail to come from a nonnegative symmetric window.
kind: counterexample
field: Extremal analysis and additive combinatorics
status: proved
checked: CHECKED by Codex by independently recovering the even moments and the negative variance test.
source: https://arxiv.org/pdf/2612.41028v1 — §4, Theorem 4(2), (14), pp. 9–11
found: 2026-12-26
---

## Statement

PROVED. No even probability measure $w$ on $[-1/2,1/2]$ has autocorrelation density
$$K(x)=(4/3-2|x|+2|x|^3/3)\mathbf1_{|x|\le1}.$$
This excludes weak approximation by autocorrelations of such measures too. The source applies the obstruction after a two-ended renewal inequality and a tightness argument to show strict separation from $\alpha\beta=8/9$ for its deterministic symmetric nonnegative window problem.

## Why it works

CHECKED. If $X,Y$ are independent with law $w$, integrate the proposed density. The moments of $X-Y$ of orders $2,4,6$ would be $1/9,1/30,1/70$. Odd moments vanish. Recursively solve
$$2m_2=1/9,\qquad 2m_4+6m_2^2=1/30,\qquad 2m_6+30m_4m_2=1/70.$$
This forces $m_2=1/18,m_4=1/135,m_6=11/11340$. But $E(X^3-2X/15)^2=m_6-4m_4/15+4m_2/225<0$. Compactness and continuity of convolution give the closure assertion.

In the application a nonnegative dual deficit bounds the tail integral of the autocorrelation beyond 1. By symmetry this dominates the square of the window mass beyond $1/2$. After taking a tight limit, saturation at one boundary forces the cubic kernel via a renewal equation.

## Limits

Without symmetry the one-sided triangular density $2(1-x)$ on $[0,1]$ realizes this very kernel. Without tightness one must first control escape of mass. The two-ended asymptotic formula is CITED by the paper from Cintioli. Its proof and the source's separate Lean package were not replayed.

## Tried on

- Yang–Mills mass gap (2026-12-26) — ARGUED, open only as a falsifier. If a proposed extremal step assumes two independent reflected halves with identical even scalar marginals, invert its first three even moments and test the Hankel determinant $m_2m_6-m_4^2$. Reflection positivity alone does not give two independent halves. Conditional mixtures must be kept.
- Optimal symmetric windows for Sidon bounds (2026-12-26) — Worked in the source to exclude the unrestricted limiting constant. No explicit size of the separation follows from compactness.
