---
name: Thin shells from two comparisons with the same parallel body
does: Propagate coarse surface-order counts to bounded widths with a summable relative error.
use_when: A rough distance has local forward and reverse comparisons to a norm but its global error exceeds the target width.
kind: multiscale
field: Random media
status: conditional
checked: Codex checked the radial inequality, shifted centers and geometric iteration by hand
source: https://hexagonmath.org/2612.05872v1 §3.4, parallel volumes and the bounded-width shell
found: 2026-12-22
---

## Statement

PROVED reduction. Let $S_t(w)$ be expected counts in $[t-w,t+w]$ with nonnegative counts, and fix $T$ and $w_0>0$. Define $H=\sup_{w\ge w_0} S_T(w)/(w(T+w)^{d-1})<\infty$ in dimension $d\ge1$. Suppose for $w_0\le w<T^{.96}$, $|t-T|\le2w$, there is one random finite nonempty seed set $A\subset\mathbb R^d$ and a norm. Put $V(r)=\mathrm{vol}(A+rB)$ for its unit ball $B$, $R=w^{1.02},e=10R^{.95},b=R+w+e$, $E=C H T^{d-1}w^{-1}$. Assume
\[
 S_t(w)\le E_{\rm prob}[V(b)-V(R-w-e)]+E,\quad
 E_{\rm prob}[V(b)-V(R-3w+3e)]\le S_{t-w+2e}(2w)+E.
\]
Suppose $T^{.96}>w_0$ and $S_t(w)\le K w(T+w)^{d-1}$ for $w\ge T^{.96}, |t-T|\le2w$. For sufficiently large $w_0=w_0(C,d)$, $H\le C_d K$ uniformly in $T$.

## Why it works

CHECKED. Nearest-seed regions with ordered ties are star shaped. Each radial contribution to $V'(r)/r^{d-1}$ is nonincreasing. For $0<l<L<b$ the outer layer of thickness $l$ is at most $(l/L)(b/(b-L))^{d-1}$ times that of thickness $L$. Use $l=2w+2e,L=4w-2e$. After dividing by $w$ the factor to the next normalized count is $1+O_d(w^{-.02})$. The shifted center stays within twice the next width. Doubling to first crossing costs a bounded product, with terminal width below $2T^{.96}$. Errors sum to $O_d(C H T^{d-1}/w_0^2)$ and absorb after normalization.

## Limits

The two inclusions must price failed tests in both directions, including sites outside the original shell. The paper uses the first successful larger scale for that direction. I did not verify the probability estimates establishing these hypotheses.

## Tried on

- Yang–Mills (2026-12-22). ARGUED · No direct use for the torus pressure. A log transfer cost would first need local reverse near-geodesics without an assumed mass. Test any such proposal on a flat direction where the putative norm vanishes.
- First-passage percolation fluctuations (2026-12-22). ARGUED · Untested for expected level counts. This comparison alone gives no fluctuation exponent.
