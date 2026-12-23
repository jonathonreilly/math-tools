---
name: Saturation of divided pairings by switches
does: Computes a cyclic denominator defect from pair valuations when one independent plane is missing.
use_when: Integral alternating tensors have repeated labels and factorial division is dangerous at small primes.
kind: algebraic
field: Integral Hodge theory
status: proved
checked: Codex checked the switch sign, repeated edges and the Pfaffian divisibility
source: https://hexagonmath.org/2612.05852v1 §4.2, Lemma 4.1 (9–10)
found: 2026-12-22
---

## Statement

PROVED · Here is the local lattice form. Over \(\mathbb Z_p\) take a free module split by labels \(s\), each with \(d-1\) coordinate planes \((e_{sa},f_{sa})\) and a free complement, \(d\ge1\). Bivectors \(\alpha_{st}\) for unordered pairs have multidegree \(s+t\) (one occurrence of each) and no mixed plane/complement terms. Assume
\[
 \sum_{s\le t} z_sz_t\alpha_{st}
 =\sum_{a<d,\ a\ge1}(\sum_s z_s e_{sa})\wedge(\sum_t z_t f_{ta})
 +\sum_{s\le t} z_sz_t C_{st},
\]
where \(C_{st}\) live entirely on the complements, with minimum coordinate valuation \(b_{st}<\infty\). For a multiset \(D\) of \(2d\) labels, let \(G\) range over unordered pairings as edge multisets, \(n_{st}\) their multiplicities, \(U_G=\prod\alpha_{st}^{[n_{st}]}\) using exterior divided powers \(x^{[n]}=x^n/n!\). Put \(b=\min b_{st}\) over pairs of distinct occurrences in \(D\). The \(U_G\) are independent over \(\mathbb Q_p\). A combination with coefficients \(x_G\) is integral iff all differences are integral and \(p^b x_G\) is integral for every \(G\).

## Why it works

CHECKED · Isolate all but one edge on separate planes and test the last on a minimal complement coordinate. This reads \(p^{b_{st}}x_G\) up to a unit. Putting two edges on one plane reads \(x_{ij,kl}-x_{il,kj}\) up to common sign from exchanging the two \(f\)'s, with other edges fixed. Divided powers cancel repeated-edge multiplicities. Switches connect all pairings, so one minimizing edge suffices.

Conversely the common fractional part multiplies \(\sum U_G\), the \(z^D\) coefficient of the displayed bivector's \(d\)-th divided power. The \(d-1\) decomposables alone give zero. Each remaining Pfaffian term contains a complementary pair, hence pays \(p^b\), even for \(p=2\).

## Limits

This computes saturation in an ambient lattice. Showing which classes come from algebraic cycles needs the separate specialization and integral extraction of §5. I did not verify that geometric construction.

## Tried on

- Yang–Mills (2026-12-22) · ARGUED · No direct use seen. SU(2) invariant pairings also admit switches, but a congruence on coefficients gives no analytic bound on their total contribution.
- Integral Hodge problem for powers of abelian varieties · ARGUED · Test whether the polarization lattice splits into these planes before constructing new integral classes.
