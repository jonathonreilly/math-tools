---
name: One real period determinant for a family of heights
does: Clear denominators of archimedean heights of disjoint null-homologous cycles uniformly in both cycles.
use_when: The middle degree is odd and a residue lift can be corrected by absolute classes.
kind: algebraic
field: Arithmetic geometry
status: proved
checked: Codex checked the real-part isomorphism, determinant scaling and kernel-period argument.
source: https://arxiv.org/pdf/2612.41199v1, §§4.1 and 5, pp. 28–29, 32–36, Proposition 5.2
found: 2026-12-26
---

## Statement

PROVED. Let \(X/\overline{\mathbb Q}\) be smooth projective of dimension \(2r-1,\ r\ge1\), with a complex embedding fixed. Let \(Z,Y\) be disjoint homologically trivial codimension-\(r\) algebraic cycles over \(\overline{\mathbb Q}\) with algebraic coefficients. Use the sesquilinear archimedean height \(h_X=\frac12\int_X g_Z\wedge\delta_{\bar Y}\) with coefficient conjugation on the second cycle and \(dd^c g_Z=-\delta_Z,\ dd^c=(i/2\pi)\partial\bar\partial\), with \(g_Z\) smooth off \(Z\). Choose an algebraic basis \(\omega_i\) of \(F^rH^{2r-1}_{dR}(X)\) and rational Betti homology basis \(\gamma_j\) in degree \(2r-1\). For \(P_{ji}=\int_{\gamma_j}\omega_i\), let \(\Delta_X=\det(\Re P\,|\,-\Im P)\), using one for the empty determinant. Then \(\Delta_X\ne0\) and
\[
(2\pi)^{r-1}\Delta_X h_X(Z,Y)
\]
is a Kontsevich–Zagier period.

## Why it works

Reduce to rational coefficients by taking the rational kernel of the cycle class map on the finite list of components. Lift \(-2\pi i[Z]\) on the complement \(U\) to \(a\in F^r\) with \((2\pi)^{r-1}a\) algebraic in de Rham coordinates, by strict localization. CHECKED periods on the homology kernel of \(U\to X\) are already purely imaginary by the boundary-residue pairing. For the remaining lifts solve \(\Re(P(x+iy))=\Re\int_{\tilde\gamma}a\). Complementarity of \(F^r\) and its conjugate in odd weight makes this a square real isomorphism. Subtract the absolute correction. Cramer's rule scales only one replaced column by \((2\pi)^{r-1}\). Relative lifting to \((U,|Y|)\) is unique in \(F^r\) by dimension. The CITED biextension comparison identifies the height with the real part of the integral over a rational bounding chain for \(Y\) in \(U\).

## Limits

The period ring need not admit division by arbitrary nonzero periods. The conclusion retains the determinant. I did not rederive Hain's comparison, the Tate-twist normalization or the automorphic application.

## Tried on

- Yang–Mills (2026-12-26) ARGUED, no use seen for a Wilson gap. The determinant depends on the entire ambient variety.
- Beilinson conjectures on special values (2026-12-26) — ARGUED, open beyond the stated setting. Test whether a regulator or height expression has this same odd-weight correction space.
