---
name: Planar oscillation under a moving weight
does: Control all finite weighted moments of a planar Sobolev function with logarithmic dependence on concentration and spread.
use_when: A density may vanish or spread over time and the only uniform derivative control is Dirichlet energy in two dimensions.
kind: bound
field: Compressible fluid equations
status: proved
checked: Codex checked the weighted factorization, exponent choice, scaling and recentering.
source: https://arxiv.org/pdf/2612.41129v1 Lemmas 2.3–2.4, pp. 7–9 and §3.5, (3.85)–(3.98) and p. 51
found: 2026-12-26
---

## Statement

PROVED. In $\mathbb R^2$ let $\langle x\rangle=(1+|x|^2)^{1/2}$, $h\ge0$, $\int h\le C_0$, $A=e+\int(h^2+\langle x\rangle^\eta h)<\infty$, $\eta>0$. If $f$ is locally Sobolev with $\nabla f\in L^2$, for $2\le s<\infty$,
\[
\|f-f_{B_1}\|_{L^s(h\,dx)}\le C(C_0,\eta)\sqrt{s+\log A}\,\|\nabla f\|_2
\]
with the unweighted unit ball mean. For $0\le\rho\le B$, $\int\rho=M>0$, $V=\int\langle x\rangle^\sigma\rho<\infty$, $\sigma>0$, replace the mean by $\int f\rho/M$ and $A$ by $A+V$, allowing dependence also on $B,M,\sigma$.

## Why it works

PROVED. The truncated kernel $1/|x|$ on radius two has norm $O(\sqrt p)$ in $L^{2p/(p+2)}$. Apply the line-segment estimate for the unit ball mean, then scale and compare means using exponent $2p$. This gives $\|f-f_{B_1}\|_{L^p(B_R)}\lesssim\sqrt p R^{3/p}\|\nabla f\|_2$ for $R\ge1$. Layer cake against $4R^{-5}dR$ gives the same estimate with weight $\langle x\rangle^{-4}$ and no radius.

CHECKED. For $r=2+4/\eta$ write $h=(h^2)^{1/r}(\langle x\rangle^\eta h)^{1-2/r}\langle x\rangle^{-4/r}$. Hölder and the preceding estimate at $pr$ cost at most $C A^{1/p}\sqrt p$ at exponent $p$. Descend to $s$ using the mass bound. Take $p=s+\log A$, so $A^{1/p}\le e$. Apply the first assertion at $s=2$ to $\rho/M$ to change the mean. For a spreading density use $\ell^2\rho(\ell y)$ and $f(\ell y)$ before estimating. The gradient norm is unchanged.

## Limits

No endpoint at infinity. Constants deteriorate with loss of the moment or $L^2$ control. In the application the dilation is $\ell(t)=\sqrt{1+t/\nu}$ for bulk parameter $\nu$. The velocity correction is $u-(R\theta_\infty/\nu)\nabla\Delta^{-1}\rho$, where $R$ is the gas constant and $\theta_\infty$ the reference temperature. In two dimensions the convolution kernel $x/(2\pi |x|^2)$ is odd, so this correction preserves the $\rho$-weighted mean by exchanging $x,y$ in the double integral. For bounded integrable $\rho$ absolute convergence follows by splitting at radius one. The full long-time bootstrap and limiting compactness were not checked.

## Tried on

- Yang–Mills mass gap (2026-12-26) — ARGUED, no direct use seen. A two-dimensional sheet estimate would require independent control of the other directions. In four dimensions a fixed-height bump at radius r has gradient norm of order r and weighted fourth norm of order r for smooth positive weight. Raising the moment above four breaks the proposed analogue by scaling.
