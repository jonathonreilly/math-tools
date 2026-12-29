---
name: Euler factors tested at allowed heights
does: Certify nonnegative integer coefficients of specified powers even when a wall series has fractional exponents.
use_when: A series acts only through powers from a sublattice and local changes add exponents of known sign.
kind: algebraic
field: Cluster scattering diagrams
status: proved
checked: CHECKED by Codex from the triangular recursion, including an obstruction in the SU(2) rotor series
source: https://github.com/formal-math-library/quantum-topology/blob/4934c65b02a1a91fbdcd7ddc4a69bfd1e335ccbf/wiki/papers/cluster-positivity-theta-bases.html §4, CU 1.21–27, and §7, CU 2.11
found: 2026-12-28
---

## Statement

PROVED last positivity step of CU 1.27, using CITED propagation across walls. For \(F\in1+X\mathbb Q[[X]]\) define
\[
 e_d=[X^d]\Big(F-\prod_{j<d}(1+X^j)^{e_j}\Big),\qquad d=1,2,\ldots
\]
by formal binomial expansion. Let \(h:L\to\mathbb Z\) be an additive height on a lattice, and \(D\) a positive integer. If for every \(d\le D\), \(e_d\ge0\) and \(e_d h(L)\subseteq\mathbb Z\), then for all \(m\in L\), \(F^{|h(m)|}\) has nonnegative integer coefficients through \(D\). For \(h(L)=g\mathbb Z,\ g>0\), it suffices to check \(g e_d\in\mathbb N\). Height one recovers the original series.

## Why it works

CHECKED. The new factor adds exactly \(e_d\) in degree \(d\), changing no lower term. Raise the resulting congruence modulo \(X^{D+1}\) to the prescribed power. Each exponent becomes a nonnegative integer. For example \(\sqrt{1+X}\) passes every even height.

For transfer between walls, at each degree start in a region with good exponents, then sum a finite sequence of increments satisfying the same sign and divisibility test. The source obtains these increments from consistency and lower-degree information by a pentagon sorting argument (CU 1.25–26, not reproduced or checked here). Its far-field test needs only a finite maximum of thresholds through the chosen degree, since the initial series there is \(1+X\) or 1 to that order.

## Limits

The test is sufficient. A positive series may fail already at its second occupied multiple. Specialization of the quantum parameter to 1 loses signs in the individual Laurent coefficients. Formal positivity gives no analytic convergence or volume bound.

## Tried on

- Yang–Mills (2026-12-28), CHECKED, failed for an independent-factor interpretation. For a model SU(2) heat rotor, use the series \(\sum_{j\ge0}(j+1)^2 X^{j(j+2)}\) with twice-spin label \(j\). Its first terms are \(1+4X^3+9X^8\). The required exponent \(e_6=0-\binom42=-6\). Even the class-function series with multiplicities one has \(e_{11}=-1\) from the product of degrees 3 and 8. The interacting trace would require its own check.
- Quantum cluster positivity (2026-12-28), ARGUED. For a coefficientwise version, test the first joint before setting the quantum parameter to one. Scalar nonnegativity alone cannot establish it.
