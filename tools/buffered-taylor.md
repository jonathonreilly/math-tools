---
name: Transport of smooth spectral windows to finite depth
does: Extend a fast approximation valid at large depth back to a fixed buffered point while preserving low coefficients.
use_when: An exponential-polynomial expansion is summable only far inside a chart.
kind: multiscale
field: Complex analysis and conformal field theory
status: proved
checked: CHECKED by Codex — checked the logarithmic change of variable, the Taylor tail and the low-mode plateau.
source: https://hexagonmath.org/2612.05733v1 — §13, extension of the window formula from late times to buffered cuts
found: 2026-12-22
---

## Statement

PROVED (one-slot estimate, isolating its analytic hypotheses). Fix real $T$ and $M$ large, $b=\log\log M$, $a=b^{-1/2}$, $u=ab$, $\alpha=1-e^{-b}$, $L=\lfloor M/\log^2 M\rfloor$. Set $s(w)=T+u+a\log(1-\alpha w)$ with the branch real at zero and $r=1+1/(2\log M)$. Suppose $F,Q_L,Q_M$ are analytic on a neighborhood of the image of $|w|\le r$. Suppose there
$$|F|+|Q_L|\le e^{C(1+L+u)},\qquad
\sup_{|w|\le1/2}|(Q_M-F)(s(w))|\le e^{-Mu+C(M+u)}$$
with fixed $C$. Write $\mathcal T f=\sum_{j=0}^M[w^j]f(s(w))$. Then
$$Q_L(T)+\mathcal T(Q_M-Q_L)=F(T)+O(e^{-cM/\log M})$$
for some $c>0$. If the two approximants agree on a low exponential polynomial, this contribution is unchanged.

## Why it works

CHECKED. $s(1)=T$, and $1-\alpha r\ge1/(2\log M)$ keeps the disk away from the branch cut. Split the error as the Taylor tail with sign reversed for $F-Q_L$ plus $\mathcal T(Q_M-F)$. The first costs $r^{-M}/(r-1)$ times its bound, the second at most $2^{M+1}$ times the small-disk bound. Both decay as claimed. On $e^{-\rho T}$ the multiplier is $e^{-u\rho}\sum_{j\le M}(a\rho)_j\alpha^j/j!$ with rising factorial. Differentiate in $\rho$ for log terms.

## Limits

This supplements the large-depth window in [Smooth bands](smooth-bands.md). The preprint obtains simultaneous bounds by controlling all child records before summing, paying quadratic tip-count costs against a larger quadratic tail. That model-specific continuation and the endpoint at four states are unchecked here.

## Tried on

- Yang–Mills (2026-12-22) · ARGUED. Open for OPEs only. Try a scale-separated Wilson coefficient expansion with all local counterterms fixed. A finite-order asymptotic without the small-disk estimate or a shrinking holomorphic tube defeats the transfer.
