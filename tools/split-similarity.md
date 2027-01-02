---
name: Separate similarity parameters for proposal and projection
does: Use one transformed state to discover configurations and a differently transformed operator to solve on them.
use_when: Direct sampling repeats a few configurations while the projected eigensolver needs a compact target.
kind: other
field: Computational many-body physics
status: tested-only
checked: Codex checked exact similarity and constructed a two-dimensional failure of the variational bound. No benchmark replayed.
source: https://arxiv.org/pdf/2612.37285 §II D–E, (10)–(14), pp. 4–6 and Supplement S7–S9, pp. 21–23
found: 2026-12-29
---

## Statement

CITED · Tested procedure. In a finite Hubbard sector use $A=\sum_i n_{i\uparrow}n_{i\downarrow}$, $H_J=e^{-JA}He^{JA}$, and a momentum determinant basis. Use a positive $J_s$ to generate a broad proposal, ideally squared amplitudes of the normalized right ground vector of $H_{J_s}$, in practice a doubles-initialized unitary cluster circuit. Retain a sampled determinant subspace with orthogonal projection $P$. For reference determinant $\Phi$ choose a separate nonzero negative root $J_p$, if available, of
\[
 \langle\Phi|(A-\langle A\rangle_\Phi)H_{J_p}|\Phi\rangle=0.
\]
Diagonalize $PH_{J_p}P$ on its range and select by least real part. The test is whether independent choices reduce error for a fixed shot and subspace budget.

## Why it works

CHECKED. Full right eigenvectors transform by $e^{-JA}$, so the full spectrum stays fixed while determinant probabilities change. Maximizing the number of distinct proposals and maximizing concentration of the target on those proposals are different objectives. The paper scans the two choices independently and also compares approximate and ideal sampling.

## Limits

No certified upper bound. CHECKED example. Let $H=\operatorname{diag}(0,1)$ and $S=\begin{pmatrix}2&1\\1&2\end{pmatrix}>0$. The first diagonal entry of $S^{-1}HS$ is $-1/3$. Compression to the first coordinate undershoots the ground energy. Sampling gains in the paper depend on hardware noise and on convergence of the amplitude equations. I did not run them.

## Tried on

- Yang–Mills (2026-12-29) · ARGUED. Untested for selecting spin-network trial spaces. Immediately reject a gap certificate based solely on the projected non-Hermitian eigenvalue. Test a proposed space in the original positive inner product and account separately for every omitted state.
