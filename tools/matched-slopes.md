---
name: Matching contact slopes to separate convolution supports
does: Force one product in a vanishing correlation to outweigh the entire remainder.
use_when: Two tails obey opposite log-curvature bounds but the actual coefficients can be sparse or complex.
kind: rigidity
field: Weighted translations
status: proved
checked: Codex checked slope inequalities, the geometric threshold and both normalized tails by hand.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Backward-intertwiners-and-a-transitive-commutant-September-27-2026/paper.pdf §2, quadratic weighted translation criterion and proof
found: 2026-12-22
---

## Statement

PROVED (Domar method specialized in the paper). Take positive decreasing $w_j$, $j\in\mathbb Z$, with $\log w$ convex on $j\le0$, concave on $j\ge0$, $\sum_{j\ne0} w_j^{1/j}<\infty$ and
\[
 \log w_{\pm n}/n^2\to\mp a,\qquad a>\log3 .
\]
If nonzero sequences $b,c$ have $b/w,cw$ bounded and $\sum_j b_j c_{j-r}=0$ for every integer $r\ge1$, then $\max\operatorname{supp} b\le\min\operatorname{supp} c$, both finite. Thus the only closed right-translation invariant spaces for the norm $\|wz\|_2$ are coordinate tails, including zero and the whole space.

## Why it works

Normalize $w_0=1$ and both bounds to one. Step ratios are summable by convexity and the signed roots. If both offending supports are unbounded, form the greatest convex minorants $A_m,B_p$ of $-\log|c_{-m}|,-\log|b_p|$ on positive indices with anchor zero at zero. They dominate $\log w_{-m},-\log w_p$. A strict slope increase forces contact, since a slack vertex could be raised.

Choose $\log3<\lambda<a$. With $\alpha,\gamma$ the successive slopes of $A,B$, infinitely many $\alpha_{m+1}-\alpha_m>2\lambda$ occur by double summation. Choose the last $p$ with $\gamma_p\le\alpha_m+\lambda$. CHECKED. Both indices are contacts. For $r=p+m$ the majorant log $-B_{p+n}-A_{m-n}$ is concave on $[-p,m]$ and falls by more than $\lambda$ on both steps away from zero. The other middle terms cost at most $2/(e^\lambda-1)<1$ times the central product. For either $v=e^{-B}$ or $e^{-A}$ the corresponding normalized outer tail is at most
\[
 \sum_{k\ge1}v_{k+r}/(v_kv_r)=o(1)
\]
by domination by $v_{k+1}/(v_kv_1)$ and decay at fixed $k$.

If $h=\min\operatorname{supp}c$ exists but $b$ is unbounded in support above, shift by $p-h$ at contacts of $B$. With $p_0>\max(0,h)$ fixed, the terms after division by $v_p$ are bounded by $w_{h+k+1}/(v_{p_0}w_{h+k})$ for $k\ge1$ and tend to zero. Reflect and reciprocate the weights for the other case. Finite endpoints violating order yield a single nonzero term. Apply to a vector and annihilator, using the zero shift to remove equality, to obtain the tail description.

## Limits

The constant is a sufficient geometric threshold. Neither its optimality nor extensions beyond the stated growth were checked.

## Tried on

- Yang–Mills (2026-12-22) — ARGUED, no immediate use. SU(2) fusion sums over an interval of output spins. Test an exact shift identity on two fundamental characters first. Their product already has two channels.
