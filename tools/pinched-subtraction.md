---
name: Subtracting auxiliary information by a pinched test
does: Bounds a difference of mutual informations from below by a test on the retained state alone.
use_when: An arbitrarily large mutual information term must cancel at unit coefficient.
kind: comparison
field: Quantum information
status: proved
checked: CHECKED by Codex for pinching loss, order of limits and binary optimization
source: https://arxiv.org/pdf/2612.41308#page=5 (Theorem 4.1 and Corollary 4.3, pp. 5–7, Theorem 7.2 p. 10)
found: 2026-12-26
---

## Statement

**PROVED.** Let $\omega_{ACBD}$ be any finite-dimensional extension of a density matrix $\rho_{AB}$. In bits put $\Delta=I(AC:BD)_\omega-I(C:D)_\omega$ and $E_I(\rho)=\tfrac12\inf_\omega\Delta$. Here $I(S:T)=H(S)+H(T)-H(ST)$ with $H(S)=-\operatorname{Tr}\rho_S\log_2\rho_S$ for the relevant marginal. For $X>0$,
$$\tfrac12\Delta\ge\operatorname{Tr}\rho\log_2X-\log_2g(X),\quad
g(X)^2=\max_{\|U\|_2=\|V\|_2=1}\operatorname{Tr}X(U\otimes V)X(U\otimes V)^\dagger,$$
using Hilbert–Schmidt norms on local matrices. In particular $2E_I\ge D_{\rm bin}^+(p\|s)$ for any effect $0\le M\le I$, $p=\operatorname{Tr}M\rho$, $s=\max_{a,b}\langle a\otimes b,M(a\otimes b)\rangle$ on unit products. The divergence is binary relative entropy in bits when $p>s$, zero otherwise.

## Why it works

Write $\theta=\omega_{AC}\otimes\omega_{BD}$, $\eta=\omega_{CD}$, $\zeta=\omega_C\otimes\omega_D$. The two mutual informations are $D(\omega\|\theta),D(\eta\|\zeta)$. The entropy variational inequality with log-majorization gives $D(\omega\|\theta)/2\ge\operatorname{Tr}\omega\log H-\log\|\theta^{1/4}H\theta^{1/4}\|_2$. Use $H=X^{\otimes n}\otimes Y$ on copies and factor the norm by Theorem 3.1.

**CHECKED.** Pinch $\eta_n=\eta^{\otimes n}$ in the eigenblocks of $\zeta_n=\zeta^{\otimes n}$ to $\hat\eta_n$. For faithful states $Y=\hat\eta_n^{1/2}\zeta_n^{-1/2}$ has weighted norm one. Its expected log gives $D(\hat\eta_n\|\zeta_n)/2$. The loss before halving is $D(\eta_n\|\hat\eta_n)\le\log v_n$, since $\eta_n\le v_n\hat\eta_n$ for $v_n$ blocks. The count is polynomial in $n$ for fixed auxiliary dimension. Divide by $n$, pass to the limit, then approximate singular states. For the binary consequence use $X=\sqrt{I+(z-1)M}$, $z\ge1$, $g(X)^2\le1+(z-1)s$ and optimize the scalar chord bound.

## Limits

Take the auxiliary infimum last. The proof uses the two-copy power theorem. I did not independently establish that theorem or the optimality family. The comparison controls entanglement, not arbitrary classical correlation.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED, failed as a direct gap test. A perfectly correlated classical pair is separable and can have zero conditional entanglement.
- Parallel repetition for two unentangled quantum proofs (2026-12-26) · PROVED application in §7–8 with internal correlations allowed. Sublinear initial entanglement need not give exponential suppression.
