---
name: Positive sensitivity of matched singular expansions
does: Factor one coefficient update and one exponent substitution into a scalar residual and a positive convolution.
use_when: Endpoint powers and a Taylor jet are matched together and prediction quality may misstate derivative sensitivity.
kind: comparison
field: Lattice statistical mechanics
status: proved
checked: CHECKED by hand via interpolation of falling factorials and subtraction of the two transforms.
source: https://arxiv.org/pdf/2612.37139v1 §§II–III, pp. 2–3, Eqs. (4)–(15)
found: 2026-12-28
---

## Statement

PROVED. Set $t=1-w$, fix an integer $r\ge0$, a polynomial $R(t)$ of degree $<r$ (zero if $r=0$), and $p$ distinct positive noninteger powers $\Lambda$. For $n>p$, $b=n-p+r$, take $A=\Lambda\cup\{r,\ldots,b\}$. Let $P_{n,p}$ equal $R$ plus a combination of $t^a$ for $a\in A$, matching $q_0,\ldots,q_n$ at $w=0$. Keep the regular data and powers fixed at order $n-1$. Put $\epsilon=q_n-[w^n]P_{n-1,p}$ and
$$K(A)=n!\sum_{a\in A}\frac{t^a}{\prod_{c\in A\setminus\{a\}}(c-a)}.$$
Then $P_{n,p}-P_{n-1,p}=\epsilon K(A)$ and $K(A)>0$ on $0<w<1$. Appending a fresh positive noninteger $\lambda$ to the powers at fixed order gives
$$P_{n,p+1}-P_{n,p}=\epsilon\,\frac{b-\lambda}{n+1}\,K(A\cup\{\lambda\}),$$
using $(|A| - 1)!$ for the prefactor on any set $A$.

## Why it works

CHECKED. The coefficient $(-1)^k\binom ak$ has degree $k$ in $a$. Lagrange interpolation of its leading term gives moments $0$ for $k<n$ and $1$ for $k=n$ with the displayed weights, and proves uniqueness. In $\tau=-\log t$ the kernel has Laplace transform $n!/\prod_{a\in A}(s+a)$, hence is a convolution of positive exponentials times $n!$. Replacing $b$ by $\lambda$ and subtracting gives the second formula.

## Limits

With $r>0$ the positive kernel returns to zero at the other endpoint, so its derivative changes sign. These identities do not bound the unknown tail. I did not check the Ising amplitude bounds or simulations.

## Tried on

- Yang–Mills mass gap (2026-12-28) — ARGUED. Apply to the already subtracted box difference only with a justified common singular basis. A free term beginning at order $n+1$ and vanishing to order $r$ at the other end can change the interior value arbitrarily. Failed as a standalone upper bound.
