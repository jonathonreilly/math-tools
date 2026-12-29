---
name: Polynomial repair of symmetry in partition rank
does: Replace an approximately invariant multilinear form by an invariant one and isolate the exceptional square obstruction.
use_when: The averaging denominator vanishes in the field.
kind: algebraic
field: Multilinear algebra
status: proved
checked: CHECKED by Codex on the star-transposition reduction, induction cost and polarization
source: https://hexagonmath.org/2612.09565v1 pp. 2–4 and §§9–17, Theorems 1.1, 1.3, 13.1 and 14.1
found: 2026-12-28
---

## Statement

**PROVED.** Partition rank is the least number of products of multilinear forms on complementary nonempty sets of slots summing to the given form. Fix \(d\ge2\), any vector space over any field and a set \(A\) of slots of a \(d\)-linear form \(T\). If each permutation of \(A\) fixing the other slots changes \(T\) by partition rank \(\le r\), then \(T\) is within \(C_d(1+r)^{C_d}\) of an \(A\)-symmetric form, except possibly for full symmetry in characteristic two at even \(d\ge4\). Testing transpositions through one fixed pivot suffices after changing the constant.

In that exception put \(d=2e\). After first repairing the first \(d-1\) slots, call the form \(F\), and let \(\tau\) swap the last two. Over a perfect field,
\[
 F+F\circ\tau=B+B\circ\tau+\sum_{|J|=e,\ d-1\in J,\ d\notin J} s(x_J)s(x_{J^c})
\]
with one-based slots, symmetric \(e\)-form \(s\), and \(B\) symmetric on the first \(d-1\) slots of polynomially bounded partition rank. For any such decomposition, distance of \(F\) to symmetry and partition rank of \(s\) each bound the other polynomially together with the rank of \(B\), for fixed \(d\). Over imperfect fields the existence assertion allows a polynomial length linear combination of the sums.

## Why it works

**PROVED.** Add slots one at a time. When the new size is invertible average over coset representatives. Otherwise reduce the swap difference by grouping products by partition shape, extracting highest-weight coefficients and integrating their cocycle on label orbits. An external slot distinguishes the two equal blocks. Without one their interchange can survive in characteristic two. Weight reduction leaves exactly the displayed terms.

**CHECKED.** Three pivot swaps implement any transposition, hence \(3dr\) suffices for arbitrary permutations. After a repair of rank \(R\) the next defect costs at most \(r+2R\), so finitely many polynomial steps suffice. Polarizing the displayed sum gives both cross terms, a swap difference of the sum of \(s(x_J)t(x_{J^c})\) over all \(J\) containing the last slot. Square roots then combine diagonal coefficients.

## Limits

I did not replay the long coefficient elimination or the converse rank estimate. No dimension dependence is needed, but the degree dependence is uncontrolled for growing order.

## Tried on

- **ARGUED** Yang–Mills (2026-12-28) — No direct use. At fixed order over the reals ordinary averaging already works. A binary center encoding would still need a link between partition rank and trace size.
