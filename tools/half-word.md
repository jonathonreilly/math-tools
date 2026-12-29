---
name: Half-word rigidity for ternary continuant products
does: Recognize high-order matrix returns through a single polynomial identity on half the word.
use_when: A product of two-by-two transfer matrices is trivial modulo a power close to half its length.
kind: algebraic
field: Extremal graph theory
status: proved
checked: CHECKED by Codex on the degree argument, Cayley–Hamilton converse and odd rotation obstruction
source: https://hexagonmath.org/2612.07454v1 §§2–4, pure half-word criterion, two specializations and boundary theorem
found: 2026-12-28
---

## Statement

PROVED. Work over $\mathbb F_3[X]$. Write $H(a)=\left(\begin{smallmatrix}aX&1\\1&0\end{smallmatrix}\right)$ for $a=\pm1$ and multiply in word order. For $r\ge2$, a word of length $2r$ with product $I\bmod X^r$ exists iff some length-$r$ word $u$, product matrix $A$ and sign product $p=\prod u_j$, obeys
\[
 A_{11}+\delta A_{22}=pX^r,\qquad\delta=\pm1.
\]
Use $u$ followed by $\delta u$ for the converse. For even $r$ one must take $\delta=-1$. Necessarily $r\equiv2\bmod4$ or $r$ is an odd multiple of three.

## Why it works

For halves $A,B$, degree forces $B-A^{-1}=X^r\operatorname{diag}(s,t)$ with $t=-(-1)^r p$ and $s$ the second sign product. Expanding the determinant gives the identity with $\delta=t/s$. For the minus sign apply Cayley–Hamilton to $A\operatorname{diag}(1,-1)$ and use $H(-a)=-D H(a)D$ with $D=\operatorname{diag}(1,-1)$.

For odd length multiply even-position signs by $\delta$ and replace the upper-right entry by $-1$. Cyclic matching expansion makes the trace a monomial. Its linear coefficient forces the new signs to sum to zero. At $X=1$ the upper unipotents normalize a quaternion subgroup, so the product lies in it and nonzero trace forces a scalar. Differentiating determinant one forces $3\mid r$. For even length specialize at $g^2+g=1$ in $\mathbb F_9$. The projective image lies in a quotient of the $(2,3,5)$ rotation group. For $4\mid r$ the forced trace after multiplying by $g^2D$ would give projective order four.

## Limits

CHECKED also the odd one-power loss. At precision $r-1$ the scaled difference has rows $(sX,b),(c,tX)$. Rotation swaps $b,c$. If $c\ne0$ it sends $(s,t)$ to $(-t,-s)$. An odd half-turn forces $b=-c$, and if nonzero gives the wrong diagonal signs. I did not replay the paper's Lean project or exact girth tables.

## Tried on

- Yang–Mills (2026-12-28) — ARGUED, no direct use. The vanishing high coefficients and finite-group specialization rely on the ternary alphabet. General Wilson link products carry neither restriction.
- Erdős girth problem (2026-12-28) — ARGUED, test for short cycles in algebraic graph families admitting a comparable transfer encoding. Excluding selected lengths alone would not settle the edge exponent.
