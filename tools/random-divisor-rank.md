---
name: Real rank bound for random divisor constraints
does: Bound simultaneous random-prime divisibility even when the offsets depend arbitrarily on all the controlling primes.
use_when: Pivoting modulo different random primes could fail and freezing the offsets would bias the law.
kind: bound
field: Probabilistic number theory
status: proved
checked: CHECKED by Codex by hand via a zero-row expansion with an independent copy.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Ordinary-two-point-correlations-of-multiplicative-functions-September-24-2026/final.pdf Part I §6, rank estimate for random prime divisors
found: 2026-12-22
---

## Statement

**PROVED.** Let $\mu$ be a probability law on a finite nonempty prime set $P$ with largest atom at most $\alpha$. Take independent $c,y\in P^r$ with all $2r$ coordinates independent of law $\mu$, $r\ge1$. Let $B$ be a nonsingular integral $r\times r$ matrix and $f:P^r\to\mathbb Z^r$ arbitrary. Suppose $\|B(y-y')\|_\infty\le M$ on the support pairs, $M\ge2$. Then
$$\Pr[c_i\mid(By+f(c))_i\ \forall i]\le[\alpha(1+\lfloor\log_2 M\rfloor)]^{r/2}.$$

## Why it works

Condition on $c$ and square by Cauchy. An independent copy $y'$ with the same controls removes $f(c)$ by subtraction. Fix $v=B(y-y')$. At a nonzero row there are at most $d=\lfloor\log_2 M\rfloor$ possible prime divisors. Zero rows require a separate argument.

**CHECKED.** Bound the conditional probability by $\prod_i(d\alpha+\mathbf1_{v_i=0})$. For any chosen $a$ zero rows fix $y'$ and the coordinates outside a nonsingular real minor of those rows. The $a$ remaining coordinates have at most one solution, costing $\alpha^a$. Expanding the product gives $(d\alpha+\alpha)^r$ before the square root. No modular inverse occurs.

## Limits

The estimate is useful only below 1. Sampled primes may coincide. Sampling without replacement or imposing a prior compatibility event needs a new comparison. In the paper the entries of $B$ must be independent of the numerical primes still to be drawn.

## Tried on

- Yang–Mills (2026-12-22) · ARGUED, no use seen. Neither random moduli nor integer-valued independent controls are present in the Wilson measure.
- ARGUED (2026-12-22) · Untested. For higher Chowla correlations, look for a large minor after freezing other columns. Reuse of the same random prime as a coefficient would invalidate this application.
