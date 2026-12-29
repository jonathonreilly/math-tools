---
name: Primitive fourth-power counts without local division
does: Extract primitive counts including target zero and exclude equal bases and proper vanishing subsums.
use_when: A uniform smooth Weyl-sum asymptotic exists, but some local densities vanish or all divisors divide the target.
kind: counting
field: Analytic number theory
status: proved
checked: CHECKED by Codex for the parity permutation, divisor-tail exponents and strictness savings.
source: https://doi.org/10.5281/zenodo.25652370 §§2–4, equations (3)–(6), pp. 2–5
found: 2026-12-26
---

## Statement

**PROVED** using **CITED** analytic inputs. Fix $a,b\ge1$, $s=a+b\ge12$, signs $+$ then $-$ and $F=\sum\epsilon_i x_i^4$. For a prime $p$, normalize the number of solutions mod $p^j$ by $p^{-j(s-1)}$ and denote its limit by $\sigma_p(c)$, or $\sigma_p^*(c)$ when at least one coordinate is a unit. Then
\[
\sigma_p^*(c)=\sigma_p(c)-1_{p^4\mid c}p^{4-s}\sigma_p(c/p^4),\quad
\sigma_2^*(c)=2^{4-s}\#\{\varnothing\ne I\subseteq[s]:\sum_{i\in I}\epsilon_i\equiv c\bmod16\}.
\]
Assume the unrestricted count for positive $P^{\eta+o(1)}$-smooth bases up to $P$ has main term $P^{s-4}A(c/P^4)\prod_p\sigma_p(c)$ with bounded $A$, uniform little-oh error at that scale and uniformly absolutely summable local deviations. Assume the smooth quartic sum $g=\sum_{1\le x\le X,\ x\ {\rm smooth}} e^{2\pi i\theta x^4}$ satisfies $\int_0^1|g|^t\ll X^{t-4}$ for $t=11.96$ and smoothness bound $Y\le X^{\eta_0}$, $0<2\eta<\eta_0$. Then for $Y=P^\eta$, requiring gcd one, distinct bases and no proper nonempty zero subsum gives the same formula with $\sigma_p^*$ throughout, uniformly including $c=0$.

## Why it works

**CHECKED.** All coordinates divisible by $p$ leave $p^{3s}$ free lifts after dropping four levels. At two each nonempty parity pattern has $8^s$ realizations mod 16. For $j\ge4$ translate the first odd entry by $2^{j-2}$. The binomial expansion flips the next bit, so half lift with $2^s$ choices.

Invert by squarefree common divisor $d$ with $d^4\mid c$. For $d\le\sqrt P$ use the moment and supremum bound, and beyond it fix $s-1$ bases. The normalized tail past $D$ is $O(D^{5-s}+P^{4-s/2})$. For fixed $d$ the scaled real argument stays unchanged. Expand the local differences directly since other prime factors are units. For $D(u)=u-4\min(u/t,1)$ a repeated pair costs exponent $1+D(s-2)$ and a split zero subsum costs $D(u)+D(s-u)$, both strictly below $s-4$.

## Limits

The unrestricted asymptotic in the paper uses Brüdern–Wooley and Drappeau–Shao estimates which I did not reprove. The method loses strictness when the moment exponent reaches the number of variables.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED. No direct use seen. Divisibility and homogeneity of the target drive both the primitive subtraction and the real scaling.
- Waring's problem (2026-12-26) · ARGUED, open for shorter signed splits. At eleven variables the cited moment gives no minor-arc saving by this argument.
