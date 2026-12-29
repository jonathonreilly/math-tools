---
name: An exact diagonal loss along a Bernoulli resolvent flow
does: Express departure from the reference resolvent by a positive squared error and cancel the leading drift as mask density changes.
use_when: One samples coordinates of a projection and needs stability in addition to an extremal inequality.
kind: comparison
field: Random matrices
status: proved
checked: CHECKED by Codex. Recomputed the trace subtraction, characteristic and fourth-power control by hand.
source: https://hexagonmath.org/2612.09655v1 §3, exact identity and flow lemma.
found: 2026-12-28
---

## Statement

PROVED. Let $P=P^*=P^2$ of order $n$, $0<\gamma=\operatorname{rank}(P)/n<1$. Select coordinates $S$ independently with probability $0<p<1$, $q=1-p$, mask $D$. For $u\ge0$ put
$Y=P(I+uPDP)^{-1}P$, $L=E\operatorname{Tr}(I+uP[S])^{-1}/(np)$.
Pick $i$ uniformly independently and set $X=Y_{ii}$ with bit $i$ forced absent. Let $H(x)=qx+p(1+u)x/(1+ux)$ and solve $H(e)=\gamma$ for $e\in[0,1]$. Then
\[
L-\frac1{1+ue}=\frac{q}{H'(e)}\left(\frac{u}{1+ue}\right)^2 E\frac{(X-e)^2}{1+uX}.
\]
For $p,u$ in compact subintervals of $(0,1),(0,\infty)$ the left side is comparable, with constants depending only on those intervals, to
$n^{-1}(\sum_i(P_{ii}-\gamma)^2+\sum_{i\ne j}|P_{ij}|^4)$.

## Why it works

CHECKED. Turning the omitted bit on changes $X$ to $X/(1+uX)$. Thus $L=E(1+uX)^{-1}$ and tracing $Y+uPDY=P$ gives $EH(X)=H(e)$. Substitute
$X-e=(1+ue)(X-e)/(1+uX)+u(X-e)^2/(1+uX)$ to get the exact identity.

PROVED stability step. Vary $p$ with $qu'=u(1+u)/(1+ue)$, keeping $(1+u)e/(1+ue)$ constant. Set $\beta=u/(1+ue)$, $\beta_l=u/(1+uY_{ll})$. Apply $\mathcal T=q\,d/dp+\sum_{l\notin S}(\text{add }l-I)$, differentiating at fixed mask. The expectation is $q$ times the total derivative of the expectation. The derivative $-YDY$ with respect to $u$ cancels against the common part of the rank-one updates since $Y(I-D)Y=Y-(1+u)YDY$. This leaves
$\mathcal TY=-\beta Y+Y\operatorname{diag}_{l\notin S}(\beta-\beta_l)Y$.
Track $U=\sum_{i\ne j}|Y_{ij}|^4$ and $V=\sum_{i\notin S}|Y_{ii}-e|^2$. The remainder matrix costs $O(u^2\sqrt V)$ in Frobenius norm. Squared diagonal jumps feed $V$ from inactive pairs in $U$. Adding an endpoint only shrinks that pair, so their expected contribution is at least $q^2 EU$ before the bounded jump coefficient. The paper controls $|\mathcal T(U+V)|$ by $C(U+V)$ and integrates both ways.

## Limits

CHECKED. At $u=0$ the resolvent gap is zero regardless of geometry. Fixed-size sampling does not have this bit identity. I did not verify the analytic extension, all flow estimates or finite-size bias expansion.

## Tried on

- Yang–Mills (2026-12-28) — ARGUED, untested for a Gaussian fluctuation projection. First examine a flat connection. After removing redundant modes, any result depending only on the Abelian incidence projection repeated in color cannot supply strict nonabelian decay. A Wilson measure is not a Bernoulli mask.
