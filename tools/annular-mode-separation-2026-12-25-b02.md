---
name: Annular mode separation and one-way crossings
does: Order Hankel modulus ratios to invert paired Fourier modes and certify unique transverse crossings of radial eigenvalues.
use_when: Two radii vary together in a Helmholtz calculation or one wall moves through a spectral resonance.
kind: bound
field: Scattering theory and radial bifurcation
status: proved
checked: CHECKED here, real-order likelihood ratios, crossing sign and separated determinant limits.
source: https://arxiv.org/pdf/2612.39926 Theorem 2.2, §5 (5.1)–(5.5), pp. 18–20 and https://arxiv.org/pdf/2612.35174 §1.3 (5), pp. 6–7
found: 2026-12-26
---

## Statement

**PROVED.** For \(0<a<b\), set \(L=\log(b/a)\) and \(R_m=H_m^{(1)}(b)/H_m^{(1)}(a)\). Then \(0<|R_m|<1\) decreases strictly for **real** \(m\ge0\).

**PROVED, previous application (2612.35174).** For fixed real \(C\ne0\) the matrices with rows
\[
 (-Ce^{nL}R_{n+1},b),\quad(-Ce^{nL}\overline{R_{n-1}},b)
\]
and their inverses are uniformly bounded for integers \(n\ge1\).

**PROVED, new application (2612.39926).** Keep \(a\) fixed. Let \(\omega_{m,k}^2\) be the \(k\)th Dirichlet eigenvalue of \(-\partial_r^2-r^{-1}\partial_r+m^2/r^2\) on \((a,b)\) in \(L^2(r\,dr)\), \(k\ge1\), integral \(m\ge0\). For \(m_1>m_2\) any meeting is transverse and unique, with
\((\omega_{m_1,k_1}^2)'>(\omega_{m_2,k_2}^2)'\) there. If \(k_1<k_2\), a meeting occurs when \(j_{m_1,k_1}>j_{m_2,k_2}\), and none occurs for the reverse strict order, where \(j_{m,k}\) denotes the \(k\)th positive zero of \(J_m\).

## Why it works

**CITED** Nicholson's integral represents \(|R_m|^2\) as the mean of \(K_0(2b\sinh t)/K_0(2a\sinh t)\) with weight \(K_0(2a\sinh t)\cosh(2mt)\), \(t>0\). **CHECKED.** The observable decreases since \(q=xK_1(x)/K_0(x)>x\) and \(q'=(q^2-x^2)/x>0\). The likelihood ratio increases for every increase in \(m\) since \(m\tanh(2mt)\) increases. Pair two draws to get strict negative covariance. **CITED** fixed-argument asymptotics give \(e^{nL}R_{n\pm1}\to e^{\mp L}\). This separates the limiting first entries and strict monotonicity separates all finite pairs.

**CHECKED.** Put \(M_m=|H_m^{(1)}|\). Differentiate the phase difference \(k\pi\) between \(\omega a,\omega b\) using \(\theta'_m(x)=2/(\pi x M_m(x)^2)\). This yields
\[
 (\omega^2)'=-2\omega^2/[b(1-M_m(\omega b)^2/M_m(\omega a)^2)] .
\]
Larger order gives a less negative derivative at equality. Every zero of the difference is upward, precluding two. The thin-annulus limit \((b-a)\omega\to k\pi\) and disk limit \(b\omega\to j_{m,k}\) supply the endpoint signs (source Lemmas 5.1–5.2).

## Limits

**ARGUED.** No uniformity in degenerating radii is claimed. In the earlier scattering application \(a,b\) are the first two positive zeros of \(J_1\), \(C=aJ_1'(a)/J_1'(b)\). The real zero mode has coefficient \(b(1-R_1^2)>0\), and the residual imaginary first harmonic requires a separate flux argument. I did not recheck that argument, shape differentiability, the endpoint asymptotics or nonlinear bifurcation hypotheses.

## Tried on

- **Yang–Mills (2026-12-22 and 2026-12-26), ARGUED, no direct transfer.** Radial comparison does not order interacting transfer channels. A proposed analogue needs a common positive integral with ordered weights. Test first whether the observable stays monotone for the first two representation labels after conditioning on a neighboring plaquette.
