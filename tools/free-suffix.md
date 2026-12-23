---
name: Removing a pure suffix by formal conjugation
does: Put a two-letter noncommutative series into a normal form with bounded final runs.
use_when: A distinguished one-letter specialization is a pure power, including an inseparable power.
kind: algebraic
field: Noncommutative formal series
status: proved
checked: CHECKED here, suffix product rule, convergence and conjugation identity by hand
source: https://arxiv.org/pdf/2612.32240v1 §7 pp. 17–18, before Proposition 7.1 and reused in §13
found: 2026-12-22
---

## Statement

PROVED. Work over a division ring with free noncommuting letters $x,y$ commuting with coefficients, completed by total degree. If $H(x,0)=x^q$ for an integer $q\ge1$, there is a unit $V$ with $V(x,0)=1$ and series $B_r$ such that
\[
 V^{-1}HV=x^q+\sum_{r=0}^{q-1}B_r yx^r.
\]
No division by $q$ is required.

## Why it works

Define $R(A)$ by $[w]R(A)=[wx^q]A$. If $B(x,0)=B(0)$, then $R(AB)=A R(B)+R(A)B(0)$ because the only shorter pure suffix from $B$ is empty. Set $V=\sum_{j\ge0}H^j R^{j+1}(H)$. CHECKED only $j$ up to the target degree can contribute, and only the first summand survives setting $y=0$. Each $R^{j+1}(H)$ specializes to a constant, with nonzero constant only when $j=0$. Applying the product rule gives $R(V)=\sum H^jR^{j+2}(H)$ and $R(HV)=H R(V)+R(H)=V=R(Vx^q)$. Thus $HV-Vx^q$ contains $y$ in every word and has no forbidden suffix. Left multiplication by $V^{-1}$ preserves these two properties.

## Limits

Formal convergence alone. The even simpler operation of dropping all words ending in $x^q$ would generally alter the conjugacy class. I did not check the later choices of independent tangent directions.

## Tried on

- Yang–Mills (2026-12-22) — ARGUED no direct use. In a loop expansion test whether the pure sector is exactly a power and whether the conjugator and inverse are uniformly summable. No such estimates here.
- Algebraic division rings in positive characteristic (2026-12-22) — PROVED as a normalization step in the paper's lifting method. It survives when ordinary differentiation of the pure power vanishes.
