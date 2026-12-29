---
name: An exact shift mean at the upper exponential rate
does: Produce a positive eigenfunctional even when the normalized sequence has deep valleys or summable tails.
use_when: Limsup growth is known, successive ratios fluctuate, and only finitely many shifts must be compared at once.
kind: comparison
field: Commutative algebra
status: proved
checked: CHECKED by Codex. Recomputed the boundary estimate, the normalization factor and the strict-rate test.
source: https://hexagonmath.org/2612.09659v1 §§3–5, forward envelope, geometric windows and descending averaging.
found: 2026-12-28
---

## Statement

PROVED. Take $b_n>0$ for $n\ge0$ with $0<r=\limsup b_n^{1/n}<\infty$. Write $Tf(n)=f(n+1)$ and
$E_n=\sum_{k\ge0}(2r)^{-k}b_{n+k}$.
On the real sequences satisfying $|f|\le C_f E$ there is a positive linear functional $\Lambda$ with $\Lambda b=1$, $\Lambda E=2$ and $\Lambda Tf=r\Lambda f$. Hence $\Lambda P(T)b=P(r)$ for each polynomial $P$. If such sequences $u_j$ obey $\Lambda u_{j+1}=\Lambda Tu_j$ and $|\Lambda u_j|\le C s^j$ for $0<s<r$, all those means vanish.

## Why it works

CHECKED. $E=b+TE/(2r)$ gives shift closure. For every $1<\gamma<2$, $b_n/r^n\le C_\gamma\gamma^n$, so $E_n/r^n$ has the same root limsup one. For $0<t<1$ normalize weights $w_n\propto t^{|n-N|}r^{-n}$ by $\sum w_n E_n=1$. Choose arbitrarily large $N$ with $E_N/r^N\ge((1+t)/2)^N$. Then $w_0E_0\le E_0(2t/(1+t))^N$. Adjacent ratios give
\[
|\sum w_n(Tf-rf)_n|\le r C_f(w_0 E_0+t^{-1}-1).
\]
Take $t\uparrow1$ with boundary error tending to zero and a simultaneous cluster point in the product of the bounded value intervals. The limit on $b$ is $1-1/2$ by the envelope identity. Double it. Finally $r^j|\Lambda u_0|\le Cs^j$ forces zero.

PROVED application. Two adjacent resolution bounds coincide where the old length theory vanishes. Dimension shifting in the second module supplies the displayed recurrence. Average in decreasing order of growth to preserve vanishing for slower modules. Comparing the resulting complete homogeneous polynomials bounds how many distinct rates survive.

## Limits

CHECKED. Equality of rates is useless here ($u_j=r^jb$). The functional need not commute with infinite sums. It kills finite support since a sufficiently far shift is zero. No full replay of the homological axioms or Lean files.

CHECKED finite alternative derived here. For $P(z)=z^2-4z+5$ the positive polynomial multiplier with coefficients $(3125,2500,1375,600,205,44)$ in ascending order gives $15625+29z^6+44z^7$. If $(P(T)b)_j\le2L$ for $0\le j\le5$, at least one of $b_0,b_6,b_7$ is at most $L$. Multiply and sum, since the right side has total weight $2\cdot7849=15698$. This needs no growth assumption or sign of $b$. Lean checked both steps in work/Shift.lean.

## Tried on

- Yang–Mills (2026-12-28) — ARGUED, open for an obstruction argument. If no fixed physical side succeeds infinitely often, a finite anchored defect sequence after deleting a prefix is bounded above and bounded away from zero, so its rate is one. Try to force its shift mean to vanish by a strict one-sided inequality with a bounded telescoping term. Kill on the constant positive sequence or any periodic positive sequence satisfying the proposed inequalities. The required strict Wilson input is missing. A subsequence where the coupling increment is favorable need not have positive mean.
- Yang–Mills across physical sizes (2026-12-28) — CHECKED implication for a signed three-size estimate in [the finite-volume test](../coverage.md#finite-volume-test). ARGUED as a way to reject a proposed comparison. No such estimate was obtained.
- Growth of Betti numbers over local rings (2026-12-28) — PROVED in the paper for separating distinct rates. It does not by itself resolve rationality of Poincaré series.
