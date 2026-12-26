---
name: Detecting every corrected lift before reducing a Bockstein
does: Separate a whole coset of possible representatives by evaluating the inner cocycle first and retaining an integral outer target.
use_when: A candidate survives after an unknown correction and its detected coefficient vanishes on further reduction.
kind: algebraic
field: Group cohomology and stable homotopy
status: proved
checked: Codex checked the periodic resolution, divisibility and two-layer argument. The lift basis and framed evaluation are paper inputs.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/The-Kervaire-Invariant-Problem-at-the-Prime-Three-September-24-2026/paper.pdf §§2.2–2.4, comparison of filtrations, two-line basis and integral CM evaluation
found: 2026-12-22
---

## Statement

**PROVED** for \(p=3,\ r=2\), with the following portable calculation. Let \(J=C_{p^r}\) for a prime \(p\), \(r\ge2\), act trivially on a \(p\)-torsion-free commutative ring \(A\). The connecting map from the coefficient sequence for multiplication by \(p\) is
\[
 H^1(J;A/p)\ \simeq\ A/p
 \ \xrightarrow{\ \delta_p\ }\ H^2(J;A)\simeq A/p^r,\qquad
 \bar c\longmapsto p^{r-1}c\bmod p^r .
\]
It is injective, with zero composite to \(H^2(J;A/p)\). Suppose all admissible filtration-two symbols evaluate by a map of coefficient sequences to \(\delta_p(\bar c)\), with one required nonzero residue in a field quotient of \(A/p\) and all correction terms having zero residue. Every such symbol is nonzero before reduction.

For a finite group acting on a spectrum \(Z\) with zero odd homotopy, an actual lift in degree \(T-2\), \(T\) even, to filtration two of the group cochain tower of \(Z^{hJ}\) has nonzero underlying class in \(Z^{hJ}\) if its symbol is nonzero in \(H^2(J;\pi_T Z)\).

## Why it works

**CHECKED.** The cyclic cochains on \(A\) alternate zero and multiplication by \(p^r\), starting with zero. Lift \(c\), differentiate and divide by \(p\). Torsion-freeness proves independence of lifts and injectivity. Reducing one step too far erases the signal. For the second assertion a class mapping to zero comes from degree \(T-1\) in the first two layers. Its layer-zero contribution is zero by evenness, so the boundary from layer one would give a cochain coboundary at layer two. This contradicts the symbol test. Only the finite initial quotient of the tower is needed.

**PROVED** application. For \(T=4\cdot3^{j+1}, j\ge2\), evaluate at a framed height-one formal module for \(\mathbb Z_3[\zeta_9]\), whose underlying height is six. In \(A=W(k)[\zeta_9]\) the degree-\(T\) line has trivial character. Form the inner connecting cocycle for \(v_1^d\) in the original cobar complex **before** specializing, since the specialized divisor might be unusable. At the cyclic generator the residue of a basis term with \(d=3^n,\ L=(3^{j+1-n}+1)/4,\ 0\le n\le j,\ n\equiv j\bmod2\) is \(L v_2^{(L-1)d}t_1(g)^{3d}\). Here \(v_2\) has zero residue and \(t_1(g)\) has nonzero residue. The required \(L=1\) coefficient is nonzero by Thom reduction, whereas all corrections have \(L>1\). The natural outer Bockstein gives \(3c\bmod9\). The construction of the deformation uses **CITED** Lubin–Tate theory. I did not rederive the complete two-line calculation.

## Limits

This detects a lift if one already exists. A nonzero second-page candidate alone does not give a lift. A nontrivial action changes the norm map in the periodic resolution. A correction with the same residue may cancel the test. Vanishing after further localization can be incoming, as in [forced arrows](forced-arrows.md).

## Tried on

- **ARGUED — Yang–Mills (2026-12-22), no direct use.** A torsion detector may distinguish a sector but carries no quantitative estimate on its transfer energy. A family with fixed sector and arbitrarily small energy passes the same test.
- **PROVED — prime-three Kervaire problem (2026-12-22), worked in §2.** The known corrected class in stem 106 explains why killing a single preferred preimage does not decide the coset. The test covers every preimage before the separate differential analysis.
