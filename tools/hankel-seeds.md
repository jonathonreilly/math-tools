---
name: Detecting recurrence by a bounded seed height
does: Turn nested membership tests for positive integers into a monotone score detecting a linearly recurrent subsequence.
use_when: Only prefixes of a parameter are known and the order and coefficients of a recurrence are unconstrained.
kind: logic
field: Diophantine approximation
status: proved
checked: CHECKED (Codex) by the minimal-tail argument and persistence of the same coefficient vector. The dimension and complexity claims were not audited.
source: https://github.com/ElBumdeminGo/math-bounty-notes/blob/bc3575799f5e2c7727b3f61f5de28c8b79820971/beatty.pdf pp. 1–3, §§1–4
found: 2026-12-28
---

## Statement

PROVED in the Beatty case. CHECKED the following abstraction. Let $A_k$ be decreasing sets of positive integers and $A=\bigcap_{k\ge1} A_k$. Put $h=\lfloor\log_2 k\rfloor$. Test every increasing $2d$-tuple from $[1,h]$ for $d\ge1$. Write $D_s(t)=\det(m_{t+i+j})_{0\le i,j<s}$ with positions starting at zero. Require $D_d(0)D_d(1)\ne0$. Extend up to $k$ terms, forcing $D_{d+1}(t)=0$ on each new window, always requiring every available $D_d\ne0$. Require the whole list to be strictly increasing in $A_k$. The minimum last **seed** value, default $h+1$, is nondecreasing and bounded iff $A$ contains an infinite strictly increasing sequence satisfying a constant-coefficient homogeneous linear recurrence of finite order.

PROVED application. For irrational $r>1$, $\alpha=1/r$, $q=2^k$, $p=\lfloor q\alpha\rfloor$, test whether $[mp/q,(m+1)(p+1)/q]$ contains a positive integer. The intersection gives exactly the range of $\lfloor nr\rfloor$, $n\ge1$.

## Why it works

CHECKED. On a tail of least possible recurrence order, a singular $D_d$ gives a nonzero shorter relation vanishing on $d$ consecutive shifts. It propagates by the recurrence, contradicting minimality. Conversely the determinant equation is linear in the new term with coefficient $D_d(t)$. Solve once on the seed. Subtract that fixed combination of the first $d$ columns from the last in each enlarged window. Its first $d$ entries vanish by induction and the cofactor forces the next one to vanish. A rejected seed stays rejected, and new heights start at the previous default or higher. Bounded scores force one of finitely many seeds to survive arbitrarily late, hence forever.

PROVED useful construction (§4). For algebraic irrational $\alpha$ take $M$ clearing integrality of $\theta=M\alpha$, $K=\mathbb Q(\theta)$, and a Pisot element $b\in\mathcal O_K$ above one with all other conjugates below one in modulus. Then $m_j=M\operatorname{Tr}(b^j)+\lfloor1/\alpha\rfloor$ works eventually. Subtract $\operatorname{Tr}(\theta b^j)$ from $\alpha m_j$. The shift puts the limit strictly inside $(1-\alpha,1)$ despite oscillating conjugates. Such $b$ comes from interpolating the indicator of the chosen embedding and approximating large integer multiples of its real coefficient vector modulo one.

## Limits

CHECKED. A plateau is inconclusive. Rational endpoints can give false memberships, e.g. $r=2,m=1$. Rational slopes already have arithmetic subsequences. At most $2^h\le k$ seeds are tested but high seeds appear very late.

## Tried on

- Yang–Mills (2026-12-28) — ARGUED no use without a fixed finite recurrence. Positivity of transfer moments allows infinitely many spectral values. Even an unbounded set of good cutoffs need not come with this certificate.
