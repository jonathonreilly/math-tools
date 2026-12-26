---
name: Removing one spectral cutoff by a double commutator
does: A bounded two-sided compression and a small energy commutator give a one-sided norm bound and a recursion for all vacuum moments.
use_when: A low-energy matrix estimate is available but intermediate states in powers of the observable are unrestricted.
kind: bound
field: Quantum lattice systems
status: proved
checked: Codex, derived the absorption constant and checked the vacuum power recursion
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/The-Gaussian-free-field-limit-of-the-balanced-six-vertex-model-with-variance-multiplier-1-over-arcsin-c-over-2-September-23-2026/The-Gaussian-free-field-limit-of-the-balanced-six-vertex-model-with-variance-multiplier-1-over-arcsin-c-over-2-September-23-2026.pdf §7 · https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/The-Gaussian-free-field-limit-of-the-balanced-six-vertex-model-with-variance-multiplier-1-over-arcsin-c-over-2-September-23-2026/build/sections/07-probabilistic-endgame.tex#L30
found: 2026-12-22
---

## Statement

**PROVED.** Let \(E\ge0\) be self-adjoint with unit vacuum \(E\Omega=0\), \(D\) bounded self-adjoint preserving its domain, \(B_j=1_{[0,j/R]}(E)\), \(R\ge1\). Suppose
\(\|B_2 D B_2\|\le A,\ \|[D,[E,D]]\|\le C/R\)
as bounded forms. Then
\[
 \|DB_1\|^2=\|B_1D\|^2\le2A^2+C/2.
\]
If also \(\langle D^k\Omega,ED^k\Omega\rangle\le C_k(1+\|D^{k-1}\Omega\|^2)/R\) for every \(k\ge1\), all fixed vacuum moments are bounded independently of \(R\) when \(A,C,C_k\) are.

## Why it works

**CHECKED.** For \(m=\|DB_1\|\) and a unit vector \(u\) in the first band, expand
\[
 \langle Du,EDu\rangle=\tfrac12\langle u,[D,[E,D]]u\rangle+\Re\langle Du,DEu\rangle
 \le(C/2+m^2)/R .
\]
Above \(2/R\) the squared norm costs at most \(C/4+m^2/2\), below it at most \(A^2\). Absorb the half. For \(D^k\Omega\), the low part has norm at most \(m\|D^{k-1}\Omega\|\), and the squared high part is bounded by \(R\) times its energy.

**PROVED** for a diagonal spin sum \(D=\sum g_l Z_l\) with finite support, \(\sum|g_l|\le AR,\ \sum|\Delta g_l|\le A,\ \sum|\Delta g_l|^2\le A/R\). Pair neighbors for the compressed bound. A local exchange changes \(D\) by at most \(2|\Delta g_l|\). The double commutator of powers contains the squared difference of the two powers. This multiplier commutes with the swap, so its absolute expectation costs the expectation of that nonnegative multiplier. Summing gives the additional moment hypothesis.

## Limits

The first commutator bound for \(D\) alone does not supply the power-energy inequalities. The paper checks domains on its spin subspace. I did not rederive the low-band estimate or the passage to the endpoint Hamiltonian.

## Tried on

- **ARGUED · Yang–Mills (2026-12-22), open.** Test a spatially averaged gauge-invariant operator with \(E=-\log(T/\lambda_0)\). Check whether a local commutator survives the logarithm and gains the required inverse physical scale. Control on a scalar cyclic subspace would still leave the full trace open.
- **ARGUED · Critical quantum spin chains (2026-12-22), untested.** Seek uniform moments for smoothed conserved densities. Check first that the local exchange part involves differences of neighboring coefficients.
