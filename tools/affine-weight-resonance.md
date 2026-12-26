---
name: Excluding nonlinear coordinate terms by two spectral weights
does: Reduce a local holomorphic change of coordinates intertwining two graded dilations to a quadratic shear.
use_when: One translation family and an Euler field both push forward to affine vector fields, possibly with an unknown linear part.
kind: rigidity
field: Complex geometry
status: proved
checked: Codex checked polynomial continuation, the commutator spectrum and resonance signs
source: https://arxiv.org/pdf/2612.40292v1 §4 equations (4.6)–(4.16) and Lemma 4.3 pp. 16–18
found: 2026-12-26
---

## Statement

PROVED · Local algebra extracted from the Siegel-domain proof. Let \(V=V_2\oplus V_1\) be finite-dimensional complex, \(D=D_2\oplus D_1\) diagonalizable with spectral real parts \(1,1/2\) on the respective summands. On a connected open set containing \((z_0,0)\), let \(P\) be holomorphic with invertible derivative. Suppose \(dP_z(Dz)=AP(z)+b\) and, for every \(a\in V_2\), \(dP_z(a)=M_aP(z)+b_a\) with constant coefficients complex-linear in \(a\). Then \(M_a=0\) for all \(a\). Normalize by postcomposition so \(dP_{(z_0,0)}=I\) and \(P(z_0,0)=(z_0,0)\). Then
\[
 P(z_2,z_1)=(z_2+\Theta(z_1,z_1),z_1)
\]
for a symmetric complex bilinear map into \(V_2\).

## Why it works

Differentiate both identities at \((z_2,0)\). Then \(A-M_{D_2z_2}\) is conjugate to \(D\). CHECKED · Both the characteristic polynomial identity and the square-free minimal polynomial annihilation extend polynomially to \(z_2=0\), even if that point is outside the domain. Thus \(A\) is diagonalizable with the same spectrum. Brackets give \([A,M_a]=M_{D_2a}\). The real parts of spectral differences of \(A\) lie in \(\{0,\pm1/2\}\), excluding the weight one of \(D_2\).

After normalization \(A=D\) and the derivative depends locally only on \(z_1\). On a degree \(k\) monomial times matrix unit \(e_{ij}\), the derivative equation has multiplier \(\alpha\cdot\mu+\lambda_j-\lambda_i\), where \(\mu\) are the slow eigenvalues and \(\lambda\) all eigenvalues. Only degree one from slow to fast can survive beyond the constant term. Integrate and use holomorphic continuation.

## Limits

The abstract form assumes the affine pushforward identities. Resonance allows a shear, without forcing one. I did not check all the additional frame arguments that kill it in irreducible higher rank.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED · Untested for a blocking map. First derive an exact intertwining field and translation family. A marginal mode of weight zero permits resonances at every degree, so this two-weight exclusion cannot justify truncating a marginal coupling expansion.
