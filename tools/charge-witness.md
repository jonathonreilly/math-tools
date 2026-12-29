---
name: A charge sum rule as a Fisher information witness
does: Turns a nonzero commutator and a lower spectral threshold into a lower bound on the variance of a Fourier probe.
use_when: A soft conserved mode has a quadratic oscillator-strength bound and a candidate conjugate order parameter.
kind: bound
field: Quantum spin systems
status: proved
checked: CHECKED by Codex via two pairs of vectors and a double commutator. No finite-size extrapolation or current model assumed.
source: https://arxiv.org/pdf/2612.41417 p. 2 (3), Supplement §§B–C, pp. 15–17 and 21, (S35)–(S41), (S68)–(S73)
found: 2026-12-26
---

## Statement

PROVED with a charge sum rule, in finite-volume form. On a finite periodic system of \(N\) cells take a normalized pure ground state \(\Omega\), shift \(H\) to ground energy zero, and let \(A=\rho_q,\ B=X_q\) be unnormalized Fourier sums of Hermitian cell observables at nonzero \(q\). Assume finite-dimensional spaces, \(B\) normal (commuting distinct cells suffice), and \(\langle B\rangle=0\). Suppose \(A\Omega,A^*\Omega\) lie in the spectral subspace \([\Delta,\infty)\), \(\Delta>0\), and
\[
 N^{-1}\langle [[A,H],A^*]\rangle\le C|q|^2,\quad C>0,\qquad
 \lambda=-iN^{-1}\langle[A,B^*]\rangle.
\]
For cell spectral range \(w>0\), the paper's Fourier variance convention gives
\[
 \frac{4\|B\Omega\|^2}{Nw^2}\ \ge\
 \frac{2\Delta|\lambda|^2}{Cw^2|q|^2}.
\]

## Why it works

CHECKED. The double commutator equals the sum of energies of \(A\Omega,A^*\Omega\), so the sum of squared norms is at most \(NC|q|^2/\Delta\). Cauchy–Schwarz on the two terms of the commutator bounds \(N^2|\lambda|^2\) by that sum times \(\|B\Omega\|^2+\|B^*\Omega\|^2=2\|B\Omega\|^2\).

CHECKED way to supply \(C\). For a translation eigenstate let \(d_z=\langle[[\rho_z,H],\rho_0]\rangle\). Conservation gives zero sum, and the ground-state identity and translation invariance give \(d_z=d_{-z}\). Replace phases by \(\cos(q\cdot z)-1\), using reciprocal lattice momenta and shortest periodic representatives. One may take any positive upper bound on \(\frac12\sum_z |z|^2 |d_z|\). Locality and uniform operator norms can make this size-independent.

## Limits

An upper bound on the excitation energy has the wrong direction. Extra ground states in the two charge channels may invalidate the spectral hypothesis. A system-size inference needs simultaneous control of \(\Delta,C,w,\lambda\). The \(q=0\) extrapolation is ARGUED in the paper. The Fourier convention for a non-Hermitian probe needs the stated normality to use one variance.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED failed for the local gauge generator. It annihilates physical states, hence the commutator expectation vanishes. A broken global symmetry would instead probe an obstruction to a gap. The inequality does not provide the needed lower spectral threshold.
