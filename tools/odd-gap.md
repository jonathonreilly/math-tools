---
name: Prime gaps from a parity-split product cover
does: Translate prime-free intervals into finite sum-product inclusions and back, with a factor-two threshold for any fixed product length.
use_when: The set must contain all odd integers up to its maximum but can economize on even elements.
kind: construction
field: Additive and multiplicative number theory
status: proved
checked: Codex checked the extreme power of two and both cases of the converse
source: https://hexagonmath.org/2612.05895v1 §2, construction lemma, and appendix Keeping all the odd integers
found: 2026-12-22
---

## Statement

PROVED. Let $h\ge2$ be an integer, $A$ a finite positive integer set of odd maximum $M\ge3$ containing every odd number up to $M$, and $A^{(h)}$ the set of products of exactly $h$ members with repetition. If $A+A\subset A^{(h)}$ and $p_n\le M<p_{n+1}$, then its largest even member $E$ satisfies
\[
 M^{1/h}<E<p_{n+1}-p_n .
\]
Conversely for $M=p_n\ge3$ and gap $g=p_{n+1}-p_n\ge2M^{1/h}$, take all odds through $M$ and all evens through $E=g-2$. This gives the inclusion. Thus finiteness for each fixed $h$ in this class is equivalent to gaps $p_n^{o(1)}$.

## Why it works

CHECKED. $1+1$ forces $2\in A$. Every potential prime in $(M,M+E]$ would be a sum of $E$ and an allowed odd but cannot be an allowed product. The largest power of two at most $2M$ exceeds $M$, is the sum of two allowed odds and must be a product of factors each at most $E$.

Conversely $E<M$ by Bertrand (CITED). The largest power of two $P\le E$ satisfies $P\ge g/2$. Thus $(E+2)P^{h-1}>2M$, with equality excluded modulo four. Odd sums above $M$ are composite with both odd factors below $M$. Pad by ones. For an even sum $2^v u$ with $u$ odd, if $2^v\le P^{h-1}$ distribute the exponent over $h-1$ powers and use $u\le M$. Otherwise divide by $P^{h-1}$ to leave an even factor below $E+2$.

## Limits

The odd initial segment is essential to the necessity proof. Finiteness at $h=2$ for arbitrary sets is conjectural. I did not check the full arity classification.

## Tried on

- Yang–Mills (2026-12-22). ARGUED · No apparent use for Wilson pressure.
- Andrica’s and Legendre’s conjectures (2026-12-22). ARGUED · Open. For $h=2$ a violation of the first at a large prime supplies the gap and hence a set. Finiteness would yield eventual bounds only.
