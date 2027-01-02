---
name: Cancelling cross-time information by local Kraus rotations
does: Bound the full data Fisher matrix of an adaptive quantum experiment by a block diagonal matrix.
use_when: An unknown trajectory drives separate noisy channels and feedback entangles successive probes.
kind: bound
field: Quantum metrology
status: proved
checked: Codex checked the Hermitian span condition and the later-insertion cancellation.
source: https://arxiv.org/pdf/2612.37266 Supplementary Notes 1–2, Lemmas S2–S3 and Proposition S4, pp. 22–24
found: 2026-12-29
---

## Statement

PROVED in the finite-dimensional setting. Conditional on a parameter vector $(\theta_k)$, use independent trace-preserving channels with differentiable Kraus families $K_\mu^{(k)}(\theta_k)$, fixed initial state and arbitrary parameter-independent interleaved controls, ancillas, recorded feedback and final measurement. At each step suppress $k$ and for every real coordinate $a$ require
\[
 G_a=i\sum_\mu(\partial_a K_\mu)^\dagger K_\mu
 \in\operatorname{span}_{\mathbb C}\{K_\nu^\dagger K_\mu\}.
\]
Choose Hermitian $h_a$ realizing $G_a=\sum_{\nu\mu}(h_a)_{\nu\mu}K_\nu^\dagger K_\mu$. Write $D_aK_\mu=\partial_aK_\mu-i\sum_\nu(h_a)_{\mu\nu}K_\nu$. With $\rho_k$ the unconditional probe input at that trajectory, every regular classical data Fisher matrix satisfies
\[
 I_{\rm data}\preceq\bigoplus_k M_k,\qquad
 (M_k)_{ab}=4\operatorname{Re}\operatorname{Tr}
 \rho_k\sum_\mu(D_aK_\mu)^\dagger D_bK_\mu .
\]

## Why it works

CHECKED. Differentiating trace preservation shows $G_a$ is Hermitian, so symmetrize its coefficient matrix. Purify by recording every Kraus label coherently. An infinitesimal unitary on each label realizes the derivatives $D_a$ for all directions with the same linear choice. In the derivative Gram matrix sum out the controls after the later insertion. At that insertion $\sum K_\mu^\dagger D_bK_\mu=0$, killing the entire off-diagonal block. Equal times give the stated expression. CITED · Measurement Fisher information is bounded by four times the purification derivative Gram form. A regular prior adds its own information before inversion.

## Limits

The measured information itself can have off-diagonal entries. Arbitrary direction-by-direction optimal gauges need not give one matrix bound. Correlated channels require conditioning or an augmented state. I did not check the continuous-time or unbounded-generator extensions.

## Tried on

- Yang–Mills (2026-12-29) · ARGUED. Open for a finite representation truncation of a normalized slab map. First verify trace preservation and solve the span equation on two successive irreducible sectors. A nonzero component of the insertion orthogonal to all Kraus products kills the cancellation. Also track the norm cost and the removed partition normalization. No such channel construction has been proved for Wilson transfer.
