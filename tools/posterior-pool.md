---
name: Tracking all heavy posterior atoms by a moving pool
does: Control total expected motion of a finite set of representatives by the motion of a hidden path.
use_when: Posterior laws can oscillate at high total variation even when the underlying signal moves very little.
kind: multiscale
field: Online algorithms
status: proved
checked: CHECKED the replacement inequality and predictable potential telescoping by hand. The downstream selector and lower bound were not certified.
source: https://arxiv.org/pdf/2612.40044 §7.1, Theorem 7.2, pp. 30–32, Appendix A
found: 2026-12-26
---

## Statement

PROVED. On a finite probability space let $Z_0=s,Z_1,\ldots,Z_T$ take values in a finite metric space and $\mu_t=\mathcal L(Z_t\mid\mathcal F_t)$ for an increasing filtration. The path need not be adapted. Given $0<\theta\le1$ and $M=4^{\lceil6/\theta\rceil}$, one can causally and deterministically maintain $M$ labeled representatives $a_i(t)$ starting at $s$ (repetitions allowed), containing every atom of $\mu_t$ of mass at least $\theta$, with
$$\mathbb E\sum_{t,i}d(a_i(t-1),a_i(t))\le M\mathbb E\sum_t d(Z_{t-1},Z_t).$$

## Why it works

CHECKED. Set $\alpha_j=1/\lceil\sqrt j\rceil$, $S=\sum\alpha_j$, $L=\sum\alpha_j^2$, $\gamma=(\theta L-4(1-\theta))/S$. Grouping equal denominators gives $S<2\sqrt M$ and $L>2\log\sqrt M-2$, hence $S/\gamma\le M$. Let $f_A(x)$ sum the ordered distances to the pool, smallest first, with weights $\alpha_j$.

For a missing heavy atom $r$ sort $z_i=d(a_i,r)>0$. Consider replacing each $i$ separately by $r$. At $r$ the decrease is at least $\alpha_i z_i$. At $x$ the positive increase is bounded by $\int_0^{s_i}\alpha_{n(u)}du$, where $s_i=(d(x,r)-d(x,a_i))_+\le z_i$ and $n(u)$ counts endpoints $\ge u$. This follows by integrating the rank of the moving distance. Weight alternatives by $\alpha_i/z_i$. The [ordered-cap bound](ordered-caps.md) gives at most four total increase elsewhere, versus at least $L$ decrease at $r$. Thus some replacement reduces $\mu_t f_A$ by at least $\gamma z_i$. Iterate in a fixed tie order. Strict descent on a finite space ensures termination.

Between updates, $f_{A_{t-1}}$ is predictable and $S$-Lipschitz. The expected change from updating the law equals the expected change evaluated on the hidden step by conditioning at the two times. It costs at most $S$ times expected hidden movement. Telescope from zero.

## Limits

Exponential dependence on $1/\theta$. The result controls expected movement, not every realization. Arbitrary changing measures without a common filtered signal do not support the predictable cancellation.

## Tried on

- Yang–Mills (2026-12-26). ARGUED. A pool for coarse boundary sectors would need atoms of fixed mass. Haar-continuous boundary data have none. Kill a discretized version if the required threshold vanishes with lattice spacing.
