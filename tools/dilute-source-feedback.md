---
name: Dilute source feedback for an energy-density minimizer
does: Convert sign-uniform ground-energy domination into a local response inequality that tests zero-energy vectors.
use_when: The infinite-volume state minimizes energy density but may be mixed and a commutator estimate misses zero modes.
kind: bound
field: Quantum statistical mechanics
status: proved
checked: CHECKED by Codex by expanding the averaged two-outcome perturbation and taking the limits in order
source: https://mathpreprints.org/MVDFT.VZSZH/ v2 §8.2 Proposition 8.1 pp. 31–32
found: 2026-12-26
---

## Statement

**PROVED** in the effective spin model. **CHECKED** abstract version. Let \(H_L\) be periodic restrictions of a fixed bounded finite-range translation-invariant quantum spin interaction on \(\mathbb Z^d\). Let \(\omega\) be translation invariant with \(\omega(H_L)-\inf\mathrm{spec}(H_L)=O(L^{d-1})\) on cubes. Fix local Hermitian \(S\). For spacing \(\ell\) large, tile with \(n=(L/\ell)^d\) cells on admissible multiples \(L\), placing one translated copy \(S_c\) per cell far from the edges. Suppose for all sign choices and small real \(\lambda\)
\[
 \inf\mathrm{spec}(H_L-\lambda\sum_c\zeta_c S_c)
 \ge\inf\mathrm{spec}(H_L)-n\lambda^2(Q+o_\ell(1))
\]
with \(Q\ge0\), error uniform in signs and \(L\). Then for any local \(B\), possibly non-Hermitian,
\[
 t(B)=\omega(B^*HB-\tfrac12\{B^*B,H\})\ge0,\qquad
 |\omega(SB)|^2\le Q\,t(B).
\]
The formal sum \(H\) here only uses terms meeting the support of \(B\), since all others cancel.

## Why it works

**CHECKED.** Apply at each cell the operators \(M_\pm=(D\pm\eta B)/\sqrt2,\ D=(1-\eta^2 B^*B)^{1/2}\). They satisfy \(\sum M_\pm^* M_\pm=1\). Choose the sign of each source from its own outcome. In the sum over outcomes each interaction meets at most one instrument, so no independence assumption enters. Per copy the energy change is \(\eta^2t(B)+O(\eta^4)\), while the signed source reading is \(2\eta\operatorname{Re}\omega(SB)+O(\eta^3)\). Divide by \(n\), send \(L\) to infinity first to remove the surface cost, then send \(\ell\) to infinity. Scale both small parameters down together. The resulting quadratic form is nonnegative. Rotate \(B\) by a scalar phase and use its discriminant.

The paper achieves the sign-uniform hypothesis by repeating a zero-sum spatial source. Its Fourier energy multiplier is bounded and continuous off zero. Parseval on the sign lattice and uniformly shifted Riemann sums control every sign pattern.

## Limits

A bound only for a constant sign does not suffice. The conclusion forces \(\omega(SB)=0\) when \(t(B)=0\), including the symmetric part missed by unitary rotations. It does not give a uniform lower bound on \(t\). I did not audit the derivation of the effective spin model or all source inequalities.

## Tried on

- Yang–Mills (2026-12-26) — **ARGUED, untested.** Try dilute signed gauge-invariant probes on the transfer Hamiltonian. Kill if its logarithm is too nonlocal for additive measurement costs or the source bound diverges at long wavelength. Abelian models can also obey response bounds for a restricted source.
- Magnetic order in interacting lattice fermions (2026-12-26) — **ARGUED, open outside the source model.** Test whether the diamagnetic estimate allows independent signs on well-separated cells.
