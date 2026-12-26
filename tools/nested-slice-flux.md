---
name: Nested slice calibration with a fixed flux
does: Strengthen slice isoperimetry by converting a bottom-slice endpoint restriction into an integrated cubic gain.
use_when: Independent optimal slices cannot be nested as a strip turns into a corner complement.
kind: bound
field: Isoperimetry
status: proved
checked: Codex rederived convexity, bottom calibration, strip gain and the cubic integration. The reflection and stability reductions were not independently checked.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/The-Isoperimetric-Conjecture-for-the-Cubic-Flat-Three-Torus-September-24-2026/article.pdf §4 flux, §6 slice nesting, Appendix B for scalar minimization
found: 2026-12-22
---

## Statement

**PROVED.** Here is the period-two torus calculation expressed on the unit cube. Slice a coordinate down-set horizontally. Write $v(z)$ for the nonincreasing absolutely continuous slice area from $s=v(0)$ to $v(1)=0$, $V=\int_0^1 v\,dz=1/\pi$, $p(z)$ for relative perimeter. On almost every nonempty slice require $0<\alpha\le1$ along the relative boundary and
\[
 \int\alpha\,dl=hv,\qquad -v'=\int\sqrt{1-\alpha^2}\,dl/\alpha,\qquad
 A=\int_0^1\!\int dl/\alpha\,dz
\]
with constant $h>0$ and zero contributions from empty slices. Require a bottom complement at the far corner bounded by a monotone curve of length $hs$ joining the two sides. Regular slices are occupied corners with $p^2\ge\pi v$, opposite-corner complements with $p^2\ge\pi(1-v)$, or strips given by smooth decreasing graphs across either axis. All lie inside the bottom slice.

Set $\lambda=.98$, $D=\sqrt{48}/7$, $G(x)=(1-\lambda X^2)/\sqrt{1-X^2}$ with $X=\min(x,D)$, $\ell=G(D)=.28$. Let
\[
 p_*(v)=\min(\sqrt{\pi v},1,\sqrt{\pi(1-v)}),\quad
 h^2t^2=\pi(1-t),\quad 0<t<1,\qquad
 B(h)=\lambda h/\pi+\int_0^t G(hv/p_*(v))\,dv-1 .
\]
Then $s\ge t$, $A-1\ge B(h)+\ell(s-t)$. For $1.02\le h\le1.62$ one has the stronger bound
\[
 A-1\ge B(h)+\ell(s-t)+C_0\min\{.21,(P-Q\sqrt{s-t})_+\}^3,
\]
where $u=\min(1-1/\pi,.96/h)$, $P=u-1+2ht/\pi$, $Q=2\sqrt{\pi+2h^2t}/\pi$, $C_0=\min(.134h^3,.36)$.

## Why it works

**CHECKED.** Fix $J=G(hv/p)$. The function $(1-J\sqrt{1-x^2})/x-\lambda x$ is convex on $(0,1]$ because its second derivative times $x^3$ is $2-J(2-3x^2)/(1-x^2)^{3/2}\ge0$. Its value at the flux mean is nonnegative. Jensen and coarea therefore give $A\ge\lambda hV+\int_0^s G(hv/p)\,dv$ using slice area as parameter. Replacing $p$ by a lower bound is safe because $G$ is capped at its minimum.

For either bottom complement extent $L$, use coordinates from that corner. Pair the tangent with $(\eta/L,-\sqrt{1-\eta^2/L^2})$ to get $hs\ge(1-s)/L+\pi L/4$. This implies $s\ge t$ and bounds the smaller strip endpoint by $1-2ht/\pi+Q\sqrt{s-t}$. Write $\delta=\min(.21,(P-Q\sqrt{s-t})_+)$ and $v=u-\delta+\delta q$, $0\le q\le1$. For a strip the first moment $\int x|df|=v-f(1)\ge j=\delta q$. Pair $(dx,|df|)$ with $(\sqrt{1-k^2x^2},kx)$ for $k=2.5j$. Using $\sqrt{1-w}\ge1-w/2-w^2/5$ for $w\le.525^2$ gives $p\ge1+1.35j^2$.

**PROVED.** Both corner bounds and the strip bound imply $p^2\ge1+2.7\delta^2 H(q)$ with $H=\min(q^2,\pi(1-q)/(.21\cdot2.7))$. On this interval $p_*=1$, $hv\le.96$. The derivative $-dG(\sqrt r)/dr\ge.91\sqrt r$ there gives an improvement of order $\delta^2$ over width $\delta$. Specifically use $\int H>.2659$, $\int qH/\int H>.697$ and $1+2.7\delta^2 H<1.09$ in Jensen for $v^3$. The resulting coefficient exceeds $.574[h(u-.06363)]^3\ge C_0$.

## Limits

**CHECKED.** A nonzero additive constant in the flux changes the mean. The top being empty is important. A set of independently chosen slice shapes does not supply the smaller-endpoint constraint. The cubic gain is proved only in the specified range.

## Tried on

- **ARGUED · Yang–Mills (2026-12-22), no direct use.** Boundaries on different time slices need not be nested. Test any monotone rearrangement against the action of a single noncommuting plaquette before using it on a partition function.
- **ARGUED · Flat-torus isoperimetry in higher dimensions (2026-12-22), open extension.** Seek compatibility losses at a change of optimal cross-section topology. The planar endpoint calibration would need a higher-dimensional replacement.
