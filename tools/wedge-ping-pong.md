---
name: A trapping domain from a wedge and a comparison wall
does: Combine two different displacement tests into one domain proving a discrete free product.
use_when: Most elements translate a strip while a second class is controlled only by a wall inequality.
kind: construction
field: Complex hyperbolic geometry
status: proved
checked: CHECKED the trapping inclusions in Lean and the two fixed test points for discreteness by hand.
source: https://arxiv.org/pdf/2612.40358v1 Theorem 2.3 and Proposition 4.1, pp. 13 and 16–18
found: 2026-12-26
---

## Statement

**PROVED** in the triangle-group setting. **CHECKED** abstract form of the set argument. Let a topological group act continuously on $X$, let $s$ be an involution, and let a subgroup $H$ of size at least three have its nonidentity elements partitioned into classes $A,C$. Take open $W,O,K$ with $O$ nonempty, $O\cap W=\varnothing$, $sO\subset W$, $s(W^c)\subset K$. Let $B$ be open with $B\subset K$, $sB\cap B=\varnothing$. Require
\[
 aW\subset O\quad(a\in A),\qquad
 cK\subset K^c\cap sB\quad(c\in C).
\]
Then $U=(B\cap W)\cup sO$ satisfies $U\cap sU=\varnothing$ and $shU\subset U$ for every nonidentity $h\in H$. The generated subgroup is a discrete copy of $H*C_2$.

## Why it works

**CHECKED.** $U\subset W\cap K$. Its image is $s(B\cap W)\cup O$, disjoint by the two disjointness conditions and injectivity. Class $A$ returns via $sO$. For class $C$, points outside $K$ return to $W$, and $scK\subset B$. Put $V=sU$. A reduced word beginning and ending in $H$ sends $U$ into $V$, and one beginning and ending in $s$ sends $V$ into $U$. For a mixed word starting with $s$ and ending in $h$, use $h_0 U\subset V$ with $h_0\ne 1,h^{-1}$. It maps into $U$. Two fixed distinct choices of $h_0\ne1$ suffice. Apply this also to inverses. These finitely many open-set tests exclude an identity neighborhood for all nonempty reduced words.

**PROVED.** In the source, powers of a dilation move a wedge cut out by successive signs of a monotone Hermitian form. For the other elements take $B=\{F<F\circ s\}$ where $F+F\circ s\le0$ on null representatives, $\{F<0\}\subset K$, and $cK$ lies outside $K$ with positive $F$.

## Limits

Checking $sO\subset W$ and the wall estimates is geometric work. I did not verify the full parameter classification. If $|H|=2$ the extra test point argument fails.

## Tried on

- **ARGUED — Yang–Mills (2026-12-26).** No direct use. A compact gauge group cannot contain an infinite discrete subgroup in its own topology. A noncompact auxiliary action would need a separate link to the transfer spectrum.
