---
name: Attaining a covariance envelope with one static response
does: Turns an absolute-correlation upper bound into the exact large-population worst variance for a fixed nested design.
use_when: The response sees the assignment but cannot explicitly depend on the observation rate.
kind: counterexample
field: Probability and experimental design
status: proved
checked: CHECKED by Codex — checked the independent pair covariance and uniform variance normalization.
source: https://hexagonmath.org/2612.09633v1 §§2–3, correlation and finite tests
found: 2026-12-28
---

## Statement

PROVED (fixed-rule argument). For independent uniform $U_j$ on $[0,1]$ put $Z_j(t)=1_{\{U_j\le t\}}$. Fix distinct $p_i\in(0,1)$ and real weights $w_i$, finitely many. Among functions $f$ on $n$ bits with mean zero and variance at most 1 at every $t$, the supremum of $\operatorname{Var}\sum_i w_i f(Z(p_i))$ tends as $n\to\infty$ to
$$\sum_{i,j}|w_iw_j|\frac{\min(p_i,p_j)-p_i p_j}{\sqrt{p_i(1-p_i)p_j(1-p_j)}}.$$
This expression bounds the variance at every $n$ even if only the measured variance caps hold.

## Why it works

The one-bit correlation bound tensorizes by conditioning and total variance. For sharpness interpolate the signs of $w_i$ by a continuous $s$ with $|s|\le1$. Use
$$f(Z)=(Z_1-Z_2)G\left(\frac{\sum_{j=3}^n Z_j}{n-2}\right),\quad
G(t)=s(t)/\sqrt{2\max(\eta,t(1-t))}$$
with $0<\eta\le\min_i p_i(1-p_i)$. CHECKED. The independent two-bit difference has covariance twice the bridge kernel and mean zero. Uniform Bernstein approximation of $G^2$ bounds the variance by $1+o(1)$ uniformly, so rescale by a factor tending to one. At the fixed nodes the bounded multipliers converge in mean square, giving the claimed signs.

## Limits

The response is allowed to depend on the rule. Moving nodes require additional compactness. Independent ranks and absence of time trends matter.

## Tried on

- Yang–Mills (2026-12-28) — ARGUED. No direct use. A known variance cap alone does not justify cancellations across signed measurements. The witness relies on independent spare bits.
