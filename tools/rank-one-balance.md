---
name: Sharp reciprocal rescaling of rank-one families
does: Convert an absolute scalar pairing bound into two simultaneous Bessel estimates with dimension-free cost.
use_when: A sum of rank-one couplings will be reused with arbitrary matrix coefficients.
kind: bound
field: Operator theory
status: proved
checked: Codex checked minimax on active indices, Gaussian normalization and the countable limit.
source: https://hexagonmath.org/2612.07580v1 §§2–5, balancing lemma and sharpness
found: 2026-12-28
---

## Statement

PROVED — Let $T_i x=m_i\langle x,\psi_i\rangle\phi_i$ between real or complex Hilbert spaces (linear first), with finitely or countably many indices and
$$C=\sup_{\|x\|=\|y\|=1}\sum_i|\langle T_i x,y\rangle|<\infty.$$
For $b(a)=\sup_{\|x\|=1}\sum_i|\langle x,a_i\rangle|^2$, let $B$ be the infimum of $\max(b((\alpha_i\phi_i)),b((\beta_i\psi_i)))$ subject to $\alpha_i\overline{\beta_i}=m_i$. Then $C\le B\le KC$ with sharp $K=\pi/2$ real and $4/\pi$ complex. In fixed positive finite dimensions $p,q$, the sharp $K$ is $1/(\sqrt{pq}\,\mu_p\mu_q)$ where $\mu_d$ is the mean absolute first coordinate of a uniform unit vector.

## Why it works

PROVED — Drop zero operators temporarily. In finite dimensions set $t_i=|\alpha_i|^2$ and use output and input trace-one positive matrices to obtain $u_i=\langle D\phi_i,\phi_i\rangle$, $v_i=\langle E\psi_i,\psi_i\rangle$. Scaling all $t$ balances the two worst costs, so the infimum is unchanged by averaging instead of maximizing. CITED — Sion minimax exchanges the convex positive orthant and compact density matrices. Independent minimization gives $B=\max_{D,E}\sum |m_i|\sqrt{u_iv_i}$.

CHECKED — Independent Gaussians with these covariances realize the latter sum times $(\mathbb E|G_1|)^2=2/\pi$ or $\pi/4$. Their mean norms are at most one, sharpened by averaging eigenvalue permutations inside the concave square root. Discretizing both spheres gives sharpness. At cost $M$ each active coordinate lies between $|m_i|^2\|\psi_i\|^2/M$ and $M/\|\phi_i\|^2$. Diagonal extraction preserves both bounds on every finite set, then use monotone convergence. Zero vectors with nonzero symbol can cost an arbitrarily small summable allowance.

## Limits

The absolute sum is crucial. Opposite terms $T,-T$ have zero sum but $C=2\|T\|$. For matrix contractions $A_i$ the factorization through the diagonal blocks gives $\|\sum T_i\otimes A_i\|\le B$. It supplies no bound on trace multiplicities by itself. No formal replay.

## Tried on

- Yang–Mills (2026-12-28) — ARGUED. Open. On a vacuum-subtracted seam decompose a signed transfer remainder into rank-one channels before attaching spectator indices. First test the absolute pairing on a single repeated representation block. Stop if its cost grows with cutoff or destroys a needed cancellation. A uniform small scalar estimate could survive spectator amplification at fixed cost, but must already use nonabelian structure.
