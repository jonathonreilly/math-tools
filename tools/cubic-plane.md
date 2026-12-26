---
name: Rejecting new directions by a missing cubic coefficient
does: Bound exceptional prime additions by replacing divisibility with a polynomial test on a balanced generator.
use_when: A primitive binary cubic norm can use only the degree-one place of a new prime.
kind: counting
field: Diophantine counting
status: proved
checked: Codex by hand, the two grid tests and the exceptional identity
source: https://hexagonmath.org/2612.08147v1 §4 plane lemma, https://hexagonmath.org/2612.08148v1 §5 extension of the plane lemma
found: 2026-12-26
---

## Statement

PROVED. Fix a finite set $T$ of primes $47\bmod60$, $F(a,b)=a^3+2b^3$. Call a primitive integer pair new at $p\notin T$, $p\equiv47\bmod60$, if $p\mid F$ and every prime divisor of $F$ lies in $T\cup\{p\}$. Among such candidate primes in $[Z,2Z]$ at most $Z^{2/3+o(1)}$ admit a new pair. Separately, among positive $a,b\le CZ$ with $p=F(a,b)$ prime outside $T$, $p\equiv47\bmod60$, with no dyadic restriction on $p$, at most $Z^{1+o(1)}$ pairs admit a new projective direction different from $[a:b]$, for fixed $C$ as $Z\to\infty$.

## Why it works

PROVED. In $\mathbb Q(\theta)$, $\theta^3=2$, the prime has type $(1,2)$. A primitive pair cannot vanish at the degree-two prime. The degree-one prime is principal by the small Minkowski bound. A new element is $\epsilon\pi^j$, $j\ge1$, with $\epsilon$ supported on the old primes. The paper’s bounded-support height lemma and the fixed unit lattice leave $Z^{o(1)}$ choices with $j\le Z^{o(1)}$.

CHECKED. Impose $[\theta^2]\epsilon\pi^j=0$. On the full integral basis its derivative at 1 is nonzero since multiplication by $j\epsilon$ is invertible. A balanced generator has three coordinates $O(Z^{1/3})$, so at most $O(jZ^{2/3})$ choices. For a given prime representation use $\pi=a+b\theta$. An identity in $a,b$ forces $\epsilon,\epsilon\theta\in\langle1,\theta\rangle$, so $\epsilon$ is rational. The quadratic term then forces $j=1$, the original direction. Otherwise at most $O_C(jZ)$ pairs survive.

## Limits

The second box has primes up to $O_C(Z^3)$. One cannot use the smaller prime range there. I did not verify the subpower height proof or prime supply. Splitting into several usable places requires more equations.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED. No use seen. A missing coefficient gives exact algebraic sparsity, without an estimate for an oscillatory integral.
