---
name: A permanent minor bound on accepted isotropic outcomes
does: Bounds the total probability of exactly correctable Bell outcomes by a smallest eigenvalue depending only on the signal Gram matrix.
use_when: Many detector outcomes are summed but accepted ones have identical one-body density up to scale.
kind: bound
field: Quantum optics
status: proved
checked: Codex checked the sector contraction and direction of the Loewner inequalities by hand.
source: https://doi.org/10.5281/zenodo.25646943 §§2, 4.1, Lemmas 1 and 8, pp. 3, 8.
found: 2026-12-26
---

## Statement

PROVED. Inject four single photons in distinct inputs of a passive unitary on eight modes, all other inputs vacuum. Write the occupied columns as \((S;H)\) on four signal and four herald modes. Set \(T=H^*H,\ M=S^*S=I-T\). For \(1\le c,e\le4\) set
\[
 A_{ce}=[z]\operatorname{per}((T+zM)_{\widehat e,\widehat c})
\]
deleting row \(e\) and column \(c\). With ideal photon counting, accept only two-photon heralds whose nonzero remaining state can be converted to an exact dual-rail Bell state by an outcome-dependent passive signal unitary. Then
\(0\preceq A\preceq I,\quad P_{\rm acc}\le2\lambda_{\min}(M^{1/2}AM^{1/2})\le2\lambda_{\min}(M)\).

## Why it works

CHECKED. In the convention \(\tfrac12\sum\Psi_{ij}a_i^\dagger a_j^\dagger|0\rangle\), each conditional coefficient matrix is \(SG_h S^T\). For distinct indices \(i,j\), \(G_{h,ij}\) is the two-photon herald amplitude of the complementary input pair, with zero diagonal. Closing the herald basis pairs the two remaining herald factors in both orders. The remaining signal contraction supplies exactly one \(M\), giving \(\sum_h\Psi_h\Psi_h^*=SAS^*\). The two-signal sector cannot exceed the full one-particle density \(SS^*\). For invertible \(S\) cancel by congruence. Extend by continuity using \(T\mapsto(1-\epsilon)T\). Each accepted matrix contributes \(p_h I/2\), so the smallest eigenvalue bounds their sum by polar decomposition.

## Limits

The bound includes unsuccessful outcomes and can be loose. Singular \(S\) forbids success. The paper needs a separate bunched-pattern feasibility exclusion and a determinant estimate. I did not replay either computer cover.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED, no direct use seen. Gauge invariance gives blockwise scalarity only on irreducible factors, leaving arbitrary multiplicity matrices.
- Bell generation with extra vacuum inputs (2026-12-26) — ARGUED, untested. The same Gram contraction loses how individual herald rows split. Test two isometries with identical Gram matrices first.
