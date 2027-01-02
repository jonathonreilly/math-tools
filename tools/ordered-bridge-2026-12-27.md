---
name: A linear diameter deficit from ordered partial sums
does: Control a weighted sequence of pair distances by the failure of the diameter to span a full sphere.
use_when: An order is arbitrary but the points are centered on a sphere and squared distances satisfy the triangle inequality.
kind: rigidity
field: Resistance geometry
status: proved
checked: Codex · integrated the deficit and checked the two unequal half-interval constants
source: https://hexagonmath.org/2612.09399v1 §4, integrating ordered partial sums and the resistance triangle inequality
found: 2026-12-29
---

## Statement

PROVED · Take a finite ordered list of real Hilbert vectors $y_j$ of common norm $r>0$, positive weights $b_j$ summing to one, and $\sum b_j y_j=0$. Let $s_j=\sum_{l\le j}b_l$, $R_{jl}=\|y_j-y_l\|^2$, $D=\max R_{jl}$. Suppose the squared distances $R$ satisfy the triangle inequality. Then for every order,
$$I=\sum_{j\ge2}\frac{b_j\sum_{l<j}b_l R_{jl}}{2s_js_{j-1}}\ge r^2+(r^2-D/4)/36.$$

## Why it works

CHECKED · Set $u=y_j$ on the $j$th consecutive interval of length $b_j$, $M(x)=\int_0^x u$. On each interval $xr^2-\langle u,M\rangle$ is half the weighted distance sum to earlier points. Integrate after dividing by $x^2$, then integrate by parts to get
$$I-r^2=\int_0^1\frac{r^2\min(x,1-x)^2-\|M(x)\|^2}{x^3}\,dx.$$
The integrand is nonnegative since $M$ vanishes at both ends. Split this integral into $J_-,J_+$ at $h=1/2$. On each half start at its outside endpoint, writing the velocities as $v(t)$. Let $B=\int_{[0,h]^2}(h-\max(s,t))\|v(s)-v(t)\|^2\,ds\,dt$. The numerator is half the integrated pair distance on a prefix. Thus $J_-\ge4B_-$ and $J_+\ge B_+/2$.

Average over $0<s<1/4$ to choose $z=v(s)$ with $\int_0^h(h-t)\|v(t)-z\|^2dt\le8B$. The squared-distance triangle gives $\langle x-z,y-z\rangle\le\min(\|x-z\|^2,\|y-z\|^2)$. Integrate over ordered pairs to get $\|\int_0^h(v-z)\|^2\le16B$. Therefore $r^2-D/4\le\|(z_-+z_+)/2\|^2\le(2\sqrt{J_-}+\sqrt{32J_+})^2\le36(I-r^2)$.

## Limits

Ordinary Hilbert distance satisfying the triangle inequality is insufficient for the last step. The integral identity alone needs no squared triangle. I did not verify the full inverse theorem turning near equality into dynamics.

## Tried on

- ARGUED · Yang–Mills (2026-12-29) No direct application. Check the squared triangle on three proposed boundary vectors before trying an order argument. A negative angle inner product at any vertex violates it. Untested.
