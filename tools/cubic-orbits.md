---
name: Character counts by a cubic Möbius symmetry
does: Derive two quadratic pullback counts from one cubic character sum and a single missing endpoint.
use_when: A cubic is irreducible over a finite field and two candidate argument sets are complementary square classes.
kind: counting
field: Finite-field algebraic geometry
status: proved
checked: CHECKED by Codex by substitution and a change of summation variable including zero. No implementation or full variation bound checked.
source: https://github.com/anthropics/crypto-notes/blob/a9d52cd52f439085d5bcb306a8c318cd258878e9/notes/000016-fast-hash-to-group-p384-p521/writeup/proofs.md#11-the-order-3-map §§1.1–1.2, with §1.4 for the exceptional fiber
found: 2026-12-22
---

## Statement

**PROVED.** Let \(p>3\) be prime, \(p\equiv3\bmod4\), \(g(X)=X^3+aX+b\) irreducible over \(\mathbb F_p\), \(ab\ne0\), and \(\chi\) the quadratic character extended by zero. Put \(\tau=-\sum_x\chi(g(x))\), \(\delta=-4a^3-27b^2\), and take the unique square \(\eta\) with \(\eta^2=\delta/(9a^2)\). Put \(x_0=-3b/(2a)-\eta/2,\ \lambda=-3x_0/\eta\). Then \(g(x_0+\eta W)=\eta^3 c(W)\) for
\[
 c(W)=W^3-\lambda W^2+(\lambda-3)W+1 .
\]
Exactly \((p-1)/2\) values of \(t\) make \(c(t^2)\) a square. Exactly \((p-1)/2+\tau\) values of \(s\) make \(c(-s^2)\) a nonsquare.

## Why it works

**CHECKED.** The Frobenius permutation is a three-cycle, hence fixes the Vandermonde square root of the nonzero discriminant. Negation interchanges square classes. Substitution uses \(x_0^2+x_0\eta+\eta^2=-a/3\). Expanding gives \(W^3 c(1-1/W)=-c(W)\). For \(W\ne0\) this relates signs on the two ends of an order-three orbit. The image omits 1, where \(c(1)=-1\). Thus
\[
 \sum_W\chi(Wc(W))=-\sum_{u\ne1}\chi(c(u))=\tau-1 .
\]
Weight by \(1\pm\chi(W)\), the number of square or negative-square lifts including zero. The resulting sums are \(-1\) and \(1-2\tau\). There are no zero outputs.

## Limits

The sign changes when \(-1\) is a square. Roots require separate zero counts. Treating the rational transformation as a bijection of the affine line loses the endpoint correction. The source uses overlapping branches and counts a special fiber separately.

## Tried on

- **Yang–Mills (2026-12-22) · ARGUED.** No direct use. The order-three action has no proposed counterpart that preserves the Wilson measure and interchanges its required sectors.
