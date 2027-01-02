---
name: Relative factorization using one buffer state
does: Convert a product approximation in one reference expectation into relative mixing of the true marginals.
use_when: Changing the state on the separating region is costly but both boundary corrections can be averaged in the same state.
kind: comparison
field: Quantum statistical mechanics
status: proved
checked: Codex checked cancellation order and the two-term Lipschitz bound.
source: https://arxiv.org/pdf/2612.37553v1 Appendix A, Proposition A.3, pp. 13–15, (A8)–(A12) and proof following (A12)
found: 2026-12-31
---

## Statement

PROVED algebra in Proposition A.3. Let $\sigma_A,\sigma_C$ be faithful states on finite-dimensional matrix algebras, $E_A,E_C$ their partial expectations. Suppose a joint density is $\rho=(\sigma_A\otimes\sigma_C)S/\lambda$ with $\lambda=E_AE_CS>0$. Write $M=E_CS$, $N=E_AS$, assume both invertible and let $\rho_A,\rho_C$ denote actual marginals. For any simple tensor $P$,
$$\|(\rho_A\otimes\rho_C)^{-1}\rho-I\|
\le 2\|M^{-1}\|\|N^{-1}\|(\|S\|+\|P\|)\|S-P\|.$$
All norms are operator norms. Neither $S$ nor $P$ needs to be self-adjoint.

## Why it works

CHECKED. For $D(S)=(E_AE_CS)S-(E_CS)\otimes(E_AS)$, $D(P)=0$. Subtract products one factor at a time and use contractivity. The relative error is exactly $(M^{-1}\otimes N^{-1})D(S)$ since $\rho_A=\sigma_A M/\lambda$ and $\rho_C=\sigma_C N/\lambda$. Reversing the factors would require extra justification.

PROVED use. With isolated Gibbs Hamiltonians $H_X$, set $F_{X,Y}=e^{\beta(H_X+H_Y)}e^{-\beta H_{XY}}$. For $ABC$ take $S=E_B(F_{A,B}F_{AB,C})$ using isolated $B$. Truncate the two cuts to opposite ends of $B$, then take the product of their separate averages **in that same state**. Localization and scalar covariance via Lemma A.2 pay for the approximation. Separate single-cut estimates pay for the two inverses.

## Limits

Ill-conditioned partial averages can erase the gain. The paper's finite-chain estimates assume bounded local dimension and interaction decay, with a high-temperature restriction for stretched exponential tails. I did not check the complex-time input or infinite-volume passage. The library's rare-boundary-reading records the complementary obstruction.

## Tried on

- Yang–Mills (2026-12-31). ARGUED, worth testing in a weighted mean-square variant. A half-period transfer kernel factors through a single middle slab. Test whether normalization cancels the large separate end weights before estimating their covariance. Reject a direct supremum bound if even one marginal inverse grows without a compensating factor. The scalar algebra also holds for U(1), so the missing cancellation must use the Wilson law.
