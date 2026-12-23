---
name: Squarefree grouping with a Farey certificate
does: Excludes a whole class of divisor quotients with one adjacent-fraction witness.
use_when: The candidates vary by square multiples of a small list of cores.
kind: computation-to-proof
field: Diophantine equations
status: proved
checked: CHECKED by Codex, adjacent-fraction obstruction by hand and general integer exclusion in Lean 4.33.1
source: https://arxiv.org/pdf/2612.33466v1#page=7 (§3, Lemma 8 and application, p. 7)
found: 2026-12-22
---

## Statement

PROVED. For positive integers $F,T$, group all divisors $U\mid T$ as $U=rs^2$ with $r$ squarefree. For each possible $r$ put $D=Fr$ and choose an integer $S\ge\lfloor\sqrt{T/r}\rfloor$. If positive integers $a,b,c,d$ satisfy
$$bc-ad=1,\quad b+d>S,\quad a^2\le Db^2,\quad (D+1)d^2<c^2,$$
then $FU+1$ is never a square in that class.

## Why it works

CHECKED. A square would give $a/b<y/s<c/d$ since $D<(y/s)^2\le D+1$, taking the nonnegative root. The positive integers $by-as$ and $cs-dy$ then satisfy
$$d(by-as)+b(cs-dy)=s.$$
Thus $b+d\le s$, impossible. Search with continued fractions or adjacent mediants enclosing $[\sqrt D,\sqrt{D+1}]$. In the paper $T$ is the product of divisors of $n$, $F=n!/T$, $U=T/Q$. Only squarefree subsets of the primes of $T$ require tests.

## Limits

Failure to find a witness leaves the case open. The interval forgets divisibility and may contain extraneous small-denominator rationals. At the upper end strict inequality matters. The Lean check covers the exclusion from the four inequalities and $1\le s\le S$. I did not replay the paper's bulk certificates.

## Tried on

- Yang–Mills (2026-12-22) — ARGUED, no direct use. There is no bounded-denominator condition on the two real Wilson pressures.
