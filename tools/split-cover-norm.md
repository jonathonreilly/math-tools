---
name: Reciprocal norm from a doubled exact sequence
does: A symmetric splitting supplies the parity absent from duality alone and forces a Laurent norm.
use_when: A doubled space has interchangeable halves and dual homology in complementary dimensions.
kind: rigidity
field: Knot concordance
status: proved
checked: Codex checked the alternating determinant, valuation parity and integral normalization
source: https://github.com/formal-math-library/quantum-topology/blob/4934c65b02a1a91fbdcd7ddc4a69bfd1e335ccbf/wiki/papers/fox-milnor-slice.html §§4–8, EP 1.46, 2.14, 2.18 and 2.33–34
found: 2026-12-28
---

## Statement

CHECKED (algebraic extraction). Write $\bar p(t)=p(t^{-1})$ and $\doteq$ for equality up to a unit of $\mathbb Q[t^{\pm1}]$. Suppose an exact sequence of finite-dimensional rational vector spaces with compatible automorphisms has form
$$0\to B^{\oplus2}\to C'\to D\to A^{\oplus2}\to C\to0.$$
With lower-case letters denoting characteristic polynomials, suppose $c'\doteq\bar c$ and $d\doteq\bar d$. Then every $\Delta\in\mathbb Z[t^{\pm1}]$ with $\Delta\doteq d$ and $\Delta(1)=\pm1$ satisfies $\Delta=\pm t^j f\bar f$ for some integral Laurent polynomial $f$ with $f(1)=\pm1$. Hence $|\Delta(-1)|$ is an odd square.

PROVED. The article obtains this obstruction for locally flat knots bounding locally flat slice discs in integral homology four-balls, using the infinite cyclic cover of the complement of the double.

## Why it works

CHECKED. Split at successive images to get $b^2dc\doteq a^2\bar c$. Each self-reciprocal irreducible has the same valuation in $c,\bar c$, hence even valuation in $d$. The remaining factors come in pairs of equal valuations by symmetry of $d$. Take half of each fixed valuation and one entire side of each pair. Choose primitive integral representatives. Gauss's lemma and primitivity of $\Delta$ from its value at one leave only $\pm t^j$ as a factor. Evaluate at one and then at minus one.

## Limits

The reciprocal polynomial $t^2-t+1$ is irreducible and fails parity despite its value at one. The obstruction is one-way. I did not check the collar construction, deck-equivariant splitting or duality with nilpotence near the deleted set.

## Tried on

- Yang–Mills mass gap (2026-12-28) · ARGUED. No use seen. Doubling a partition integral does not give this exact sequence of finite-dimensional modules.
- Slice–ribbon conjecture (2026-12-28) · ARGUED. Useful only as a preliminary filter on candidates. Failure excludes sliceness itself, while success cannot separate slice from ribbon.
