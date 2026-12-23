---
name: Frequency transfer by popular differences
does: Transfer subexponential weighted inner-product bias between nonzero frequencies at fixed prime modulus.
use_when: One frequency has a tensor norm bound but a generating function detects an unspecified harmonic.
kind: comparison
field: Additive combinatorics
status: proved
checked: Codex checked difference multiplicities, the reverse induction and the exponent budget.
source: https://github.com/anthropics/crypto-notes/blob/a9d52cd52f439085d5bcb306a8c318cd258878e9/notes/000201-delsarte-lp-limit/delsarte-lp-limit.pdf (§12, pp. 28–29, Lemma 12.1)
found: 2026-12-22
---

## Statement

**PROVED.** For nonempty \(X,Y\subseteq\mathbb F_p^N\), \(p\) prime, write
\[
 b_m=\sup_{|f|,|g|\le1}\left|\mathbb E_{X\times Y}
 f(x)g(y)e^{2\pi i m x\cdot y/p}\right|
\]
with complex weights and uniform points. For every fixed \(p,\gamma>0\) (with \(p\) prime) there exists \(\zeta>0\) such that for all sufficiently large \(N\), \(b_a\ge e^{-\zeta N}\) at one nonzero frequency implies \(b_b\ge e^{-\gamma N}\) at any other. With \(\kappa\ge1\) a Balog–Szemerédi–Gowers exponent as below one may take \(\eta=\gamma/(2+3\kappa(p+1)),\ n=\lceil\ln(p)/\eta\rceil,\ \zeta=\eta/2^{n+2}\).

## Why it works

Scale \(Y\) to start at frequency 1 and target \(1\le m<p\). Put \(\epsilon_0=e^{-\zeta N},\epsilon_{j+1}=\epsilon_j^2/2\), and \(\phi(v)=|\mathbb E_Y e^{2\pi i v\cdot y/p}|\). Starting with \(T_0=X\), Cauchy–Schwarz in \(y\) gives mean \(\phi(x-x')\ge\epsilon_j^2\) on \(T_j^2\). Keep differences above \(\epsilon_{j+1}\) in the most populated dyadic multiplicity class by pair mass. Call it \(T_{j+1}\). It retains pair fraction at least \(\epsilon_{j+1}/L,\ L=1+N\log_2p\), and phase alignment gives the next bias.

Some \(1\le l\le n\) has \(|T_{l+1}|\le e^{\eta N}|T_l|\), so the difference energy is at least \(|T_l|^3e^{-3\eta N}\). **CITED.** Balog–Szemerédi–Gowers and Plünnecke–Ruzsa yield \(T\subseteq T_l\) with \(|T|\ge|T_l|/\Lambda,\ |mT-T|\le\Lambda^p|T|\), \(\Lambda=e^{3\kappa\eta N}\), even allowing a full sumset.

**CHECKED.** Pigeonhole \(mx-x'\) on \(T^2\). One translate of the level set \(\phi\ge\epsilon_l\) captures \(mx\) for fraction \(\Lambda^{-p-1}\) or more of \(T_l\). Pull this back one step by the dyadic bucket and fix the best subtrahend. The cost per step is at most a factor \(2L/\epsilon_j\) from level \(j\) to \(j-1\). Their inverse product through \(n+1\) is at least \(e^{-\eta N}\) for large \(N\) since \(\sum_{j=1}^{n+1}2^j<2^{n+2}\). Absorb the final translate in \(g\) and align \(f\). This gives \(e^{-2\eta N}\Lambda^{-p-1}\). I did not audit the analytic extremal curve in §§7–11.

## Limits

The constants deteriorate rapidly with the prime. This is a statement about weighted rectangles. Plain unweighted bias does not follow.

## Tried on

- **Yang–Mills (2026-12-22), ARGUED.** No direct use. The SU(2) center has only one nontrivial frequency and general holonomy characters do not admit the required scalar dilation.
- **Binary code rate versus distance (2026-12-22), PROVED in the source, worked in the source.** §13 propagates suppression at the fundamental frequency to the harmonics forced by extremality. For a new modulus check its units first.
