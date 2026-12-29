---
name: Monotone divisor weights for ambiguous multiples
does: Lower-bounds the number of distinct labels when each source can use any allowed multiple.
use_when: A map is known to exist but many inputs can collide and only reduced residue statistics are available.
kind: counting
field: Additive number theory
status: proved
checked: Codex checked the divisor and floor directions, CRT comparison and a two-multiplier instance, without the paper's weight table.
source: https://github.com/yeohj0710/ai-found-math/blob/ccbc448282fb1845c0f7450de68fdf2ad5c1d6b1/studies/lonely-runner-height/paper/Lonely-Runner-Height-EN-HJ-Yeo.pdf §9, p. 14, application §§10–14
found: 2026-12-28
---

## Statement

**PROVED** in the following form by the argument on p. 14. Let $Q$ be a positive integer, $J\ne\varnothing$ a set of divisors of $Q$, $X>0$, $S$ distinct integers in $[X/8,X)$. Each $x\in S$ has at least one label $jx\in W$, $j\in J$. Take nonnegative weights $a(g,r)$ for $g\mid Q$, integer $r$, zero outside $1\le r\le7$, decreasing weakly when $g$ is replaced by a multiple. Require for all $D\mid Q,\ 0\le s<8\max J$ integral
$$
\sum_{j\in J,\ j\mid D} a(D/j,\lfloor s/j\rfloor)\le1 .
$$
Then $\displaystyle |W|\ge\sum_{x\in S}a(\gcd(x,Q),\lfloor8x/X\rfloor)$.

For a fixed odd $v$, draw $p$ uniformly from one representative of each reduced class modulo $8Q$, conditioned on $p\equiv v\bmod 8$. For **fixed** $r$, the mean weight at $g=\gcd((p-v)/8,Q)$ is at least the corresponding mean for $v=1$.

## Why it works

**CHECKED.** Assign any one label per source. At a common label $y$, set $D=\gcd(y,Q)$, $s=\lfloor8y/X\rfloor$. Its sources use distinct $j\mid D$, and $D/j\mid\gcd(y/j,Q)$. Nested floors give exactly their bins. The displayed constraint thus pays the whole fibre. For $J=\{1,2\}, Q=2$, weight one on odd inputs and zero on even ones satisfies every constraint. Two odd inputs cannot collide.

For the mean, $x=(p-v)/8$ is uniform modulo $Q$ subject to coprimality of $v+8x$ with $Q$. Powers of two are unrestricted. At an odd prime dividing $Q$, one residue is excluded modulo the prime. Excluding a nonzero residue leaves the same valuation law as for $v=1$. Excluding zero forces valuation zero. Combine independent prime powers by the Chinese remainder theorem, then apply monotonicity.

## Limits

The actual bin may move with the representative. A separate boundary error or fixed interior bin is essential. The finite constraints only certify proposed weights. I did not reproduce the search or its claimed 2,211,840 tests.

## Tried on

- Lonely runner conjecture (2026-12-28) · **PROVED** used after forcing repeated classes. **ARGUED** optimize another multiplier set by a linear program, then check the rational inequalities. Kill if the required mean exceeds even the relaxed optimum.
- Yang–Mills (2026-12-28) · **ARGUED** no assignment of positive transfer contributions to distinct multiples is apparent.
