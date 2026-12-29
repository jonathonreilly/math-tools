---
name: Solving a binary recurrence with a rotation loop
does: Eliminates same-length cyclic calls by counting inversions and isolating the only self-loop.
use_when: A terminal zero rotates to the front or changes to one while a terminal one deletes.
kind: counting
field: Triply graded link homology
status: proved
checked: Codex derived a terminating evaluation order and checked the first two lengths.
source: https://github.com/formal-math-library/quantum-topology/blob/4934c65b02a1a91fbdcd7ddc4a69bfd1e335ccbf/wiki/papers/elias-hogancamp-torus-links.html §4, EC 1.67–1.70 and §5, EC 2.42
found: 2026-12-28
---

## Statement

**PROVED** EC 1.70. Let $A$ be a commutative ring with unit, $x\in A$ with $1-x$ invertible and $c$ an arbitrary $A$-valued function of finite binary words. There is exactly one function $g$ with
$$g(\varnothing)=1,\quad g(v1)=c(v)g(v),\quad g(v0)=xg(0v)+g(1v).$$
The inverse is required only at words consisting entirely of zeros.

## Why it works

**CHECKED** order the dependencies lexicographically by length, number of zeros, then number of pairs in which a one precedes a zero. Deleting a final one shortens. Replacing a zero by a leading one reduces the zero count. Rotation of a terminal zero removes precisely as many inversions as there are ones in $v$. If none, solve
$$g(0^n)=(1-x)^{-1}g(10^{n-1})\quad(n\ge1).$$
This gives both existence by evaluation and uniqueness by induction. Cache each word once. With $a=c(\varnothing)$ and $y=(1-x)^{-1}$, $g(1)=a$, $g(0)=ya$, $g(01)=c(0)ya$, $g(11)=c(1)a$, $g(10)=xg(01)+g(11)$ and $g(00)=yg(10)$.

## Limits

At $x=1$ and $a\ne0$ the length-one zero equation is inconsistent. A near-singular inverse can amplify errors even when evaluation terminates. **CITED** the categorical recursions require separate cone, absorption and evenness arguments, which I did not check. The pair-of-words recursion is different.

## Tried on

- Yang–Mills (2026-12-28) — **ARGUED, no direct use.** If a winding expansion produces this recursion, test first whether its all-zero orbit has multiplier tending to one. Formal invertibility would then give no uniform control.
