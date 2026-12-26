---
name: Local positivity test for factorwise bracket signs
does: Determine which reversals of simple Lie factors are compatible with the same directional statistics.
use_when: A reconstructed compact adjoint action needs bracket orientations in fixed coordinates.
kind: rigidity
field: Quantum tomography
status: proved
checked: Codex checked the period argument and local matrix-span test, including the finite witness size.
source: https://arxiv.org/abs/2612.40167 Supplement §§III–V pp. 9–12, Propositions S6 and S8 and Theorem 2
found: 2026-12-26
---

## Statement

PROVED. Let linearly independent Hermitian matrices $X_i$ on $\mathbb C^d$ span a compact semisimple Lie algebra under $-i[X,Y]$, acting irreducibly. Let $X(\xi)=\sum_i\xi_iX_i$ and $\phi(\xi)=\operatorname{Tr}\rho e^{iX(\xi)}$ near zero for a density matrix $\rho$. In fixed measurement coordinates any other such realization with identical data has the same simple summands and the bracket differs only by independently reversing some summands.

Given a proposed reversal set $S$, form a local product $\star_S$ using $\exp(-\xi)\exp(-\eta)=\exp(-(\xi\star\eta))$ on unreversed factors and exchanging the arguments on reversed ones. In a sufficiently small open neighborhood $D$ of zero with all needed products in the data domain, the reversal is admissible iff
\[
 [\phi((-\xi_j)\star_S\xi_k)]_{j,k=1}^m\succeq0
 \quad\text{for every finite list in }D .
\]
Equivalently, transpose $\rho$ on the tensor factors in $S$ in a product basis. The result must be positive.

## Why it works

PROVED. Recover the same infinitesimal spectral symmetries as in spectral-gradients.md. Write the second adjoint map as the first composed with $T$. Jacobi makes $T$ commute with the adjoint action. Perfectness prevents mixing isomorphic ideals, and self-adjointness for the negative Killing form makes $T$ scalar on each simple ideal. On a periodic direction the least return time is fixed by pairwise level differences, since a unitary fixing every generator is scalar. Thus the multiplier has magnitude one.

CHECKED. The local Gram form equals $\operatorname{Tr}(\rho^{\Gamma_S} B^*B)$ for linear combinations $B$ of the partially transposed rotations. Exponentials factor across simple summands. Analytic continuation followed by irreducible matrix coefficient orthogonality makes the span of even a local open family all of $M_d$. Thus at most $d^2$ suitably chosen rotations suffice for a negative witness, by taking a basis and testing a rank-one $B$.

## Limits

A small arbitrary list passing positivity need not span. Closure, finite dimension, irreducibility and exact statistics are essential to the reconstruction argument. I did not check the paper's extension with a Heisenberg factor.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED, no gap inference. A factor orientation can be identifiable while excitation energies approach zero. First check whether the available Wilson observables even span a closed Lie algebra.
