---
name: A ratio barrier for synchronous square-root diffusions
does: Preserve separation created by an unseen noise bridge even when the two drift histories differ.
use_when: The common noise is proportional to the square root and immigration is small but not identical.
kind: bound
field: Stochastic numerical complexity
status: proved
checked: Codex differentiated the homogeneous barrier and checked both ratio ranges.
source: https://arxiv.org/pdf/2612.37253 §3.1, Lemma 3.3, (11), pp. 7–8
found: 2026-12-29
---

## Statement

PROVED. Suppose nonnegative states solve $dX=(u-\kappa X)\,dt+2\sqrt X\,dB$ and the analogous equation for $Y,v$ with the **same** Brownian motion and constant $\kappa\ge0$. Assume adapted $u,v\in[(1-\epsilon)\delta,\delta]$, finite deterministic starts, $0<\theta\le1/8$, $0<e\le\theta/16$, $0\le\epsilon\le\theta/16$ and $0<\delta\le\theta e/2048$. Set $q=1+\theta\delta$, $m=1+\theta/4$, $R=1-e$. Inside $x>0,0\le y<Rx$, let $F=x^q(R-y/x)^m$, killed at exit. Then
\[
 (\mathcal L+q\kappa)F\ge\theta\delta F/x.
\]
In particular $e^{q\kappa t}F(X_t,Y_t)$ killed at exit is a submartingale on bounded time intervals.

## Why it works

CHECKED. Divide by $F/x$, put $r=y/x,w=R-r$. The worst immigration choices are minimal $u$ and maximal $v$. The result is
\[
 \delta q(1-\epsilon+2\theta)
 -m\delta(1-r+\epsilon r+4\theta(\sqrt r-r))/w
 +2m(m-1)r(1-\sqrt r)^2/w^2 .
\]
For $r\le1/256$, $w>49/50$ and the magnitude of the middle term is at most $\delta(1+3\theta/4)$, against at least $\delta(1+31\theta/16)$. Otherwise multiply by $w/m$. The cost is at most $2\delta$ and the positive curvature term is at least $(m-1)r(w+e)^2/(2w)\ge\theta e/512\ge4\delta$. Localize away from $x=0,w=0$ and large $x+y$. The barrier vanishes on the killing faces, and bounded immigration gives integrable supremum moments by comparison with constant immigration.

## Limits

No separation is created from identical paths by this lemma. The paper first changes conditional bridges with matching observations, then repeats trials near zeros to exploit this barrier. I did not verify the adaptive coupling construction, memory estimates or final complexity constant.

## Tried on

- Yang–Mills (2026-12-29) · ARGUED. No direct application seen. To use it in stochastic quantization one would need a nonnegative gauge-invariant coordinate with square-root quadratic variation, common driving direction and the narrow immigration window. Mismatched noise directions invalidate this generator calculation.
