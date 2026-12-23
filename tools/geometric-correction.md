---
name: Canceling the tail of a geometrically weighted rank test
does: Choose one constant correction that localizes the forcing in a recursive sign test.
use_when: A bounded alphabet gives a shared last-letter recurrence and a split can be read from either end.
kind: algebraic
field: Enumerative combinatorics
status: proved
checked: Codex checked polynomial divisibility and the prefix recurrence including the empty host
source: https://hexagonmath.org/2612.05927v1 §§2–3, equations (2.1)–(3.5), pp. 2–5
found: 2026-12-22
---

## Statement

PROVED. For a finite word $T$ of positive integers let $F_T$ count distinct words by sum of letters, including the empty word, embeddable as a subsequence with each letter at most its matched host letter. Fix $M\ge3$ bounding the host, put $K=x+\cdots+x^M-1,\ P_T=1+KF_T$. For $0\le b\le1$ set
$$
\gamma=\frac{b^M}{1+b+\cdots+b^{M-1}-b^M},\quad
A_T=\frac{1-tx}{1-bx}(F_T+\gamma),\quad
J=(1-tx)\frac{1-\gamma K}{1-bx}.
$$
For any real $t$, $J$ has degree at most $M$, and $A_{HMY}=A_H P_Y+J F_Y=A_Y P_H+J F_H$. If $\max T=M$, for $i>M$, $[x^i]A_T=\sum_{d=1}^M[x^{i-d}]A_{T_d}$, with $T_d$ the prefix strictly before the last host letter at least $d$.

## Why it works

CHECKED. The first prefix failing to fit $H$ ends at the inserted maximum in a greedy embedding. Hence $F_{HMY}=F_H+P_H F_Y$, symmetric by expansion. Separately $F_T=1+\sum_d x^d F_{T_d}$ by the last letter. In either identity the correction leaves exactly the factor $1-\gamma K$, which vanishes at $1/b$ for $b>0$. At zero the denominator is one. At the source choice $t=1+b/3+19b^2/60$, induction propagates nonpositivity of the test from index two onward, with both split orders used to compensate a rising arm.

## Limits

Divisibility alone proves no sign. Using a larger ceiling in the last-letter recurrence introduces missing letters. I did not replay the reported Lean proof or the parameter certificates in the appendices.

## Tried on

- Yang–Mills mass gap (2026-12-22) · ARGUED. No direct use seen. A transfer resolvent has many spectral poles. A second distinct surviving pole already defeats a single scalar correction.
