---
name: Quadratic block selection without spectral projections
does: Simulate two independent polynomial actions on chosen blocks from one approximate signed copy of an operator.
use_when: The approximating algebra contains a signed first power but no usable block idempotents.
kind: algebraic
field: Operator theory
status: proved
checked: Codex derived the displayed error estimate directly by telescoping. The paper-specific approximation estimates are inputs.
source: https://arxiv.org/pdf/2612.37462v1 §3, Proposition 3.5, Lemma 3.6 and Theorem 3.7, PDF pp. 21–23
found: 2026-12-29
---

## Statement

PROVED · Mechanism of Prop. 3.5. CHECKED · Explicit general bound. Let \(x,T\) be contractions on a complex Hilbert space. Orthogonal projections \(Q_+,Q_-\) have mutually orthogonal ranges and commute with \(x\). Write \(S=Q_+-Q_-\). Suppose \(\|T-x\|,\|y(T)-xS\|\le\eta\le1\) for a polynomial \(y\) with \(y(0)=0\). For polynomials \(p_\pm\) of degree \(\le d\) with coefficient absolute sums \(\le M\),
\[
\left\|\sum_{\pm}\frac{y(T)^2\pm T y(T)}2 p_\pm(T)
 -\sum_{\pm} Q_\pm x^2p_\pm(x)\right\|\le 2(3+d)M\eta .
\]
The constructed polynomial has no constant or linear term. If the target is contractive, divide by the larger of one and the approximant norm to stay contractive, at most doubling the error.

## Why it works

CHECKED · \(S^2=Q_++Q_-\), so \(((xS)^2\pm x(xS))/2=x^2Q_\pm\). The square error is at most \(3\eta\) since \(\|y(T)\|\le2\), and the mixed product costs at most \(3\eta\). Telescoping costs at most \(dM\eta\) for either polynomial. The two missing low powers make the construction iterable. For a tree of orthogonal blocks the error inherited from children is a maximum, so worst-level errors add over depth.

PROVED · The paper chooses a different power and phase on each good block to align matrix coefficients. The positive contribution is fixed at a coarse level before a much finer truncation makes projection tails negligible.

## Limits

A small operator norm of the target gives no general coefficient bound \(M\). The paper estimates that conditioning separately. Too much growth in \(M\) defeats iteration. No claim about the entire invariant subspace problem follows here.

## Tried on

- ARGUED · Yang–Mills (2026-12-29) — No direct use seen. In an exactly repeated positive block, every polynomial acts identically on the two copies, precluding an accurate signed copy away from zero. Tiny splittings can demand large coefficients.
