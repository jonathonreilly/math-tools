---
name: A singular log-distance budget from cross-sum uniqueness
does: For two additive complements, bound the limiting mass of close log pairs using the multiplicity of their differences.
use_when: Uniqueness is given for large sums while a scale argument needs a singular difference kernel.
kind: bound
field: Additive number theory
status: proved
checked: CHECKED the swapped sums, both harmonic budgets and tightness by hand. No interval thresholds checked.
source: https://github.com/pxawtyy/math/blob/8cfa7f518609080d224b51427bc765d32bd3c69a/Erdos28/papers/paper11/paper11.pdf Theorem 1.1(1), pp. 2, 3–4
found: 2026-12-28
---

## Statement

PROVED. Suppose $A,B\subseteq\mathbb N$ give exactly one ordered cross representation $a+b=m$ for every $m\ge m_0$. On $a,b>0$ with both logarithms in $[X,Y]$, take the measure putting mass $(ab)^{-1/2}/(Y-X)$ at $\log(a/b)$ per pair. For $X\to\infty,\ X=o(Y)$, any vague limit $\rho$ satisfies
\[
\int\frac{d\rho(t)}{2\cosh(t/2)}\le1,\qquad
\int\frac{d\rho(t)}{2\sinh(|t|/2)}\le2 .
\]
The first is equality if each counting function is $O(\sqrt x)$. In particular $\rho([-h,h])\le4\sinh(h/2)$ and $\rho(\{0\})=0$.

## Why it works

CHECKED. Two different pairs of the same signed difference and with both sums large give two representations of the average sum by swapping partners. Even the zero difference is eventually absent, since two large common elements would violate uniqueness. The kernels cancel the weights to $1/(a+b)$ and $1/|a-b|$. Sum the former to $2e^Y$ once and the latter from 1 to $e^Y$ twice. Truncate the singularity before passing to the limit. With square-root growth, in each dyadic shell of the larger element, log separation $>R$ costs $O(e^{-R/2})$ by counting the smaller element. On the remainder only border strips of width $O(R+1)$ can lose harmonic mass, negligible for fixed $R$.

## Limits

CHECKED. Without sparsity, A the even nonnegative integers and B = {0,1} have zero window mass. This is separate from the later spectral certificate.

## Tried on

- Yang–Mills (2026-12-28). ARGUED · No direct use. Highly degenerate energy differences defeat the harmonic count.
- Erdős–Turán on additive bases (2026-12-28) · PROVED for this constraint in the eventual unique cross-sum subcase. The difference argument fails with two cross representations.
