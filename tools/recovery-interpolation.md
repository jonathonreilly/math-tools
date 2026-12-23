---
name: Interpolation between recoverability and conditional information
does: Compare optimal quantum recovery with entropy using one operator on canonical purifications.
use_when: Finite-dimensional terminal systems may be processed but the conditioning system is fixed.
kind: comparison
field: Quantum information
status: proved
checked: none
source: 2612.34883 [George, Berta and Tomamichel, Theorem 1.1](https://arxiv.org/pdf/2612.34883#page=6) §1.2.1 (7)–(21) [2026-12-22 L241–243](https://github.com/jonathonreilly/qubit-lattice-axiom-framework/blob/claude/ym4d-hard-route/.claude/science/physics-loops/ym4d-hard-route-20261030/library/prior/arxiv-scan-2026-12-22-astra63.md#L241-L243)
found: 2026-12-22
---

## Statement

For finite-dimensional state $\rho_{ABC}$ vectorize $\sqrt{\rho_{AB}},\sqrt{\rho_{ABC}}$ in product bases as $\lambda,\kappa$ using primed copies. Set $K=\operatorname{Tr}_{A'}|\kappa\rangle\langle\lambda|$. Define $N(Z)^2=\max_\Omega\sum_j|\operatorname{Tr}Z^\dagger K_j|^2$ over channels with Kraus matrices $K_j$ from $AB,B'$ to $ABC,B'C'$ whose second output depends only on $B'$. For $s=(1-\alpha)/\alpha$, $1/2\le\alpha<1$, put $I_\alpha=-2\log_2\|K\|_{[\|\cdot\|_1,N]_s}/s$ by complex interpolation. It is additive on products, nonincreasing under channels on $A,C$ and continuous nondecreasing in $\alpha$ from $-\log_2 F_{\rm rec}$ to $I(A:C|B)$. Here $F_{\rm rec}$ maximizes squared fidelity with $\rho_{ABC}$ after a channel $B\to BC$ on $\rho_{AB}$.

## Why it works

An isometric recovery can send its environment to the first output side to complete the purification. This identifies $N(K)$ with root fidelity. Removing the signaling restriction gives trace norm one. The derivative at zero of the negative log squared interpolated norm gives the entropy endpoint.

## Limits

Processing the middle system has no such guarantee. The finite-dimensional result uses bits and squared fidelity.

## Tried on

- Yang–Mills mass gap (2026-12-22): Open. The scan instead derives a [classical midpoint bound](label-recovery.md) in nats using one reference per label. That bound does not need a continuum interpolation theorem.
