---
name: Weighted two-copy bound with retained auxiliaries
does: Factors a positive test off a weighted Hilbert–Schmidt norm while keeping the actual auxiliary marginal norm.
use_when: An extension correlates a test with local memory and dimension factors would destroy the estimate.
kind: bound
field: Quantum information
status: proved
checked: CHECKED by Codex for the Rayleigh form, fixed point, cyclic contraction and scalar equality case
source: https://arxiv.org/pdf/2612.41308#page=4 (Theorem 3.1, pp. 3–5, Lemma 2.1 and Appendix A)
found: 2026-12-26
---

## Statement

**PROVED.** Work in finite-dimensional complex Hilbert spaces. Let $\theta=\alpha_{AC}\otimes\beta_{BD}$ for density matrices $\alpha,\beta$ and $\zeta=\alpha_C\otimes\beta_D$. For $X\ge0$ on $AB$ and $Y\ge0$ on $CD$,
$$N_\theta(X\otimes Y)\le g(X)N_\zeta(Y),\qquad N_\rho(H)=\|\rho^{1/4}H\rho^{1/4}\|_{\rm HS},$$
$$g(X)^2=\max_{\|U\|_{\rm HS}=\|V\|_{\rm HS}=1}\operatorname{Tr}X(U\otimes V)X(U\otimes V)^\dagger,$$
where $U,V$ act respectively on $A,B$. The constant is optimal over these references.

## Why it works

**CHECKED.** For faithful states put $Z=\zeta^{1/4}Y\zeta^{1/4}$ and $W=(\sqrt X\otimes\zeta^{-1/4})\sqrt\theta(\sqrt X\otimes\zeta^{-1/4})$. The squared left side is $\langle Z,\Phi_W Z\rangle$ for $\Phi_P(U)=\operatorname{Tr}_{\rm first}[P(I\otimes U)P]$. On Hilbert–Schmidt space $\Phi_P$ is positive semidefinite for $P\ge0$. Its $m$th power has trace $\|C_m(P)\|_{\rm HS}^2$, where entries of $C_m$ trace ordered products of $m$ blocks of $P$. Each Kraus product contributes its squared absolute trace.

Normalize $K_A=(I\otimes\alpha_C^{-1/4})\sqrt\alpha(I\otimes\alpha_C^{-1/4})$, likewise $K_B$. Then $\Phi_{K_A}$ fixes $\sqrt{\alpha_C}$, so conjugating to a unital map bounds its spectrum by one. Closing the auxiliary indices gives $C_m(W)=\sqrt{X^{\otimes m}}(C_m(K_A)\otimes C_m(K_B))\sqrt{X^{\otimes m}}$. Hence $\|\Phi_W\|^m\le g(X^{\otimes m})^2 d_C^2 d_D^2$.

**CITED and reproved in Appendix A** is Nilsson's $g(X^{\otimes m})=g(X)^m$. Take roots at fixed dimensions, then pass to singular states by continuity. With trivial auxiliaries take $\alpha=U^2,\beta=V^2$ from a positive maximizing pair (polar decomposition, Lemma 2.1).

## Limits

The reference must factor across laboratories. The proof is not uniform at finite power in growing auxiliary dimension. I checked the contractions and scalar identity case, not the entire tensor-power proof.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED, worth testing on a positive two-replica boundary kernel. Keep each slab's local memory in the marginal norm. First check whether the reference factors across the two sides and whether the centred test can be positive. A sign-changing subtraction is outside the theorem. For $X=I$ equality gives no strict gain.
