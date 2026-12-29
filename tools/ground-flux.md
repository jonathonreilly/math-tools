---
name: Ground population test for locally supported noise
does: Exclude arbitrary stationary jumps by comparing a Boltzmann factor with the condition number of a patch reduction.
use_when: Every patch sees a faithful marginal of a pure ground state.
kind: rigidity
field: Quantum statistical mechanics
status: proved
checked: CHECKED by Codex by summing the two transition directions separately. No estimates for a specific reduced spectrum checked.
source: https://hexagonmath.org/2612.07505v1 — Low-temperature obstruction section, ground-population proposition · [TeX 11](../work/11.txt) line 261
found: 2026-12-27
---

## Statement

PROVED. Let a finite Hamiltonian have simple ground vector \(\Omega\) and gap \(\Delta>0\). For a permitted full matrix patch \(S\) let the normalized ground reduction have eigenvalues in \([m_S,M_S]\) with \(m_S>0\). At inverse temperature \(\beta>0\) let \(p_0\) be ground probability. For each patch jump \(L\), set \(B=L-\langle\Omega,L\Omega\rangle I\). Its Lindblad contribution to the ground population derivative at the Gibbs state is at most
\[
-p_0(m_S-e^{-\beta\Delta}M_S)\operatorname{Tr}_S(B^*B).
\]
If every permitted patch satisfies the strict positive bracket, stationarity forces all jumps scalar even with arbitrary coherent control.

## Why it works

CHECKED. Subtraction leaves off-diagonal matrix elements unchanged. Inflow sums excited probabilities times \(|B_{0n}|^2\), bounded by \(p_0e^{-\beta\Delta}\langle BB^*\rangle_\Omega\). Outflow equals \(p_0\langle B^*B\rangle_\Omega\). The local traces agree and the diagonal of the coherent commutator vanishes. No dimension factor from counting excited states is needed.

## Limits

Keep the ordinary patch trace. A product ground state typically makes the test vacuous. The sufficient temperature can depend badly on size.

## Tried on

- Yang–Mills (2026-12-27) · ARGUED, failed as a gap proof. This direction assumes a gap. A proposed uniform local version also needs a lower eigenvalue floor, impossible for normalized marginals on spaces of unbounded dimension.
