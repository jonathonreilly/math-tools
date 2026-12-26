---
name: Row-by-row criterion for identifying regional purity
does: Decide exactly whether measured Pauli means determine a reduced purity for an unknown local channel.
use_when: The input correlations are known and different output observables see different spectators.
kind: rigidity
field: Quantum tomography
status: proved
checked: Codex checked the Choi perturbation and purity difference
source: https://arxiv.org/pdf/2612.40278v1 Theorem B p. 6 and Supplementary Note 8 pp. 31–32 (S12)
found: 2026-12-26
---

## Statement

PROVED · On a known finite-qubit input \(\rho_{BS}\), allow any completely positive trace-preserving channel on the two qubits \(B\) alone. Write \(P_q\) for unnormalized Hermitian Pauli strings on \(B\) including identity. For spectator Paulis \(Q\), let \(x_Q=(\mathrm{Tr}[(P_q\otimes Q)\rho])_q\). For each output row \(p\), form \(C_p\) from the columns \(x_Q\) whose output means of \(P_p\otimes Q\) are measured separately. For region \(A\), let \(X_A\) contain all \(x_Q\) supported on \(A\setminus B\).

The data determine \(\mathrm{Tr}(\rho_{\rm out,A}^2)\) for every such channel iff
\(\operatorname{col}X_A\subseteq\operatorname{col}C_p\)
for each nonidentity \(P_p\) supported in \(A\cap B\).

## Why it works

The output mean is \(t_p^Tx_Q\) for \(t_{pq}=\mathrm{Tr}(P_p\mathcal E(P_q))/4\). Thus a spanning set reconstructs all needed means. The identity row is fixed.

CHECKED · For a failed inclusion take a real unit vector \(v\perp\operatorname{col}C_p\) with \(X_A^Tv\ne0\). Put \(F=\sum v_qP_q\). Perturb the depolarizer by \(M\mapsto\epsilon\mathrm{Tr}(FM)P_p/4\). The change is trace-free. The Choi matrix \((I+\epsilon F^T\otimes P_p)/4\) stays positive for \(|\epsilon|\|F\|_{\rm op}<1\). Only row \(p\) moves, by \(\epsilon v\). Pauli orthogonality gives a purity increase \(2^{-|A|}\epsilon^2\|X_A^Tv\|^2\).

## Limits

Requires exact, row-resolved means. Small singular values matter for noisy inversion. The necessity argument uses all channels, hence may fail for a unitary-only family. I did not verify the finite-shot estimates.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED · Open as a test of proposed probe sets. On a convex finite-dimensional family of normalized transfer matrices, two data-identical distinct matrices and their midpoint cannot all have equal purity by strict convexity. First test for such a feasible difference, including the model constraints. Failure to find it proves no uniform stability. The Wilson family itself is not assumed convex.
