---
name: Avoiding square divisors under prime-cluster weights
does: Protect auxiliary linear forms from prime squares while forcing all intervening primes onto prescribed shifts.
use_when: A squarefree sieve must coexist with a pre-sieved progression and deliberately forced composite offsets.
kind: counting
field: Analytic number theory
status: proved
checked: Codex checked the lift count, midpoint obstruction and power saving in the error sum.
source: https://hexagonmath.org/2612.08223v1 §§3–4, shifts and comparison of residue weights
found: 2026-12-26
---

## Statement

PROVED. Fix distinct integer shifts $h_1,\ldots,h_k$. On $X\le u<2X$, $u\equiv v\bmod W$, let
$$w(u)=\left(\sum_{d_i\mid u+h_i}\lambda_{\mathbf d}\right)^2,\quad
E=(\sum|\lambda_{\mathbf d}|)^2,\quad T=\sum_u w(u)$$
for finitely supported real coefficients. For any multiple $M$ of $W$, call a lift allowed if no $u+h_i$ shares a prime with $M$. With $b>0$ allowed lifts each has weight at most $T/b+O(E)$. If $W$ is squarefree and $v$ allowed, an odd prime $q\mid W$ costs at most $T/q+O(E)$ for $q^2\mid 2u+h_i+h_j$. For odd prime $q>k$ outside $W$ not dividing any $2h_s-h_i-h_j$, the cost is at most $T/[q(q-k)]+O(E)$. Here $i<j$, and $q$ in both cases is prime.

## Why it works

CHECKED. Expand the square. Terms sharing primes with $M$ vanish on every allowed lift. The others either conflict or specify a single class modulo a common multiple coprime to $M$, so their counts differ by at most one. Average over lifts. Inside $W$ take $M=Wq$, outside take $M=Wq^2$. The bad outside class is allowed precisely because the forbidden midpoint congruences fail.

PROVED. Choose $B=k+\binom k2$, $h_s=2^L B!2^s$ with $L\ge2$, $2^L\ge B!2^k$. Differences are practical and no midpoint occurs. Force each missing offset composite using its own large prime, with total reciprocal sum below $1/(4k\binom k2)$. Avoid other small odd divisors by CRT and take $v$ odd. Once the small-prime cutoff exceeds all nonzero midpoint differences, summing over larger squares costs $O(T/z+\sqrt X E)$ for cutoff $z>2k$.

## Limits

ARGUED. The shifts and covering primes must be fixed first. For the paper's CITED Maynard input, $E\ll X^{2/5}(\log X)^{O(1)}$, $T\gg X/(\log X)^{O(1)}$, leaving exponent $-1/10$ after summing errors. I did not rebuild the prime-weight theorem.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED — no use seen. The method needs divisibility classes with uniform counting errors.
