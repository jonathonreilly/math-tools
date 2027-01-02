---
name: Recovering independent information from random ranks
does: Lower-bound permutation entropy by the conditional entropy of bins formed by a few sampled anchors.
use_when: Only ranks are observed but conditioning on latent locations leaves independent measurements on either side of thresholds.
kind: bound
field: Entropy and combinatorics
status: proved
checked: Codex checked the anchor decoding, collision identity and extension to many thresholds.
source: https://arxiv.org/pdf/2612.37519v1 §3, p. 7, proof of Theorem 1.3, (5)–(6), for the single-anchor argument. Multiple anchors derived here.
found: 2026-12-31
---

## Statement

PROVED source case. Let $(X_i,Y_i)$ be $n$ independent samples from a law with both marginals uniform on $[0,1]$, and $\pi$ the ranks of the $Y_i$ in increasing $X_i$ order. Let $\mu_x$ be the conditional law of $Y$ at $X=x$. If on a measurable set $E$ both $\mu_x([0,a])$ and $\mu_x([b,1])$ exceed $r>0$, $0\le a<b\le1$, then
$$H(\pi)\ge 2(n-1)(b-a)|E|\,r h(r),$$
where $h$ is binary Shannon entropy in nats.

CHECKED extension. For $1\le k<n$ use $k$ independent uniform cutpoints to partition the interval into bins $\mathcal B$. Then
$$H(\pi)\ge(n-k)E_{\mathcal B}\int_0^1 H((\mu_x(B))_{B\in\mathcal B})\,dx
\ge -(n-k)\log\int_0^1\iint (1-|y-z|)^k\,d\mu_x(y)d\mu_x(z)\,dx.$$

## Why it works

PROVED. If the first $Y$ lands in the gap, reveal all $X$ and which other $Y$ values are outside the gap. The pattern then tells on which side each outside point lies. Each eligible point contributes at least $h(r)$ and is outside with probability at least $2r$.

CHECKED. Instead reveal all $X$ and the first $k$ actual $Y$ values. Their sample labels are known, so every remaining point's bin is read off from $\pi$. Given the revealed information these bins are independent. Average their entropy contributions. Two independent redraws from $\mu_x$ share a bin exactly when all anchors miss the interval between them, up to null endpoints. Shannon entropy dominates negative log collision probability and Jensen gives the second bound.

## Limits

The collision version loses information when atoms coexist with continuous mass. CHECKED consequence — if the averaged conditional probability of $|y-z|\le t$ is at most $C t^\alpha$ for $0<t\le1$, $\alpha>0$, the integral is $O(k^{-\alpha})$ by integrating $k(1-t)^{k-1}$ against that probability. Taking $k=\lfloor n/\log n\rfloor$ for large $n$ gives $\liminf H(\pi)/(n\log n)\ge\alpha$. This is a hand derivation, with no priority claim.

## Tried on

- Yang–Mills (2026-12-31). ARGUED, no direct use. Conditional entropy of local ranks can grow even if the far boundaries are independent. It gives no upper bound on their dependence.
- Sampling entropy of singular permutons (2026-12-31). CHECKED the diagonal graph gives a zero bound. The uniform product gives the correct leading coefficient one by the collision estimate.
