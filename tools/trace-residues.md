---
name: Solving simultaneous determinant conditions by a trace quotient
does: Turns simple poles into prescribed local wedge products using one constant binary quadratic form.
use_when: Direct choices of regular parts are coupled by a global pencil and residue pairing.
kind: construction
field: Algebraic curves and deformation theory
status: proved
checked: Codex checked the local trace, adjunction scalar, full jet comparison and sign of the determinant constraint.
source: https://github.com/openai/math/blob/25d68c071b/preprints/A-singular-normal-affine-surface-with-free-tangent-sheaf-September-23-2026/paper.pdf §2 six vectors and curve data, §3 trace pairing, full principal parts and residue data
found: 2026-12-26
---

## Statement

**PROVED.** Let $C$ be smooth connected complex projective with a degree-four pencil $f:C\to\mathbb P^1$, $H=f^*\mathcal O(1)$, basis $u=(u_1,u_2)$, and reduced divisor $Z$ of six unramified points. Write $\xi$ for its defining section, $L=H+Z$ in additive notation, $4L=K_C$ with fixed isomorphism, $\theta=2L$, $\Lambda=\theta+H$. Require
\[
 h^0(3H)=4,\qquad h^0(H+2Z)=2,\qquad
 H^0(\theta)=\xi^2 H^0(2H),\quad h^0(\theta)=3 .
\]
Choose $u_1$ vanishing on an unramified fibre disjoint from $Z$. On $W=H^0(\Lambda)/\xi^2H^0(3H)$ use the nondegenerate pairing $\operatorname{Tr}_f(TT'/\eta)$, $\eta=u_1du_2-u_2du_1$. Write the dual pairing as a dot.

At $q_j\in Z$ choose coordinate $z$ centered there, frame $\ell$ with $\ell^4=dz$, and $H$-frame $b=\ell/(\xi/z)$. Write $l_j$ for coefficient evaluation in $\ell^2 b$. Suppose nonzero $c_j$ give $v_j=c_j l_j$, $V=\sum v_j$, $v_j^2+v_j\cdot V=1$. Set $r=\xi u=zu$ in these frames, $R_j=c_j u$. There exists a pair $P$ of meromorphic $\theta$-sections with only the simple pole parts $R_j(0)/z$. For **every** such pair, $p_j=P-(c_j/z)r'$ is regular and
\[
 p_j(0)\wedge R_j(0)=1,\quad R_j(0)\wedge R'_j(0)=v_j^2,\qquad
 \sum_j(v_j^2-1)=-V^2 .
\]

## Why it works

**CHECKED.** In a ramified chart $x=w^e$, trace against $1/(e w^{e-1})$ on powers $0,\ldots,e-1$ is anti-diagonal with entries one. Thus $f_*\Lambda$ is self-dual. The two twisted section counts 3 and 2 force splitting $(3,0,0,-3)$. The positive line is the radical on sections. Its orthogonal quotient is constant of rank two. At an unramified point evaluation kills the positive line and has dual square $\eta/(dz\,b^2)$ since the trace sums the sheets. This gives the second wedge.

**CITED + CHECKED.** Serre duality allows all simple pole parts because every adjoint test in $H^0(\theta)$ vanishes at $Z$. Put $J=u\wedge P$, which is regular. The residues of $P_1 T/u_1$ at $Z$ sum to $V([T])$. Those at the zeros of $u_1$ sum to $\langle[J],[T]\rangle$. Thus $[J]$ represents $-V$. Locally $c_j J=R_j\wedge p_j+R_j\wedge R'_j$, forcing the first wedge and then the sum.

**PROVED construction of inputs.** In coordinates with quadratic form $xy$, let $h=\sqrt{90}$, $R^2=1+h^2/4$, $b_0=2h/R$. For each root $z$ of $z^3-b_0z^2+b_0\lambda z-\lambda=0$ take $(Rz-h/2,R/z-h/2)$ twice. Small generic nonzero $\lambda$ gives three distinct directions. Both root and reciprocal sums are $b_0$. Thus $V=(h,h)$ and $V^2=90$. The paper realizes these directions on an auxiliary elliptic curve, then transfers them by fourth-order contact. It identifies both spaces of realizable double poles as the annihilator of the **same adjoint jets** on $2Z$.

**CHECKED.** Locally if the curve equation has $k(0,z)=b(z)^4$ with $b$ simply vanishing and $K(z)=k_y(0,z)$ a unit, then $y=-b^4/K+O(z^8)$. The frame-square coefficient at zero is $-b'(0)^4/K(0)^2$ by normal-first residue. Matching double poles replaces a numerator $\pi$ by $(b/z)^2\pi/K\bmod z^2$ in the elliptic frame. Squaring the leading multiplier and dividing by the frame-square coefficient gives $-1$. Equality on three projective directions then fixes the binary form.

## Limits

I did not independently construct the global curves and compatible bundle identifications. Agreement only on leading coefficients fails to identify the annihilators. Ramification at a marked point loses the simple evaluation norm. See [determinant-jets](determinant-jets.md) for the use of the sum $-90$.

## Tried on

- Yang–Mills (2026-12-26) — **ARGUED, no use identified.** The trace quotient relies on a finite pencil with a two-dimensional constant quotient. A Wilson trace has no such identified quotient.
