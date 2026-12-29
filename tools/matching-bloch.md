---
name: A basis-independent matching bound from the diagonal Bloch Gram matrix
does: Bound the two-cluster off-diagonal weight even after arbitrary entangling basis changes within each cluster.
use_when: Two spin clusters interact by a matching and either cluster may encode a large local basis.
kind: bound
field: Quantum many-body theory
status: proved
checked: Codex checked the orthogonal projection expansion and the shared-vertex failure.
source: https://hexagonmath.org/2612.06697v1 §4 cluster theorem parts i–iii
found: 2026-12-26
---

## Statement

PROVED. Take disjoint finite qubit clusters $A,B$, arbitrary orthonormal bases in each, dimensions $d_A,d_B$. Write $H=\sum J_{ab}\sum_{\mu=1}^3\sigma_a^\mu\otimes\sigma_b^\mu/4$ with real couplings. Let $H^{(2)}$ retain only entries changing both cluster labels. For a matching of nonzero bonds,
$$\|H^{(2)}\|_F^2/(d_A d_B)\ge\sum J_{ab}^2/16.$$

## Why it works

CHECKED. In normalized Hilbert–Schmidt norm, write $D_A,D_B$ for orthogonal projections to the respective diagonals. The squared residual is the full norm squared minus both one-sided projected norms squared plus the doubly projected norm squared. The full cost is $3\sum J^2/16$. Distinct opposite endpoints make cross terms zero in each subtraction. On one site $\sum_\mu\|D_A\sigma_a^\mu\|_2^2\le1$ because each basis vector has a reduced Bloch vector of length at most one. This pays at most $\sum J^2/16$ per side.

## Limits

Shared vertices matter. For $J(S_1+S_2)\cdot S_3$ with $S=\sigma/2$, use a singlet and the three Fourier combinations of the ordered spin-one triplet on the first dimer, computational basis on spin 3. The total Pauli vector has squared transverse expectation $32/9$ in each Fourier state and zero in the singlet. After the other cluster removes $z$, the residual is $(4-8/3)J^2/16=J^2/12$, below the matching prediction. No sign problem follows just from a nonzero norm.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED, untested as an obstruction to local basis simplifications. First inspect the Gram matrix for two plaquettes sharing a link. If cross terms survive, the matching bound cannot be summed over the whole slice. No upper bound on the gap defect follows.
