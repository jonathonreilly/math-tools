---
name: Antidiagonal log-concavity from continued-fraction minors
does: Turn a triangular recurrence with decreasing weights into log-concavity along constant-index-sum lines.
use_when: A fixed-row moment inequality points in the wrong direction for a diagonal enumeration.
kind: counting
field: Enumerative combinatorics
status: proved
checked: CHECKED by Codex for the two inductions and a shorter last step
source: https://hexagonmath.org/2612.08349v1 · §3, minor lemma and continued-fraction theorem
found: 2026-12-26
---

## Statement

PROVED. Let $d_0\ge d_1\ge\cdots>0$. Define $r_k(0)=1$ for $k\ge0$, $r_0(m)=0$ for $m>0$ and $r_{k+1}(m)=r_k(m)+d_k r_{k+2}(m-1)$ for $m>0$. Then for all $k,m\ge0$,
$$r_{k+1}(m+1)^2\ge r_k(m+2)r_{k+2}(m).$$

## Why it works

CHECKED. The identity $r_i(l)=\sum_{p<i}d_p r_{p+2}(l-1)$ for $l>0$ gives nonnegative minors $r_i(l)r_k(m)-r_i(m)r_k(l)$ for $i\le k,l\le m$. At l=0 use monotonicity in k. To increase k by one, the increment is $d_k$ times a sum of the preceding-order minors with rows $p+2,k+2$ and weights $d_p$ for $p<i$.

Write $P,U$ for rows k,k+1 at m+1, $Y,W$ for rows k+1,k+2 at m and $A=r_k(m+2)$. Summing minors gives $PU\ge AY$. For $m>0$ put $Z=r_{k+3}(m-1)$. Induction gives $W^2\ge UZ$. Thus
$$UY-PW=d_kW^2-d_{k+1}UZ\ge0.$$
The resulting relation is $U/W\ge P/Y$, so $U^2\ge PUW/Y\ge AW$. At m=0 use $W=Y=1$ and $U\ge P$.

## Limits

Positivity suffices for the minors. The final step uses decreasing d. No assertion of fixed-row log-concavity follows. I did not verify the separate generating-function identification for permutations.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED. No direct use. The transfer trace has no identified recurrence with this shift and monotone weights.
