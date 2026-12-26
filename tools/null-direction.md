---
name: Second-order movement of a fitted projection under the null
does: Adapt a direction using the same sample while keeping its null displacement of order one over sample size.
use_when: Under a conditional mean null no single index is identified, but a fixed projection has a tractable test law.
kind: bound
field: Nonparametric specification testing
status: proved
checked: Codex derived the deterministic norm bound and fixed-iteration argument under explicit sufficient conditions.
source: https://arxiv.org/abs/2612.40192 §2.2 pp. 5–6 and Appendix B pp. 25–27, Lemma B.1
found: 2026-12-26
---

## Statement

PROVED mechanism, CHECKED sufficient form. For a sample $(X_i,\widehat U_i)$, $X_i\in\mathbb R^p$, fixed $C^1$ basis $q:\mathbb R\to\mathbb R^R$ and direction $b$, write $q_i=q(X_i^\top b)$, $D_i=X_iq'(X_i^\top b)^\top$, and $\langle\cdot\rangle$ for empirical average. Fit $\alpha=\langle q_iq_i^\top\rangle^{-1}\langle q_i\widehat U_i\rangle$. Update
\[
 b^+=b+2\eta\langle(\widehat U_i-\alpha^\top q_i)D_i\rangle\alpha .
\]
Suppose uniformly in a fixed ball about the deterministic start, the Gram matrix has minimum eigenvalue at least $\lambda>0$, $\|\langle q_i\widehat U_i\rangle\|\le A$, $\|\langle \widehat U_iD_i\rangle\|\le B$ and $\langle\|q_i\|\|D_i\|\rangle\le C$. For $K$ steps with $0<\eta\le H$ the displacement is at most
$2KH(B+CA/\lambda)A/\lambda$ if this fits inside the ball. Thus for fixed $K,H$ and $A,B=O_p(n^{-1/2})$, $C,1/\lambda=O_p(1)$ it is $O_p(n^{-1})$.

## Why it works

CHECKED. The first residual term is the product of two small empirical scores, one through $\|\alpha\|\le A/\lambda$. The fitted term is quadratic in $\alpha$. Bound each step in the whole ball before substituting the random direction. The paper obtains small scores from the conditional mean null, empirical process bounds and nuisance control. Its final kernel test needs an additional local oscillation estimate.

## Limits

No conclusion for unconstrained optimization over all directions or arbitrary iteration counts. A small displacement need not be small relative to the smoothing bandwidth. I did not verify the full degenerate U-process or bootstrap argument.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED, no direct use. A null-stable search could explore a family of probes, but lack of detection would give no upper bound on unobserved modes.
