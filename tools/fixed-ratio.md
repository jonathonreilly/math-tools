---
name: Amplifying multiplicative collisions at a fixed ratio
does: Turn prime-supported pairs with one common image ratio into large level sets by balanced choices.
use_when: Exact pairwise equality is hard but all parameter-dependent factors cancel in a ratio.
kind: counting
field: Multiplicative number theory
status: conditional
checked: Ratio identity, support packing and logarithmic scale by hand (Codex)
source: https://hexagonmath.org/2612.08060v2 §§2–4, Lemmas 2–3, equations (3) and (8), pp. 2–5
found: 2026-12-26
---

## Statement

PROVED implication. Let $H(k)=k\sigma(k)$ with $\sigma$ the sum of divisors, $f(n)=\#H^{-1}(n)$. Fix pairwise distinct nonconstant integer polynomials $P_i$, $1\le i\le r$, with positive leading coefficients. Put $U_s=\prod P_i(s)^{a_i}$, $V_s=\prod P_i(s)^{b_i}$ for distinct fixed nonnegative integer exponent vectors, $D$ the larger weighted degree. Suppose $H(U_s)/H(V_s)=\rho$ whenever these values $P_i(s)$ are distinct primes. If at least $X^\eta$ positive $s\le X$ succeed for arbitrarily large $X$, $\eta>0$, then
\[
 \limsup_{n\to\infty,\ f(n)>0}\frac{\log f(n)\log\log n}{\log n}
 \ge\frac{\eta\log 2}{2D}.
\]
Infinitely many successes alone give unbounded multiplicity.

## Why it works

CHECKED. After a fixed prefix each $P_i$ increases. Greedy disjoint prime supports cost at most $r^2$ parameters per choice. For $m$ chosen pairs use $U$ at exactly $\lfloor m/2\rfloor$ indices, $V$ elsewhere. The resulting products are distinct by one differing exponent. Multiplicativity gives one image $\rho^{\lfloor m/2\rfloor}\prod H(V_s)$. Hence $n\ge f(n)\ge2^m/(m+1)$ while $\log n\le m(2D\log X+O(1))$ by $H(p^j)\le(j+1)p^{2j}$.

PROVED design. For translated factors $F,F+\Delta$ choose $\lambda-\mu=\Delta$, $\mu>0$. If $F/\lambda,(F+\Delta)/\mu$ are primes, the ratio of their images is $(\mu/\lambda)^2 F/(F+\Delta)$ since their shifted numerators agree. Pair two blocks with opposite exponents to cancel the residual fractions.

## Limits

The paper reports 60 polynomials with $D=124$ and a Lean formalization. I did not replay admissibility or that formalization. The required frequency is assumed. No unconditional disproof follows.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED. No direct use. Disjoint supports give exact multiplicativity, which neighboring Wilson boxes lack.
- Erdős problem 1060 and primitive equal-image pairs (2026-12-26) — ARGUED. Check disjoint supports and local prime obstructions before invoking any density conjecture. The frequency input remains open.
