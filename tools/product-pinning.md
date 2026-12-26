---
name: Pinning a product of correlated differences
does: Couple two points of the same planar law so a pinned product spreads while both marginals remain controlled.
use_when: Two varying frame coordinates enter as a product and their separate concentration bounds do not multiply.
kind: concentration
field: Discrete projections and Kakeya theory
status: proved
checked: Codex checked the line-cluster branch, gain iteration and normalization of both marginals.
source: [Manuscript](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/The-Kakeya-maximal-conjecture-in-three-dimensions-September-23-2026/paper.pdf) §8, controlled pinning, §9, ray improvement and construction of the pinning law [TeX lines 364–440](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/The-Kakeya-maximal-conjecture-in-three-dimensions-September-23-2026/build/sections/60-projections.tex#L364-L440)
found: 2026-12-22
---

## Statement

PROVED. Fix $0<s\le1,\ \gamma>0,\ 0<z_0\le1$. As $D\to\infty$, take finite index laws $\pi_D$ and finitely supported probabilities $\mu_i$ on a fixed bounded square in $(t,\theta)$. Every occupied square of a fixed nested dyadic grid at side comparable to $D^{-u}$ must have mass $D^{-su+o(1)}$ uniformly for $0\le u\le z_0$ and all indices. On radius $r\in[D^{-z_0},1]$ intervals the two marginal masses are at most $D^{o(1)} r^s,D^{o(1)}r^\gamma$, respectively, uniformly.

For every $\epsilon>0$ a subsequence admits a fixed rational $z\in(0,z_0]$ and a probability on $(i,x,y)$ with $x,y\in\mathrm{supp}\,\mu_i$. Both single-point marginals including the index are dominated by $D^{\epsilon z}\pi_D(di)\mu_i$. For almost every $(i,x)$ the conditional product $(t_y-t_x)(\theta_y-\theta_x)$ has mass at most $C D^{\epsilon z}r^{s-\epsilon}$ on every radius-$r$ interval, $D^{-z}\le r\le1$.

## Why it works

PROVED. If a positive fraction of indices have a line cluster of mass $\ge\delta^\eta$, $\delta=D^{-z}$ at fixed depth, restrict there. Marginal bounds force both direction components $\ge\delta^{O(\eta)}$. Exclude $|t_y-t_x|<\delta^{K\eta}$, $Ks>3,\ K\eta<1$. The product agrees with a nonzero slope times the squared time difference up to $O(\delta^{1-O(\eta)})$.

CHECKED. The excluded conditional mass is $O(\delta^{(Ks-1)\eta-o(1)})$. On the two remaining branches the derivative of the quadratic is at least $\delta^{O(\eta)}$. Pulling back an interval costs at most two intervals of length $O(r\delta^{-O(\eta)})$, including the approximation error at $r=\delta$. Choose $\eta$ small enough to absorb all normalization losses.

PROVED other case. With no cluster, a slowly refined mesh gives a positive ray exponent $\sigma$. On a symmetric relation of mass $1-o(1)$ improve to any exponent below $\min(s,(s+\sigma)/2)$ by linearization on a ladder $d_{j+1}<2d_j$ and the planar projection input. Iterate, using the product in the last step. Keeping anchors with retained mass at least $1/2$ then normalizing their sections costs at most twice the anchor bias in the second marginal.

## Limits

This gives a chosen coupling, not the independent pair or every resolution. The square lower bound is crucial when rescaling. I did not reprove the planar Furstenberg input (CITED) or every pruning estimate.

## Tried on

- Yang–Mills (2026-12-22) — ARGUED no direct use. Changing a pair law with a power loss is too expensive for the fixed threshold.
- Nonlinear pinned distance problems — ARGUED, untested for other split quadratic forms. Check both coordinate exponents in the null directions.
