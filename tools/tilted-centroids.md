---
name: Centroid fitting under an exponential query tilt
does: Control large score misses under a baseline distribution and key-specific Gaussian tilts while tracking the price of moving a centroid.
use_when: A single representative must support both ranking and approximate sums of exponential weights.
kind: bound
field: Sparse attention
status: proved
checked: CHECKED by the reader, the tilt, normal equations, rank event and a moment-only limitation.
source: https://arxiv.org/pdf/2612.40324 §§4.2–4.3, pp. 6–7 and App. A, pp. 15–18
found: 2026-12-26
---

## Statement

**PROVED** For keys $k_i$ in Euclidean space, fix a positive definite second-moment bound $S$, baseline Gaussian $N(\mu,C)$ with $C=S-\mu\mu^t\ge0$, and a common reference key $b$. Tilt the Gaussian by $\exp(q^t(k_i-b))$ and normalize. Write $m_i=\mu+C(k_i-b)$, $L_i=\|S^{-1/2}m_i\|$, $h_i=S^{-1/2}m_i/L_i$ when nonzero. Choose $0\le s_i\le1$ (zero for undefined axes), $\gamma>0$. In a cluster of size $n$ fit $c$ by minimizing
\[
\sum_i\|r_i\|^2+\gamma\sum_i s_i a_i^2,\qquad r_i=S^{1/2}(k_i-c),\quad a_i=h_i^t r_i
\]
with an arbitrary unit axis for a zero weight. For $s_i>0$ the tilted probability of $q^t(k_i-c)\ge t>0$ is at most $(\|r_i\|^2+L_i^2 a_i^2)/t^2$. This bounds a missed key exceeding the retrieval cutoff by $t$ when all clusters scoring strictly above the cutoff are fully loaded. For any query law with second moment $\preceq S$, the same probability is at most $\|r_i\|^2/t^2$ and
\[
E(q^t(c-\bar k))^2\le\gamma^2(n^{-1}\sum s_i)(n^{-1}\sum s_i a_i^2)
\]
where $\bar k$ is the cluster mean.

## Why it works

**CHECKED** Completing the square shifts the mean to $m_i$ and leaves $C$ unchanged. Apply Markov to the squared residual. The normal equation gives $nS^{1/2}(c-\bar k)=\gamma\sum s_i a_i h_i$. Cauchy gives the bias bound. The transformed Hessian divided by two lies between $nI$ and $n(1+\gamma)I$, so the fit is well conditioned.

## Limits

A Gaussian exponential tilt is a model. It omits the query-dependent softmax denominator. Second moments do not bound exponential moments. Even a scalar variable equal to $M$ with probability $M^{-2}$ and zero otherwise has unit second moment and unbounded exponential mean as $M$ grows. I did not verify benchmark results.

## Tried on

- **ARGUED** Yang–Mills (2026-12-26) — A coarse boundary basis could emphasize large Boltzmann weights. The rare scalar spike already kills a pressure bound from residual variance alone. Test uniform exponential integrability before fitting sectors. Untested.
