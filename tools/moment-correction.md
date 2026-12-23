---
name: Moment subtraction for a gapless convolution inverse
does: Produces a bounded signed inverse correction and a localized first moment despite vanishing low-frequency energy.
use_when: A formal Neumann inverse diverges but the source has the covariance of a multiple of the walk defect.
kind: bound
field: Harmonic analysis
status: proved
checked: CHECKED by Codex, moment orders, summability and telescoping by hand
source: https://arxiv.org/pdf/2612.32660v1#page=13 (Lemma 3.4 and §§3.4–3.5, pp. 13–14)
found: 2026-12-22
---

## Statement

PROVED. On $\mathbb R^n$ let $\mu$ be uniform probability on the unit ball, $A_r$ convolution averaging with its dilation by $r$, $P=\check\mu*\mu$. Take $J=\partial_r A_r$ for $1\le r\le2$ or $(A_{1+h}-A_1)/h$ for $0<h\le1$. Write $\beta$ for its kernel, $a=r$ or $1+h/2$ respectively. Then
$$R=\check\beta+a(\delta_0-P),\quad U=-a\delta_0+\sum_{l\ge0}R*P^{*l}$$
satisfy $(\delta_0-P)*U=\check\beta$. Uniformly in these parameters $\|U\|_{\rm TV}\le C_n$ and $D_y=(\delta_y-\mu)*U$ satisfies $\int(1+|z|)\,d|D_y|(z)\le C_n$ for $|y|\le1$.

## Why it works

PROVED. Split off a positive smooth squared bump from $P$. Except for an exponentially small binomial tail, split the smooth summands into $k$ disjoint blocks of order $l$. Differentiate once per block, averaging the score $\partial_i g/g$ of density $g$ in each. The scores have mean zero and finite variance. Independence gives derivative $L^1$ cost $O(l^{-k/2})$, with an extra $\sqrt l$ for first moments by Cauchy–Schwarz. Taylor subtraction transfers this to a bounded compact source killing degrees below $k$.

CHECKED. The second moments are $2a\Sigma$ and $2\Sigma$ for $\beta,P$ where $\Sigma$ is the covariance of $\mu$. Thus $k=3$ for $R$, $4$ for its difference. Both required tails sum like $l^{-3/2}$. Multiplying the finite sum by $\delta_0-P$ leaves only $-R*P^{*(l+1)}$ beyond the target at truncation $l$.

## Limits

Only the difference gets the stated first moment. This controls periodization loss by $O_n(1/L)$ via the fraction of a cube crossed by a shift. I did not verify the separate stripe calibration or its numerical certificates.

## Tried on

- Yang–Mills (2026-12-22) — ARGUED, open as an error estimate. After matching a common quadratic counterterm on both tori, test a blocked remainder against constants, linear and quadratic modes. A surviving quadratic term obstructs the summable estimate by this proof. Wilson steps still need a replacement for independent smoothing, and the estimate alone also works for a free field.
