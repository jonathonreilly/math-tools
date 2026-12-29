---
name: Turning repeated torus labels into an affine lift or long regular blocks
does: Uses a primary-factor dilation and a mesh refined near the cut to separate short returns from long regular rotations.
use_when: A torus progression revisits small boxes but a representative cut can hide the real affine structure.
kind: rigidity
field: Ramsey theory
status: proved
checked: CHECKED by Codex — the closest-return gcd, the endpoint argument for arbitrary heavy labels and the nonzero-step floor at a cut.
source: https://github.com/openai/math/blob/25d68c071b/preprints/Quantitative-Superexponential-Bounds-for-van-der-Waerden-Numbers-September-23-2026/paper.pdf §§2 and 5, Dilation of short periods and Outer-color dichotomy
found: 2026-12-27
---

## Statement

PROVED. For sufficiently large integer $k$, let $D=\lceil k^{1/10}\rceil$, $M=\lceil k^{1/2}\rceil$, $H=k^{-2}$, $h_0=D^2$ and
$$\lambda=\prod_{\ell\le h_0,\ \ell\ {\rm prime}}\ell^{\lfloor\log(2M)/\log\ell\rfloor}.$$
Take $q$ a power of a prime $>k$ with $\log q=O(k^{9/10}\log k)$ and work modulo $q^D$. Use $x_i(n)=n/q^i\bmod1$, $y_i=\lambda x_i$ for $1\le i\le D$. Partition $[0,1)$ for $x$ at width $H_x=H/\lambda$. For centered $y\in[-1/2,1/2)$ partition each half at distances
$$\alpha(e^{jR/m}-1),\quad \alpha=q^{-D-1},\quad R=\log(1+1/(2\alpha)),\quad m=\lceil R/H\rceil,\quad j=0,\ldots,m$$
from the cut $1/2\bmod1$. Take left-closed, right-open intervals throughout. Label by all $2D$ intervals.

On a length-$k$ progression of nonzero step call a label heavy if it occurs $>k/M$ times. If one exists, the minimum gap $h$ between visits to a chosen heavy label is at most $2M$. Either $h\le h_0$ and **all** centered $y$ representatives are affine in the index, or $h>h_0$ and every full consecutive $h$-block containing any heavy visit has distinct labels and at least $h/2$ regular positions. Here the paths have steps $(t+u)/h,(\lambda t+v)/h$ modulo one, $t\in\{0,\ldots,h-1\}^D$, $|u_i|\le H_x$, $v=\lambda u$, $|v_i|\le H$. A position is regular if every coordinate with $h\nmid\lambda t_i$ stays at least $1/(1000D)$ from the cut. For $h\mid\lambda t_i$, $|v_i|$ is at most the current $y_i$ interval width throughout such a block.

## Why it works

PROVED. A box of widths $\le2H$ forces any three visits to interpolate affinely. The difference of the cross-multiplied slopes is integral and has size $\le2kH<1$. Comparing the closest gap with the full span gives $|u_i|\le2MH_x/k$, $|v_i|\le4MH/k$, and integrality gives $v=\lambda u$. A common divisor of $h$ and all $t_i$ gives an earlier visit by convex interpolation, so the rational vector has order $h$. Incongruent indices differ in some $x$ coordinate by at least $(1-2MH)/h>H_x$. For any heavy interval of width $w$, its extreme visits are $ah$ apart with $a\ge k/(2M)$. Their representative difference equals $av_i$ since the possible wrap error is an integer smaller than one. Thus $|v_i|\le2Mw/k$.

CHECKED. The mesh width at cut distance $\rho$ lies between $H(\rho+\alpha)/4$ and $2H(\rho+\alpha)$ by $H/2\le R/m\le H$. A short $h$ divides $\lambda$. The real drift $s=v_i/h$ has $k|s|<1/2$ and if nonzero $|s|\ge q^{-i}\ge\alpha$. If its segment hits the cut, even at an endpoint, all sampled widths are $\le2H(k+1)|s|<|s|$, precluding any repeated label. For larger $h$, every nonstationary denominator $h/\gcd(h,\lambda t_i)$ exceeds $D^2$ because the full small-prime powers have been removed. The discarded fraction is at most $D(4/(1000D)+D^{-2})<1/2$. Stationary motion stays within the heavy interval's width of it. The neighboring-width comparison in [anchored-patterns](anchored-patterns.md) gives the claimed drift bound.

## Limits

Killing only periods up to $D^2$ by their least common multiple need not remove the full small-prime parts of longer periods. Without a floor below the least nonzero drift, cut crossing can leave a repeated label. The long alternative does not require a rotating coordinate.

## Tried on

- Yang–Mills (2026-12-27) · ARGUED · No direct use. A link angle path lacks the exact group homomorphism and discrete step lower bound. A choice of representatives alone cannot provide them.
- Van der Waerden growth (2026-12-27) · PROVED · Combined with balanced label tests, long blocks protect both bits and the remaining words have low-dimensional real parameters. ARGUED · Test extensions to other cyclic patterns first for the integer three-visit relation. Open.
