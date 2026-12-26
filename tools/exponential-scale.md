---
name: Exponential approximation with an endogenous scale
does: Convert energy estimates on a complex eigenfunction and a slowly varying random scale into total variation convergence.
use_when: The squared amplitude should be exponential only after conditioning on large-scale fluctuations.
kind: comparison
field: Probability on compact manifolds
status: proved
checked: Codex verified the integration-by-parts identity and regularization order
source: https://hexagonmath.org/2612.08380v1 Part II.4–II.5, p. 10
found: 2026-12-26
---

## Statement

PROVED by the paper's argument in the Haar setting. CHECKED formulation. Along a sequence of compact boundaryless Riemannian manifolds with normalized volume, let smooth complex $F$ solve $-\Delta F=\Lambda F$, $\Lambda>0$. Use the bilinear gradient pairing $\Gamma$. Set $T=|F|^2$, $A=\Gamma(F,\bar F)/\Lambda$, $B=\Gamma(F,F)/\Lambda$. Let smooth $Q\ge0$ converge in law to $L>0$ almost surely. Suppose
\[
 \|A-Q\|_2+\|B\|_2+
 (\mathbb E TA)^{1/2}\|\nabla Q\|_2/\sqrt{\Lambda}\to0 .
\]
Then $T$ converges in total variation to the law of $L$ times an independent unit-mean exponential variable.

## Why it works

CHECKED. For smooth $|h|\le1$ put $\mu(q)=\int_0^\infty h(qs)e^{-s}ds$. The solution $g=e^{t/q}(qt)^{-1}\int_0^t(h(x)-\mu(q))e^{-x/q}dx$ satisfies $q(g+tg_t)-tg=h(t)-\mu(q)$. Use the integral below $q$ and the negative tail above it to get $|g|+|tg_t|\lesssim1/q$, $|g_q|\lesssim1/q^2$, independently of derivatives of $h$.

Take $q=Q+\epsilon$. Integration by parts against $\bar F g(T,q)$ gives
$\mathbb E Tg=\mathbb E[A(g+Tg_t)+B\bar F^2g_t+\bar Fg_q\Gamma(F,Q)/\Lambda]$.
The errors vanish for fixed $\epsilon$ except at most $4\mathbb E[\epsilon/(Q+\epsilon)]$. Regularized mixture densities converge pointwise for positive arguments, hence in $L^1$ by normalization. Then send $\epsilon$ to zero. Smooth tests suffice by regularity.

## Limits

Requires control of the cross gradient, even if the marginal law of $Q$ is known. The paper's model-specific fluctuation calculation was not independently established.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED, no direct use. An eigenfunction distribution does not bound its eigenvalue or count unseen states.
