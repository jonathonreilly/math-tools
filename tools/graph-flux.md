---
name: Redistributing the scalar-curvature divergence of a warped graph
does: Choose an axial trace and a flux variable that leave a coercive quadratic form with polynomial losses even near vertical graphs.
use_when: An exact curvature identity contains an uncontrolled divergence and a conformal correction must preserve both area and end flux.
kind: comparison
field: Geometric PDE
status: proved
checked: Codex checked the two flux components by hand and the cleared axial identity in work/Checks.lean, axialSquare.
source: OpenAI math [260.09 §4, scalar identity, weighted coercivity and penalty flux](https://github.com/openai/math/blob/25d68c071b/preprints/The-spacetime-Penrose-inequality-and-enclosing-area-September-27-2026/paper.pdf)
found: 2026-12-28
---

## Statement

**PROVED** Let $g,K$ be a smooth Riemannian metric and symmetric tensor in dimension $k+1\ge3$. Use $g$ for contractions. Put $\tau=\operatorname{tr}K,\ 2\mu=R_g+\tau^2-|K|^2,\ J=\operatorname{div}(K-\tau g)$. For smooth scalars $f,t$ and positive smooth $l(t)$ with $0\le p=(\log l)'\le N$, define
\[
 D=1+l^2|df|^2,\quad w=l\nabla f/\sqrt D,\quad a=|w|,\quad v=a^2,\quad d=1-v,\quad h=k+pv,\quad \chi=kd/h,\quad s=p+(k-1)/2 .
\]
Set $A_\lambda=I-(1-\lambda)e\otimes e$ with $e=w/a$ and arbitrary unit axis if $a=0$. Write $L=K+l\nabla^2f/\sqrt D$ in transverse and axial blocks $(T,M;M^t,j)$ and $dt=(y,x)$. Let $T^\circ$ be the transverse trace-free part. Define
\[
 F=\operatorname{tr}T+\chi j,\quad Z=t+\log D/(2k),\quad
 u=e^{(k-1)t}l\sqrt D,\quad V=u A_\chi(k\nabla Z+K^\sharp w).
\]
Then for $\hat g=e^{2t}(g+l^2df^2)$,
\[
 e^{2t}R_{\hat g}/2=\mu+J(w)+w(F)-F\tau-u^{-1}\operatorname{div}V+\mathcal T,
\]
\[
\begin{aligned}
\mathcal T={}&|T^\circ|^2/2+|M+say|^2+
 (ks-(k-1)^2v/4)|y|^2\\
 &+ksd(x+aj/h)^2+\frac{k+1}{2k}(F-\chi j/(k+1))^2\\
 &+\frac{kd[k(k+2)+v]}{2(k+1)h^2}j^2 .
\end{aligned}
\]
It controls $|T|^2+|M|^2+dj^2+F^2+|y|^2+dx^2$ with loss $C_k(1+N)^2$.

## Why it works

**PROVED** Compute the curvature of $-l^2(dz-df)^2+g+l^2df^2$ in the stationary and static coordinates. Conformally change the spatial metric and put the divergence over weight $u$. Move $Fw$ inside the flux before completing squares.

**CHECKED** With $Q=L+p(dt\otimes w+w\otimes dt)$ and $P_Q=Q-\operatorname{tr}(Q)g$, $P_Qw+kA_d\nabla t$ has components $aM+hy,-a\operatorname{tr}T+kdx$. Since $k\,dZ=h\,dt+(L-K)(w,\cdot)$, $V/u$ has the same transverse part and axial part $\chi aj+kdx$. The difference is exactly $Fw$. Clearing $2k(k+1)h^2$ in the axial square gives the Lean identity. This also explains why differentiating the trace alone loses a cutoff derivative.

## Limits

**PROVED** For the penalized application choose $F=\eta f$, so $w(F)=\eta a|df|\ge0$. Near the lower barrier $l\asymp\ell=e^{-N\epsilon}$ at fixed $\epsilon>0$. A negative source linear in $|df|$ with weight $\ell^2$ can be absorbed against $\eta\ell^2|df|^2$, costing a polynomial times $\ell^2/\eta$ for square-integrable coefficients. Height differentiation costs $\eta/\ell$. Taking $\eta=\ell^{3/2}$ balances the two. This requires the paper's support and integrability bounds. The identity alone supplies neither existence nor uniform ellipticity as $d\to0$. I did not replay the geometric curvature derivation or continuation proof.

## Tried on

- **ARGUED** Yang–Mills (2026-12-28) — Try an exact Haar divergence correction before bounding a signed seam error. Pair the putative divergence with constants at each fixed exterior. A surviving conditional mean requires a separately priced term. The test in coverage rejects dropping such a mean. The weighted spherical calculation in [cross-cut](cross-cut.md) retains the conditional remainder and works at a weakened cut. Its use at full strength is open.
- **ARGUED** Penrose comparisons with additional matter (2026-12-28) — Check positivity after retaining each matter row in $\mu+J(w)$, as in 260.04. A negative axial coefficient near $v=1$ kills this route.
