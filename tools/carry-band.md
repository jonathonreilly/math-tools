---
name: Isolating a band of binary carries by a shared modulus
does: Combines a common residue test for background summands with a finite carry identity to exclude polynomial relations.
use_when: A marked block survives arbitrary deletions and each summand may violate a different congruence.
kind: algebraic
field: Diophantine approximation
status: proved
checked: CHECKED by the reader for truncation, divisibility, common-test bounds and the repeated mark.
source: https://github.com/DavidDiazMerino/erdos-247-square-packets/blob/58e6c7827d260fe642c28d59251f3e954075d2dd/square-packets.pdf §§1–3 pp. 2–4 Lemma 2 and stage construction, §§5 and 7 pp. 6 and 8
found: 2026-12-26
---

## Statement

PROVED. Write $\xi(A)=\sum_{a\in A}2^{-a}$ for $A\subset\mathbb Z_{>0}$. Take integers $d\ge1$, $t\ge W\ge0$, $L>W$, $N=t+L+2$. Let $r_j(s)$ count ordered length-$j$ tuples with repeats from $A\cap[1,N]$ summing to $s$, including the empty tuple of sum zero. Suppose all sums through length $d$ lie in
\[
 [0,t-L]\ \cup\ [t-W,t]\ \cup\ [t+L,\infty).
\]
For $P=\sum_{j=0}^d c_j X^j\in\mathbb Z[X]$ put
\[
 B=\sum_{j=0}^d |c_j|(1+j2^{\max(j-1,0)}),\qquad
 H_j=\sum_{s=t-W}^t 2^{t-s} r_j(s).
\]
If $B(N+1)^d2^W<2^L$, then $P(\xi(A))=0$ implies $\sum_j c_j H_j=0$.

PROVED construction for all $1\le d\le n$. Choose integers $n\ge64$, $p=n+1$, $v\ge n^6$, $v\equiv1\bmod p$, $u_i=v^{n^i}$ for $0\le i\le n$, $D=u_n$, $F=D^6$, $m=((D^2-1)/p)^2$. Take $v$ large enough that $n(F+1)^n 2^{n^2}<2^v$. Require $m\in A$. Up to $F$, allow $[m,m+n]$ and any background positions $x$ satisfying $x\bmod u_i^2\le u_i$ for at least $n$ of the $n+1$ indices. Then no degree-$d$ relation with $B<n$ exists.

## Why it works

CHECKED. Multiply truncated powers by $2^t$. Left terms are multiples of $2^L$, the band is integral and the right tail costs at most $(N+1)^d2^{-L}$ per power. Replacing the truncation by the full number costs at most $j2^{\max(j-1,0)}2^{t-N}$. The integer formed by the left and middle terms of a relation therefore vanishes. The signed band alone is divisible by $2^L$ and strictly smaller in magnitude. Keeping the whole band matters. At $t=2m+2$ the four pairs from $m,m+1$ have total weight $9$.

Any sum $s$ of at most $n$ background positions has one common passed test $u$, so $s\equiv T\bmod u^2$ with $0\le T\le nu$. For $1\le r\le n$ the equation $s+a=rm+b$ with $0\le a,b<2v$ forces $p^2(T+a)\equiv r+p^2b\bmod u^2$. Both sides are below $u^2$ since $n+p^2(n+2)u<u^2$. Equality would imply $p^2\mid r$. Thus $|s-rm|\ge2v$. Take $W=n^2$, $t=dm+W$, $L=v$ so $N\le F$. A tuple with fewer than $d$ band terms stays at least $2v-W$ from $t$. The others have length $d$ and land inside the band. Now $H_d>0$ and all lower $H_j$ vanish. For iteration replace $n$ by $F+1$ after each stage. All earlier positions pass every later test by size, so retaining every mark excludes every fixed nonzero polynomial.

## Limits

CHECKED the broken cubic test in §5 by integer cubing and a separate count. Take $m=20736$, $t=3m$ and positive squares $x$ through $t+66$ satisfying either $x\le1024$ and $|(x\bmod1024)-256|\ge64$, or $x+2112\le t$ and $x\equiv256\bmod1024$. Adding $m+1$ leaves the number of ordered triples at $t$ equal to 13, yet the nearest integer to $2^t\xi^3$ changes from 13 to 15 modulo $2^{64}$ in the log.

CITED antecedent in the draft, the nested gaps method. The arithmetic construction supplies the gaps. It does not handle all squares. By the CITED three-square theorem, each interval of eight consecutive positive integers contains a number congruent to $3\bmod 8$ represented by three odd squares. I did not replay the source's formalization or check all density assertions.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED. No use seen for the Wilson pressure difference. The integer rounding step would require an exact discrete expansion with two empty bands.
- Erdős problem 247 (2026-12-26) — ARGUED. Worked for the prescribed supports. Test the right gap first on any enlargement. It already fails at degree three on the full squares.
