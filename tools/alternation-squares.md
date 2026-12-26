---
name: Alternating signs certified by two recurrences
does: Prove optimality of alternating signs even though individual interaction losses have mixed signs.
use_when: The interaction kernel is a positive mixture of geometric lags and position weights vary sharply.
kind: comparison
field: Discrete optimization
status: proved
checked: CHECKED by Codex for the squared recurrence, boundary coefficients and last-break strictness
source: https://hexagonmath.org/2612.08365v1 · Chain weight lemma, sum of squares and coefficient positivity parts
found: 2026-12-26
---

## Statement

PROVED (core identity). For integer $d\ge1$, weights $w_0,\ldots,w_d>0$, $0\le x<1$, maximize $-\sum_{i<j}s_i s_j w_iw_jx^{j-i-1}$ over signs, taking $0^0=1$. Set $L_0=R_{d+1}=0$, $L_{i+1}=w_i-xL_i$, $R_i=w_i-xR_{i+1}$. If $R_1,\ldots,R_d>0$ and $D_i=R_i-xL_i>0$ for $1\le i<d$, only the two alternating patterns maximize. The same holds for positive finite mixtures satisfying the tests at each x.

## Why it works

CHECKED. Write $s_i=(-1)^ie_i$, $u_i=R_{i+1}-e_i\sum_{j>i}(-x)^{j-i-1}e_jw_j$. Then $u_d=0$, the loss from alternation is $\sum w_i u_i$ and
$$R_{i+1}-u_i=e_i e_{i+1}(R_{i+1}+xu_{i+1}).$$
Square, multiply by $L_{i+1}/R_{i+1}$ and sum over $i<d$. Twice the loss becomes
$$\frac{w_0}{R_1}u_0^2+\sum_{0<i<d}\frac{w_iD_i}{R_iR_{i+1}}u_i^2.$$
Indeed the interior coefficient telescopes from $L_{i+1}/R_{i+1}-x^2L_i/R_i$. At the last sign error in e, $u_i=2R_{i+1}$. For weights from $\prod_j(b_j+z)(1+b_jz)$, at $x=b_j\in(0,1)$ deleting that factor leaves coefficients q and $D_i=(1-x^2)q_{i-1}$, $R_i=q_{i-1}+xq_{i-2}$ (outside entries zero).

## Limits

Negative mixture weights or an uncontrolled denominator void the test. A quantitative penalty needs lower bounds on the positive coefficients. The formula by itself does not cover arbitrary retuning.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED. A sign choice for a reflected observable could be optimized if its lag expansion is positive. Alternation also works for the free field and establishes no spectral gap.
