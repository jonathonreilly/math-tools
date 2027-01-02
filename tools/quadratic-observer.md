---
name: Quadratic lift of a spherical flow and its integral
does: Encode a polynomial skew flow and an accumulated signal in a complete homogeneous quadratic ODE with controlled total length.
use_when: Degree reduction must control starts off the monomial graph as well as the simulated trajectories.
kind: construction
field: Polynomial dynamics
status: proved
checked: CHECKED by hand the conserved energy, exact copy, scaling and terminal comparison. The global defect and variation estimates were not independently verified.
source: https://hexagonmath.org/2612.09705v1 §§7–12, Quadratic transfer and Comparison on a variable clock
found: 2026-12-29
---

## Statement

PROVED. On the unit sphere of $\mathbb R^N$ let $f(v)=A(v)v$, with $A$ skew, and let $S$ be scalar. All entries of $A,S$ are homogeneous polynomials of one degree $m\ge2$, with a common coefficient bound. Write $B_g$ for the supremum over starts of $\int_{\mathbb R}|g(v(t))|dt$ on $v'=f(v)$, $B_g^+$ for forward time, and $I=\sup_{v(0),T\ge0}|\int_0^T S(v(t))dt|$.

There is a complete quadratic homogeneous field on $(Z,q)$, affine over the rationals in those coefficients, preserving $|Z|$. From unit starts let $M$ be the supremum of forward norm, $L_+,L$ the suprema of forward and entire arc length. With positive constants depending only on the input bounds, $N,m$,
$$c_* I\le M\le1+C(1+B_S),\qquad
c_*\max(B_f^+,B_S^+)\le L_+\le L\le C(1+B_f+B_S).$$
Individual finiteness of both entire integrals suffices for individual rectifiability.

## Why it works

Use $Y_1=x$, $Y_j,d_j\in(\mathbb R^N)^{\otimes j}$ for $2\le j\le m$, and scalars $h,c,D$ as base $Z$. Linearize $A,S$ on pure powers as $\mathcal B,\ell$ with skew matrix values for $\mathcal B$. Put $B=\mathcal B(Y_m)$ and let $B_j$ sum its actions in the $j$ slots. All sums below start at 2. Define $\langle T,z\rangle=\sum_j\langle d_j,z\otimes Y_{j-1}\rangle$. For sufficiently small fixed rational $\epsilon>0$ use
$$\begin{aligned}
h'&=D^2+\sum_j|d_j|^2,& c'&=D(\epsilon h-c),\\
D'&=|x|^2+\sum_j|Y_j|^2+c^2-\epsilon hc-hD,&x'&=Bx-Dx-T,\\
Y_j'&=(B_j-D)Y_j+hd_j,&d_j'&=B_jd_j+x\otimes Y_{j-1}-h(Y_j+d_j),\\
q'&=h\ell(Y_m).
\end{aligned}$$
CHECKED. In the half-energy derivative, $T$ cancels the tensor forcing, the $hY_jd_j$ pair cancels, and $hh'$ cancels both quadratic damping terms. The terms proportional to $D$ cancel with $DD'$ and $cc'$. For $h=1,c=\epsilon/2,D=d_j=0,x=rv,Y_j=x^{\otimes j}$ choose $\sum_{j=1}^m r^{2j}=\epsilon^2/4$. The graph is invariant and both signal and flow run at speed $r^m$. Rescaling the start by $a$ scales distance by $a$ and replaces time by $at$.

PROVED. Monotonicity of $h$ limits excursions away from small defects. On the controlled intervals the moment errors decay. For a direction $u'=w f(u)+e$ with $0\le w\le W$, $|e|\le K e^{-\mu s}$, $\|D\phi_t\|\le e^{J|t|}$ and $\mu>JW$, put $\theta' = w$. CHECKED. Transport $u(t)$ back by $\phi_{\theta(s)-\theta(t)}$. The drift cancels and the remaining derivative costs at most $K e^{JW(t-s)-\mu t}$. Taking the terminal limit gives one exact orbit within $K e^{-\mu s}/(\mu-JW)$. The same clock multiplies the signal, allowing substitution even on arbitrarily long intervals.

## Limits

The base has $3+N+2\sum_{j=2}^m N^j$ coordinates. The small parameter is existential. Cancellation can make $I$ far smaller than $B_S$. Energy conservation alone gives no bound on variation.

## Tried on

- Yang–Mills (2026-12-29) · ARGUED. No direct use for the degree reduction. Backward comparison could control errors in a finite family of running couplings only if an inverse flow exists with growth below the defect decay. Test the discarded directions of a single blocking step for a kernel first. A many-to-one map fails that test. Untested for a reduced flow.
