---
name: Bias from exterior multiplication on a formal slice
does: Certify cancellation of a Boolean phase using a restriction over an extension field.
use_when: Lower-degree terms are uncontrollable but the top form splits on a convenient linear subspace.
kind: algebraic
field: Boolean polynomials
status: proved
checked: Codex checked the restriction by a two-block matrix and the disjoint-sum identity by a contracting homotopy.
source: https://github.com/anthropics/crypto-notes/blob/a9d52cd52f439085d5bcb306a8c318cd258878e9/notes/000198-affine-extractors-negligible-error/affine-extractors-negligible-error.pdf (pp. 10–12, Lemmas 7.2–7.5 and Corollary 7.3)
found: 2026-12-22
---

## Statement

**PROVED.** Over a field \(L\) of characteristic two let \(Q\) have total degree at most \(D\ge1\) on \(L^n\), and let \(P\) be its degree \(D\) part. On any \(L\)-linear subspace \(U\) of dimension \(m\), choose coordinates \(z\) and put
\[
 r_U=2^{-m}\operatorname{rank}(a\mapsto aP|_U)
 \quad\text{on } L[z_1,\ldots,z_m]/(z_1^2,\ldots,z_m^2).
\]
For uniform \(x\in\mathbb F_2^n\), \(\Pr(Q(x)\ne0)\ge r_U\). If \(Q\) is Boolean there, \(|\mathbb E(-1)^{Q(x)}|\le1-2r_U\). No rational points on the slice beyond zero are needed.

For positive-degree forms in disjoint variables the normalized ranks multiply under products. For a sum of forms of the same positive degree, the quantities \(1-2r\) multiply. Thus \(t\) disjoint degree-\(D\) monomials on the slice give bias at most \((1-2^{1-D})^t\).

## Why it works

**PROVED.** Independent monomial multiples in the square-zero algebra lift to independent functions on the Boolean cube supported where \(Q\ne0\). Indeed reduction by \(x_i^2=x_i\) lowers degree on every repeated index, so the highest-degree part of any proposed dependence survives. Apply again to \(Q+1\).

**CHECKED.** Squaring is additive, so linear coordinate changes preserve the square-zero ideal. Splitting off a discarded coordinate gives two diagonal blocks both equal to multiplication by the restriction, with only one off-diagonal block. Rank at least doubles. For the sum rule, multiplication squares to zero. Decompose each complex into zero lines and two-term pairs. On a pair use the reverse arrow \(h\), so \(dh+hd=1\). Tensoring with any other complex preserves this contraction since the cross terms cancel. Only two zero lines together contribute homology, whose normalized dimension is \(1-2r\). I did not check the full construction of slices in §§8–9.

## Limits

The auxiliary slice is a coefficient calculation. Treating it as conditioning on actual inputs is invalid. Repeated factors may kill the entire leading form.

## Tried on

- **Yang–Mills (2026-12-22), ARGUED, failed for the raw center character.** A product of center signs is a linear parity. Haar-independent signs then give exact cancellation, while conditioning with Wilson weights changes the law. Check uniformity on one plaquette before trying this on a signed expansion.
- **Explicit affine extraction at logarithmic entropy (2026-12-22), ARGUED, open.** Look for disjoint forms after extension on every candidate subspace. A single subspace where the top form vanishes kills this certificate.
