---
name: Shared edge coordinates for almost extension lower bounds
does: Force dimension-dependent approximation error for sphere-net extensions in every norm.
use_when: Data on separated points can use a costly coordinate whose oscillation is hidden by the separation.
kind: counterexample
field: Metric geometry
status: proved
checked: Codex checked the determinant replacement and the paired signs by hand
source: https://hexagonmath.org/2612.05133v2 Theorem 1 and Lemma 3, §§1–3, pp. 1–4
found: 2026-12-22
---

## Statement

PROVED. For a real normed space \(X\) of dimension \(n\ge1\), suppose \(L,A\ge1\) work for every \(\epsilon>0\), every \(\epsilon\)-separated, \(\epsilon\)-covering subset of its unit sphere and every 1-Lipschitz map from that net to any normed space. Working means an \(L\)-Lipschitz map on \(X\) agrees to within \(A\epsilon\) on the net. Then \(A\ge\sqrt n/(3072 L^2)\).

## Why it works

For \(n>1\) put \(m=n-1\). Choose a norming pair \(\phi(e)=1,\|\phi\|=\|e\|=1\). On the unit ball of \(\ker\phi\), \(u(h)=(e+h)/\|e+h\|\) is 2-Lipschitz with inverse there given by the 12-Lipschitz sphere map \(z(x)=(x-\phi(x)e)/\max(1/2,\phi(x))\). Maximize \(\det Q,\ Q=\sum_{i=1}^{2m}v_iv_i^T\), over that ball in fixed coordinates. For \(p_i(h)=v_i^T Q^{-1}h\), the diagonal sum is \(m\). CHECKED. Replacing \(v_i\) by \(h\) gives determinant ratio \((1+h^TQ^{-1}h)(1-p_i(v_i))+p_i(h)^2\le1\). Summing gives \(\sum p_i(h)^2\le1\) on the ball.

Put \(t=1/(2m), K=16L,D=12\sqrt{2m},\epsilon=2Kt\). For signs \(s\) let \(h_s=t\sum s_iv_i\). Index coordinates by **unoriented** cube edges. At the edge through \(s\) in direction \(i\), prescribe \(g(x)_{[s,i]}=\operatorname{clip}_{[-t,t]}p_i(z(x)-h_s+ts_iv_i)\). Use the target norm \(\max(K\|w\|_\infty,\max_s|B_s(w)|/D)\) with \(B_s(w)=\sum_i s_i w_{[s,i]}\). Separation controls the first term and Cauchy–Schwarz the second. At \(u(h_s)\) the signed sum is \(tm\). On the whole sphere extension error is at most \((1+A+L)\epsilon\) by a nearest net point. Pairing endpoints of each edge bounds the average extended signed sum by \(2m(4tL/K)/2=tm/4\). Comparing gives the claim.

## Limits

The target is allowed to grow exponentially. Nothing here proves the same loss for a fixed target or optimal dependence on \(L\). The accompanying formalization was not replayed.

## Tried on

- ARGUED — Yang–Mills (2026-12-22), no direct use. It tests universal extension from sampled configurations. A fixed scalar Wilson observable does not meet the adverse target quantifier.
