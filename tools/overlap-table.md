---
name: Sparse charging of common quotient savings
does: Count a shared linear restriction once and recover the signed lag correction.
use_when: Several comparisons compete for the same condition at different thresholds.
kind: counting
field: Arithmetic geometry
status: proved
checked: 2510 reconstructs the coefficient, 2511 did not audit BSD
source: [M12:809–924](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/On-the-Birch-and-Swinnerton-Dyer-Conjecture-for-elliptic-curves-over-Q-December-19-2026/build/main.tex#L809-L924), [Methods L85–90](https://github.com/jonathonreilly/qubit-lattice-axiom-framework/blob/claude/ym4d-hard-route/.claude/science/physics-loops/ym4d-hard-route-20261030/library/prior/openai-dec-methods-astra63.md#L85-L90)
found: 2026-12-19
---

## Statement

For two lists of linear conditions of ranks $a,b$ over $\mathbb F_p$ whose row spaces intersect in dimension $d$, their joint log index is $(a+b-d)\log p$. For many lists, simultaneous discounts along a matching are valid. For centered scores $u,v$ on the common quotient the mean overlap factor $E[(1-u)(1-v)]$ is $1+Euv$. With lag correlation $p^{-j/2}A_j$, overlap size $p^{-j/2}\log p$ and integrated signed weight $-2(L-j\log p)_+/L^2$, the correction is $-2(L-j\log p)_+A_j\log p/(L^2p^j)$.

## Why it works

Expose a sparse subset and keep one partner per comparison. Compare the same table by rows and by columns. Modulo $p$, $u$ and $u+pv$ cost one condition together.

## Limits

Charging every pair can exceed the whole rank. The source needs a separate recurrence and averaging over both starting phases at trace zero.

## Tried on

- Yang–Mills mass gap (2026-12-19): Open. Keep true common restrictions before averaging masked returns. Factoring component marginals loses the overlap.
