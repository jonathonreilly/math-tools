---
name: Sudler reciprocity at Farey neighbours
does: Reduce a quotient of two finite sine products to one regular double-sine value.
use_when: The lengths and frequencies satisfy a unimodular relation and one period may be small.
kind: algebraic
field: Analytic number theory
status: proved
checked: Codex checked index reversal, the singular factor and the domain for either sign by hand.
source: https://hexagonmath.org/2612.06577v1 §2 Theorem A(i)
found: 2026-12-26
---

## Statement

PROVED with CITED Barnes identities. Take integers $a>2c\ge2,\ p>2b\ge2,\ pc-ab=\sigma=\pm1$. Put $D=p/a$, $\delta=\sigma/a$, $P_n(t)=\prod_{j=1}^n|2\sin\pi jt|$. Then
$$P_b(a/p)/P_c(p/a)=\sqrt D\, S(1-\delta\mid1,D).$$
Use the homogeneous Barnes double sine with pole at zero. For periods $a,p$, translation by $a$ multiplies by $2\sin(\pi x/p)$, and conversely with periods exchanged. Its residue is $\sqrt{ap}/(2\pi)$ and reflection about $(a+p)/2$ takes the reciprocal.

## Why it works

CHECKED. Reach $\epsilon+cp=\epsilon+\sigma+ba$ by both shifts. On the $a$-shift side the arguments reduce in reverse order to $-ja$ modulo $p$. On the $p$-shift side the zero-index factor cancels the pole and leaves $\sqrt D$. The missing last factor of $P_c$ is $|2\sin(\pi\delta)|$. Combine it with $S(\delta\mid1,D)$ by a $D$-shift and reflect.

## Limits

The paper's interval inclusion for arbitrary $D>0$ is too broad. Here $D=p/a>1/a$ gives $0<1-\delta<1+D$, so positivity removes the absolute value. Reversing the double-sine convention inverts the factor. No check of the asymptotic series or global tail constants.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED, no use seen. Dyadic enlargement gives no coprime shift identity for the Wilson spectrum.
