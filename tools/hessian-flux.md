---
name: Eliminating a free Hessian in a stability inequality
does: Improve an integrated stability bound by optimizing a squared test and a second-order divergence together.
use_when: A first-order flux has incompatible signs at two ends, while the trace of a Hessian is known and its trace-free part is uncontrolled.
kind: bound
field: Geometric analysis
status: proved
checked: Codex derived the quadratic reduction. Lean checked the three encoded Bernstein sign tests. Geometry and conversion to arrays are outside Lean.
source: [A uniform area gap for incompressible surfaces in hyperbolic three-manifolds](https://github.com/sxhhliu/K3-Topology-Results/blob/22c26b59e80a523c1d779a54f11fe19fc164c2e0/3.12/uniform-area-gap.pdf) · §2 equations (4)–(9), Lemma 2.1 pp. 3–5 and §3 Lemmas 3.1–3.2 pp. 5–7
found: 2026-12-29
---

## Statement

PROVED reduction. On a Riemannian surface use $\Delta=\mathrm{div}\nabla$. Let $s>0$ almost everywhere, $u=\log s$, $q=1+s^2$, $r=|\nabla u|$ and $T=\nabla^2 u+qg$. On the smooth locus of full measure assume
$$K=-q,\quad\Delta u=-2q,\qquad\mathrm{div}\,T=-(2s^2-K)\nabla u.$$
Suppose $r>0$ almost everywhere, $q$ is integrable and
$$Q(\phi)=\int (|\nabla\phi|^2+2(1-s^2)\phi^2)\ge0.$$
This must hold for the chosen test $\phi=\sqrt S$ by admissibility or cutoff approximation. Use smooth $S>0,f,h$ in $(u,r)$, $X=fT\nabla u+h\nabla u$. Require all integrals in the test to be finite and zero integrated divergence, or the cutoff version below. For $\delta>0$ put $g_0=rS_u-qS_r$, $g_1=S_r$ and
$$\begin{aligned}
 e_2&=2f+rf_r-g_1^2/(8S),\\
 e_1&=r^2f_u-qr f_r+rh_r-g_0g_1/(4S),\\
 e_0&=r^2[h_u-(2s^2-K)f]-q(rh_r+2h)+(1-s^2)(1-S)-\delta q-g_0^2/(8S).
\end{aligned}$$
If $e_2>0$ and $e_2e_0-e_1^2/4>0$ almost everywhere, then $\int(1-s^2)>\delta\int q$. The paper applies this at $\delta=10257/2000000$ to complete finite-area two-sided stable minimal surfaces without boundary in complete hyperbolic three-manifolds, with principal curvatures $\pm s$. With $\int q=2\pi|\chi|$ this gives area $>(1+\delta)\pi|\chi|$. Totally geodesic components satisfy the bound directly.

## Why it works

CHECKED. In the gradient frame the trace-free matrix has rows $(a,b),(b,-a)$, so $\nabla r=(a-q,b)$ and $\nabla S=(g_0+ag_1,bg_1)$. The product rule gives
$$(1-s^2)(1-S)-\delta q+\mathrm{div}\,X-|\nabla S|^2/(8S)
=e_2(a^2+b^2)+e_1 a+e_0.$$
Complete the square and integrate. Add $Q(\sqrt S)/2$ to recover exactly the target. For fixed jet the left side is concave in the test coefficients, since the only nonlinear cost is quadratic over positive linear. Optimize first, certify two minors afterwards. For cutoffs $0\le\eta\le1$ tending to one require vanishing $\int\nabla\eta\cdot X$, no flux through holes at singularities, integrability of the nondiffergence terms and convergence of the test in the form norm. Fatou then suffices.

PROVED choice. Put $L=1+s$, $t=s/L$, $w=1-t$, $v=r/(L+r)$, $z=1-v$. Use
$$f=t(cz+z^2F),\quad h=r^2 f+sLH,\quad B=b_0+tW,\quad S=B/w^2.$$
The $r^2 f$ term cancels the singular $-du\otimes du$ in $\nabla^2\log s$ after application to $\nabla u$. In units of $10^{-6}$ take $c=2088$, $b_0=862478$ and the following bidegree $(2,2)$ Bernstein control matrices in $(t,v)$ in order $F,H,W$.
$$\begin{pmatrix}118164&32537&3324\\-101940&-42450&-14303\\80893&36823&22389\end{pmatrix},
\quad\begin{pmatrix}21629&-20144&54\\-70559&-24231&3647\\104679&55469&41007\end{pmatrix},
\quad\begin{pmatrix}-1845060&-1971983&-1688218\\-1252527&-1142356&-1151109\\-612929&-715535&-703357\end{pmatrix}.$$
CHECKED [arithmetic receipt](../work/2026-12-26/b39/area-check.md). Sign tests use $B$, $8Be_2/(tz)$ and $8Bw^4z(e_2e_0-e_1^2/4)/t$. The kernel result starts from the encoded integer arrays.

## Limits

CHECKED first-order failure. With $f=0$ and $S,h$ depending only on $u$, large $r$ requires $h_u\ge S_u^2/(8S)$. Zero flux via $h(-\infty)=0$ gives $h(0)\ge0$, whereas $s=1$, $r\to0$ requires $h(0)\le-\delta/2$. The imported curvature estimates, finite-topology argument and global cutoffs were not independently proved here.

## Tried on

- Yang–Mills (2026-12-29) · ARGUED, open for a signed comparison of the two tori. First isolate a nonlocal residual before adding a weighted divergence. The [finite-volume test](../work/2026-12-26/b39/wilson.md) gives a local obstruction and an exact swap residual. A volume-sized remainder or an identity also saturated in U(1) kills the application. CHECKED [a further obstruction](flux-bandwidth.md) for corrections of low degree in even one link.
