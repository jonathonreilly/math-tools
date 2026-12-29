---
name: Signed nonlinear comparison with a common growth rate
does: Recovers a linear response when the individual nonlinear errors can exceed the injected signal.
use_when: Two opposite inputs share the same quadratic forcing and the energy hierarchy is triangular on every subinterval.
kind: comparison
field: Nonlinear wave equations
status: proved
checked: CHECKED by Codex for the finite time-ordered series, exponent thresholds and strict gains. The gravitational energy inequalities and gauges were not verified.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Generic-C1-Future-Inextendibility-Near-Rotating-Subextremal-Kerr-Spacetimes-September-23-2026/paper.pdf §§5–6, finite Volterra propagator and odd forcing, §8 signed signal | https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Quantitative-Near-Kerr-Evolution-and-Generic-C2-Future-Inextendibility-September-23-2026/paper.pdf Appendix C
found: 2026-12-28
---

## Statement

PROVED for the following comparison step. On \([0,L]\), \(L=O(T)\), take nonnegative absolutely continuous energies \(E_0,\ldots,E_k\), with \(k\) fixed. Assume componentwise
\[
 E'\le rE+BE+S,\qquad R(t)=\int_0^t r,
\]
where \(r,B,S\) are nonnegative integrable, \(B\) strictly lower triangular, \(b=\int_0^L\|B\|_1\le e^{o(T)}\) in induced column norm. Then for \(0\le s\le t\le L\),
\[
 \|E(t)\|_1\le\left(\sum_{j=0}^k b^j/j!\right)
 \left[e^{R(t)-R(s)}\|E(s)\|_1+
 \int_s^t e^{R(t)-R(u)}\|S(u)\|_1du\right].
\]
In particular let \(A=e^{-\alpha T},\ R(L)\le\kappa T+o(T)\). If the odd error energies start at most \(e^{o(T)}A^3\) and the source sum is at most \(e^{o(T)}(A^3e^{R(u)}+A^4e^{2R(u)})\) uniformly, the terminal sum is at most \(e^{o(T)}(A^3e^{\kappa T}+A^4 e^{2\kappa T})\). It is \(o(A)\) for \(\alpha>2\kappa/3,\ \kappa>0\). Fixed positive losses must fit inside both strict margins.

## Why it works

Conjugate by \(e^{-R}\). Every ordered matrix product of length \(k+1\) vanishes by a strict descent in indices. Integrating the remaining terms over ordered simplices gives the polynomial prefactor, with no commutativity requirement. Keep the starting time in every exponential. CHECKED. The two integrals after pulling out powers of \(A\) cost at most \(te^{R(t)}\) and \(te^{2R(t)}\).

In the application write \(H^\pm=\pm q+F^\pm\). Each \(F^\pm\) can cost \(A^2e^{R}\) up to losses. Subtraction cancels the pure quadratic in \(q\). The packet times an error, two errors, and the pure cubic give exactly the source sizes above if higher terms are absorbed by smallness. This requires a separate bound on the linear residual, initial odd mismatch and derivatives of the individual errors. With \(\alpha=7\kappa/8\), a single \(A^2 e^{\kappa T}\) bound is larger than \(A\), while both odd errors are smaller. A smooth observable with controlled quadratic remainder then separates the signs.

## Limits

The source estimate is a hypothesis of the comparison, proved using extra derivative levels in the paper. Reusing a terminal rate at every source time loses the cancellation. A growing hierarchy can make the polynomial prefactor exponential.

## Tried on

- SU(2) Yang–Mills (2026-12-28) — ARGUED, open. Compare two opposite source perturbations through the same blocking steps and look for a nonzero odd response that controls a pressure derivative. First check symmetry. A source with \(Z(+s)=Z(-s)\) has identically zero signed log difference and cannot by itself measure the even pressure defect. The remaining coefficients need a common bound over all cutoff levels.
