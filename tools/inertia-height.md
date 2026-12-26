---
name: Fresh inertia generators force a height jump
does: Certify effective finiteness at bounded height in an infinite multiquadratic tower by a binary rank test.
use_when: Each layer introduces several square roots with overlapping prime support.
kind: bound
field: Arithmetic heights
status: proved
checked: Codex by hand, the reciprocal case and product-formula exponent
source: https://hexagonmath.org/2612.08156v1 §2 first tower criterion and the marked conic construction
found: 2026-12-26
---

## Statement

PROVED. Starting at $\mathbb Q$, adjoin at stage $n$ square roots of a computable finite list of positive integers $d_{n,j}$. At each nonempty stage assume there are odd primes $p>2^n$ unramified in the previous field such that the rows $(v_p(d_{n,j})\bmod2)_j$ span the full binary space. For each element $\alpha$ appearing first at stage $n$, some such $p$ satisfies
$$
 p\le4\exp(4h(\alpha))
$$
with absolute logarithmic height $h$. Thus bounded-height elements are effectively confined to a finite layer, giving effective Northcott finiteness and decidable membership of algebraic numbers in the union.

## Why it works

CHECKED. At an odd prime, square roots of units need at most an unramified quadratic extension. The ramified involution flips precisely the roots with odd valuation. Some row must move $\alpha$, and abelianity gives the same inertia involution $\sigma$ at every place above that prime. Reduction modulo the maximal ideal, applied to the reciprocal for nonintegral elements, gives
$$
 |\alpha-\sigma\alpha|_v\le p^{-1/2}\max(1,|\alpha|_v)\max(1,|\sigma\alpha|_v)
$$
there, with $|p|_v=p^{-1}$. Elsewhere replace the first factor by 1 at finite places and 2 at infinity. Multiply with normalized local weights to get $1\le2p^{-1/2}e^{2h(\alpha)}$.

## Limits

No uniform degree bound is used. Nonabelian inertia might move different elements at different places. The paper arranges triangular rows by prescribing one fresh prime to order one per radicand. I did not verify every congruence of the simultaneous construction.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED. No use seen. Having global inertia at all conjugate places is the essential input.
- Hilbert’s tenth problem over infinite algebraic fields (2026-12-26) · PROVED application in §2. A label prime stays split for a negative instance. For an accepted instance adjoining a root of $5+\ell h^2$ produces an integral conic point while the new large ramified prime keeps the height bound.
