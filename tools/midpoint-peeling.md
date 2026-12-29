---
name: Midpoint peeling before projective elimination
does: Remove variables forced to vanish in sparse quadratic convolutions and isolate exceptional characteristics of the remaining system.
use_when: A coordinate square is the only surviving term of its doubled-index convolution.
kind: computation-to-proof
field: Algebraic geometry and additive combinatorics
status: proved
checked: CHECKED deletion induction and characteristic transfer by hand. No residual chart computations replayed.
source: https://github.com/pxawtyy/math/blob/8cfa7f518609080d224b51427bc765d32bd3c69a/Erdos28/papers/paper5/paper5.pdf Theorems 10.17–10.18 pp. 77–78
found: 2026-12-28
---

## Statement

PROVED for odd prime moduli at least seven in the paper, CHECKED directly for any finite abelian group of odd order. On a subset $Z$ take field-valued coordinates satisfying $\sum_{a,b\in Z,\ a+b=2z}c_ac_b=0$ for every $z\in Z$. Repeatedly delete any $z$ that is not the midpoint of two distinct remaining elements. Every solution is supported on the surviving core. An empty core excludes all projective solutions, in every characteristic.

## Why it works

CHECKED. Doubling is injective. Once earlier variables vanish the deleted equation becomes $c_z^2=0$. The nonzero support of any solution is itself closed against deletion. For a residual core with integer equations, cover projective space by setting the first nonzero variable to 1 and earlier ones to 0. If each chart has a rational polynomial combination of the equations equal to 1, clear denominators to get integers $D_i\ne0$. Only primes dividing $\prod D_i$ can support a solution. Test these separately over an algebraic closure, using the unit ideal criterion (CITED Nullstellensatz).

## Limits

ARGUED. A nonempty core does not guarantee a solution. In characteristic two the cross terms cancel. Over rings with nilpotents even the deletion can fail.

## Tried on

- Yang–Mills (2026-12-28). ARGUED · No direct use. The order-two center violates injectivity of doubling.
