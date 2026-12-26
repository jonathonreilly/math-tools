---
name: Mellin diagonalization of a squared wall propagator
does: Reduce a radial Bessel overlap to a logarithmic ratio kernel and compute its Mellin multiplier.
use_when: A half-line response contains two copies of a Green function with the same radial frequency.
kind: algebraic
field: Boundary field theory
status: proved
checked: Reader derived both identities independently by a positive series and a Mellin integral
source: https://arxiv.org/pdf/2612.40847 §4.2, equations (4.36)–(4.44), PDF pp. 19–20
found: 2026-12-26
---

## Statement

PROVED in the paper's linearized calculation, CHECKED here for the kernel alone. For $x,y>0$, $x\ne y$, $m=\min(x,y)$ and $M=\max(x,y)$,
$$K(x,y)=\frac{xy}{2\pi}\int_0^\infty q I_0(qm)^2 K_0(qM)^2\,dq
=\frac1{4\pi}\operatorname{arctanh}(m/M).$$
Here $I_0,K_0$ are modified Bessel functions. At equality the singularity is locally integrable. For $-2<\Re z<0$,
$$\int_0^\infty K(x,y)y^z\,dy=
-\frac{\cot(\pi z/2)}{8(1+z)}\,x^{1+z},$$
with value $\pi/16$ at $z=-1$. Thus invert on a power superposition by shifting the exponent by one and dividing by this multiplier where Mellin inversion and interchange are justified.

## Why it works

CHECKED. Scale $qM=t$, $m/M=r$. The coefficient of $u^{2j}$ in $I_0(u)^2$ is $(2j)!/[4^j(j!)^4]$. Also
$$\int_0^\infty t^{2j+1}K_0(t)^2dt=2^{2j-1}(j!)^4/(2j+1)!.$$
Indeed insert the CITED integral $K_0(t)=\frac12\int_0^\infty e^{-v-t^2/(4v)}dv/v$ twice, integrate $t$ and use the sum and fraction of the two $v$ variables for gamma and beta integrals. Positivity permits summation, giving $\sum_{j\ge0}r^{2j+1}/[4\pi(2j+1)]$. For the second identity split at $y=x$, invert the upper half and sum
$$\frac1{2\pi}\sum_{j\ge0}\frac1{(2j+1)^2-(z+1)^2}$$
by the partial fractions of tangent. Endpoint convergence gives the strip above.

## Limits

The inverse grows along vertical lines. The paper replaces a thermal sum and linearizes a self-consistent potential. Its displacement coefficient differs from the Ward prediction (4.47)–(4.49). I did not validate the full thermal equation or the contour assumptions in §2.

## Tried on

- Yang–Mills (2026-12-26), ARGUED. No direct use. This scalar half-line linearization already misses a known amplitude. It has no nonabelian input.
