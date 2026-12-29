---
name: Averaging modular zero tests after exact block counting
does: Estimate a Boolean combination of long integer equalities by averaging prime-specific counts recovered without wraparound.
use_when: Many assignments share a short block and large coefficients make direct equality expansion costly.
kind: counting
field: Circuit complexity
status: proved
checked: Bad-prime count and a binomial lift by Codex
source: https://hexagonmath.org/2612.07686v1 §§2–3, Averaging over primes and Steps 1–2
found: 2026-12-26
---

## Statement

PROVED. Fix positive integers $r,B$ and an integer $k\ge0$. On finite nonempty $\Omega$, take $r$ integer tests $|Y_j(x)|<2^B$ and any Boolean function of their zero bits and $x$. Replace zero by divisibility by $p$ and average acceptance fractions over the primes $\mathcal P$ in $(P/2,P]$, $P\ge4$. Absolute error is at most $rB/(|\mathcal P|\log_2(P/2))$. On each block of size at most $2^k$ recover the count for a given prime as a least nonnegative residue modulo $p^e$, where $e$ is least positive with $p^e>2^k$. For fixed auxiliary inputs the polynomial degree in the tests is at most $(2e-1)r(p-1)$.

## Why it works

A nonzero value has at most $B/\log_2(P/2)$ distinct offending primes. Union over rows at a fixed input before averaging over inputs. Multilinearly extend the Boolean rule and substitute $1-Y_j^{p-1}$ to obtain $F$ correct modulo $p$. Apply the CITED Beigel–Tarui amplifier before summing. CHECKED independently with
$$A(t)=\sum_{i=e}^{2e-1}\binom{2e-1}i t^i(1-t)^{2e-1-i}.$$
It is divisible by $t^e$ and its complement by $(1-t)^e$. Thus the sum gives the exact modular-test count, including an all-accepting block.

## Limits

Using equality instead of strict inequality in the modulus choice loses a full block. This is additive error. The speedup also needs efficient joint evaluation of the expanded gates. I did not check the downstream complexity transfer.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED. No use seen. Additive counting error does not survive division by an exponentially small partition function.
