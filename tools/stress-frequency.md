---
name: Dimension reduction by a positive matrix of measures
does: Bound the Hausdorff dimension of comparison centers by forcing equality at independent centers in a second blow-up.
use_when: Weak limits retain scalar height, vector flux and matrix stress but no single-valued graph.
kind: rigidity
field: Geometric measure theory
status: proved
checked: Codex derived the quotient inequality, positivity argument and equality case. The fitted graph estimates were not checked in full.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/A-Codimension-One-Bound-for-the-Singular-Set-of-a-Stationary-Integral-Varifold-October-5-2026/varifold-singular-dimension.pdf §8, proposition on height and stress, following §7 on density centers
found: 2026-12-22
---

## Statement

**PROVED.** Let $\Omega\subset\mathbb R^m$ be open and connected, $m\ge1$. Let $\nu\ne0$ be nonnegative, $f$ vector-valued, $B$ symmetric matrix-valued and $a$ signed, all Radon measures. Assume
\[
 \begin{pmatrix}\nu&f^t\\ f&B\end{pmatrix}\succeq0,\quad
 \tau=\operatorname{tr}B,\quad \nabla\nu=2f,\quad \operatorname{div}f=\tau,\quad
 \int\operatorname{div}X\,da=\int DX:dB
\]
distributionally for compactly supported smooth $X$, with $2a\le\tau$ and $|a|\le C_K\tau$ locally on each compact $K$. Fix an integer $p\ge4$. At center $x$, radius $r$, use $z=y-x$, $u=(1-|z|^2/r^2)_+$, $\phi=r^{-m}u^p$, $\psi=2pr^{-m}u^{p-1}$. If on a Borel set $Z\subset\Omega$ every center satisfies
\[
 2A=2r^2\int\phi\,da\ \ge H=\int\psi\,d\nu
\]
at all sufficiently small radii (threshold may depend on the center), then $\dim_H Z\le m-1$.

## Why it works

**PROVED, algebra CHECKED.** Put $D=r^2\int\phi\,d\tau$, $R=\int\psi\,z^t dB\, z$. Testing with $z\phi$ and using $\nabla\phi=-z\psi/r^2$ yields in log radius
\[
 \dot A=2A-D+R,\quad D=\int\psi z\cdot df,\quad \dot H=2D,\quad D^2\le RH.
\]
Where $H>0$, set $P=A/H,n=D/H,q=R/H$. Then
$\dot P=(q-n^2)+(n-1)(n-2P)$.
Height cannot start at a positive radius $r_0$. At such a first contact $A$ starts at zero by the distributional hypotheses. Integrate $(A/r^2)^{\cdot}\ge-H/(4r^2)$ to bound $P$ below. It is bounded above inward since $\dot P\ge0$ for $P\ge1$. Hence $\dot P\ge n^2/2-C$, so $2n=(\log H)^{\cdot}$ is integrable on that finite interval, a contradiction.

On $Z$, $n\ge2P\ge1$. If its dimension exceeds $m-1$, restrict to a compact subset of positive finite $s$-measure for some $s>m-1$, with uniform upper $s$-growth and uniform convergence of $P$ to a continuous limit (CITED density and Egorov theorems). Rescale about a positive upper-density point along density radii, push forward $(\nu,rf,r^2B,r^2a)$ and divide by $r^mH$. The inequality $\dot P\ge q/2-C$ controls $\int q$ on fixed ratio annuli, giving height doubling and a bounded $n$ on an intermediate radius. These bound the normalized masses on compact sets.

The limiting centers span the space by the growth bound. At each and at zero the limiting frequency is the same constant $P_0$. Equality forces $n=2P_0$ and $q=n^2$, also at $2P_0=1$. The positive block annihilates $(-n,y-x)$ since its integrated quadratic form is zero. Subtract the first-row identities at zero and at a spanning set of centers. This gives $f=0$, hence $n\nu=0$, contradicting unit height.

## Limits

**CHECKED.** The threshold matters. With constant positive $\nu$ density and $f=B=a=0$, the differential relations alone hold everywhere. Also a dimension bound on exceptional centers supplies no quantitative Minkowski estimate.

## Tried on

- **ARGUED · Yang–Mills (2026-12-22), no direct use.** One would need a positive joint height and stress measure after renormalization and a lower comparison at many bad centers. A spatially constant defect cannot pass that lower comparison with zero stress. No implication from exceptional-set dimension to a trace bound is available.
