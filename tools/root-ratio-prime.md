---
name: Regular finite overring from a root ratio
does: Construct height-two primes with arbitrarily many minimal generators even in mixed characteristic.
use_when: A determinantal quotient has a regular parameter and acquires a quadratic recurrence when it is inverted.
kind: algebraic
field: Commutative algebra
status: proved
checked: CHECKED by Codex from the recurrence to the unique maximal ideal and parameter count.
source: https://arxiv.org/pdf/2612.40917v1 Theorem 1.1, §2 Steps 1–5, pp. 2–4
found: 2026-12-26
---

## Statement

PROVED. Let $(R,\mathfrak m,k)$ be regular local of dimension $d\ge3$, with residue characteristic $p>0$. Choose regular parameters $x,y,z,t_1,\ldots,t_{d-3}$. For $q=p^s\ge3$, $n=q-1$, take the $q\times n$ matrix in the basis $e_0,\ldots,e_n$ with columns
\[
 z e_{j-1}-y e_j+x e_{j+1}\ (1\le j<n),\qquad z e_{n-1}-y e_n+x^2(e_0+e_1).
\]
Its maximal minors minimally generate a height-two prime $P$, so $\mu(P)=q$.

## Why it works

PROVED. Modulo $x,t_1,\ldots,t_{d-3}$ the minors give all degree-$n$ monomials in $y,z$ up to signs. This proves minimality and $\dim A\le d-2$ for $A=R/P$. CITED Hilbert–Burch and the depth lemma give equality and Cohen–Macaulayness. Thus $x$ is regular as part of the displayed system of parameters.

CHECKED. In $D=A[1/x]$ adjoin $a$ by $g(T)=T^2-(y/x)T+z/x$, a free quadratic algebra. Rows $2,\ldots,n$ of the first $n-1$ columns have determinant $x^{n-1}$. Eliminate the last column there. Vanishing maximal minors kill both remaining entries. Sending $e_i$ to $a^i$ now gives $a^q=x(1+a)$, so $g$ divides $T^q-x(1+T)$. Put $b=y/x-a$. Cancel the monic factor $T-a$ before substituting $b$, obtaining $\sum_{i=0}^{q-1}b^ia^{q-1-i}=x$ even if $a-b$ is a zero divisor.

Since $a(a^{q-1}-x)=x$, put $h=b/a-1$, $c=\sum_{i=0}^{q-1}(1+h)^i$, $u=1-c$. Then $a^{q-1}c=x$, $au=c$, and
\[
 c^q=xu^{q-1},\quad yu=x(2+h)c,\quad zu^2=x(1+h)c^2.
\]
The first equation is monic in $h$. In every residue field of the finite extension $W=A[h]$, $c=0$ and $h^q=(1+h)^q-1=hc=0$. Hence $W$ is local with maximal ideal $\mathfrak n=(\mathfrak m,h)$. Now $u$ is a unit, $x\in\mathfrak n^q$, $y,z\in xW$, so Nakayama reduces the generators to $h,t_1,\ldots,t_{d-3}$. Their count equals $\dim W=d-2$. Thus $W$ is regular local and a domain containing $A$.

## Limits

Frobenius is used in residue fields only. Applying it in the ambient mixed-characteristic ring would invalidate the argument. I did not reprove the cited commutative algebra or check the separate characteristic-zero descent.

## Tried on

- Yang–Mills (2026-12-26). ARGUED, no use seen. The Wilson action supplies neither this determinantal recurrence nor a residue-characteristic parameter.
