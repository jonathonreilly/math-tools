---
name: Resolvent expansion by local cell overlap
does: Replace a divergent modewise expansion for a discontinuous field by a finite bulk, wall and corner formula.
use_when: A massive convolution kernel decays before crossing the next cell and the field is piecewise constant.
kind: multiscale
field: Fourier analysis of lattice regulators
status: proved
checked: CHECKED all three kernel moments independently by heat kernel integration, and the wall and corner coefficients by overlap. Regulator formula is cited.
source: https://hexagonmath.org/2612.09674v1 §6, Termination, and §9 on scope
found: 2026-12-29
---

## Statement

PROVED. On the unit two-torus let $F$ be a real zero-mean function constant on axis-aligned cells of side $h=1/N$. Write $A(r)=\int F(x)F(x+r)\,dx$, $J=\sum_{\rm walls}\int[F]^2\,dl$ counting each interface once, and
$$E=h^{-2}\left((A(h,h)+A(h,-h))/2-A(h,0)-A(0,h)+A(0,0)\right).$$
For $M>0$ define $I(M)=\int_0^1\langle F,(-\Delta+M^2/(u(1-u)))^{-1}F\rangle du$. As $Mh\to\infty$ for fixed grid and field,
$$I(M)=\frac{\int F^2}{6M^2}-\frac{3\pi J}{256M^3}+\frac{2E}{15\pi M^4}
+O(\operatorname{poly}(Mh)e^{-2Mh}).$$
CITED. In the paper's quadratic regulator problem the correction is $4\pi^2g I(M)$ after removing the fermion cutoff.

## Why it works

On each quadrant up to one cell the overlap is bilinear in $|r_1|,|r_2|$. Its linear terms are $-J_i|r_i|/2$ with directional wall energies $J_i$. Reflection averaging gives mixed coefficient $E$. Integrate its extension against the whole-plane massive kernel of mass $\mu=M/\sqrt{u(1-u)}$, using periodic extension of $F$. Outside the one-cell square the kernel tail is exponentially small since $\mu\ge2M$.

CHECKED by a separate route. Mix the planar heat kernel at time $t$ with weight $e^{-\mu^2 t}dt$. The two coordinates are independent of variance $2t$, so the moments of $1,|r_1|,|r_1r_2|$ before mixing are $1,2\sqrt{t/\pi},4t/\pi$. After mixing they are $\mu^{-2},\mu^{-3},4/(\pi\mu^4)$. Integrating the powers of $u(1-u)$ supplies $1/6,3\pi/128,1/30$.

## Limits

The remainder is exponentially small in $Mh$, with no uniform relative statement when jumps grow or $Mh$ stays bounded. The $M^{-3}$ term invalidates fits with only even powers. Smooth ramps need a different analysis.

## Tried on

- Yang–Mills (2026-12-29) · ARGUED. A massive auxiliary field could allow exact cancellation of local terms in a volume comparison only with matched local data. At fixed physical regulator mass $Mh\to0$ under refinement, killing this use. Taking $M$ large enough to remove the remainder does not produce a physical mass.
