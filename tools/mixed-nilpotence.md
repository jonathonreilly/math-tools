---
name: A nilpotent pencil with a persistent mixed product
does: Build a singly generated commutative algebra with a uniform principal-power identity but no common triangular flag.
use_when: Every frozen operator has controlled spectrum while a product of different operators might return a vector unchanged.
kind: counterexample
field: Nonassociative algebra
status: proved
checked: CHECKED by the reader, the nilpotent restriction, mixed return and principal recurrence.
source: https://arxiv.org/pdf/2612.40145 §5.4, Theorem 5.4 and Remarks 5.5–6, pp. 17–18
found: 2026-12-26
---

## Statement

**PROVED** Over an infinite field of characteristic other than two take a commutative bilinear product with basis $e,n,p,q,r$ and only
\[
e^2=e+n,\quad en=\epsilon n+p,\quad ep=q,\quad eq=r,\quad nq=p,\quad nr=-q
\]
nonzero, for any scalar $\epsilon$. Write $\omega$ for the $e$ coordinate. Then $e$ generates the algebra. With $x^{j+1}=x x^j$, one has
$x^6=(1+\epsilon)\omega(x)x^5-\epsilon\omega(x)^2 x^4$.
The kernel of $\omega$ is nilpotent, yet the multiplication operators have no simultaneous triangularization, even after scalar extension.

## Why it works

**CHECKED** For $\alpha=\omega(x)$ and $n$ coefficient $\beta$, the restriction of $L_x$ to $(p,q,r)$ sends them respectively to $\alpha q,\beta p+\alpha r,-\beta q$. The middle image maps to zero, giving cube zero. On the next quotient $\ker\omega/\langle p,q,r\rangle$ the multiplier is $\alpha\epsilon$. Apply $L_x^3(L_x-\alpha\epsilon)$ to $x^2-\alpha x$. Products within the kernel land in $\langle p,q\rangle$, then $\langle p\rangle$, then zero, with the square of $\langle p,q\rangle$ zero. But $L_n L_e p=p$ while $L_n$ is nilpotent. In any common triangular basis that product would have zero diagonal. Generation follows by successively isolating $n,p,q,r$.

## Limits

The individual pencil is nilpotent on the three-dimensional invariant space. The full action has a weight eigenvalue. I did not verify the classification or minimality proofs.

## Tried on

- **ARGUED** Yang–Mills (2026-12-26) — **CHECKED** A bound on individual nonnormal blocking derivatives does not imply decay of products. On the displayed three-space every pencil member has spectral radius zero, while alternating two can preserve $p$. This falsifies that inference. Positive self-adjoint transfer operators in one fixed norm are outside this example.
- **ARGUED** Rank-five principal train question (§5, 2026-12-26) — try shortening the generating chain while retaining the mixed return. The displayed family has rank six in the paper.
