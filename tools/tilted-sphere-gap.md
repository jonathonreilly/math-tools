---
name: Isolate the bad modes of a tilted three-sphere
does: Bound a weighted spherical spectral gap from below and confine the negative part of a mixed energy to two angular sectors at bounded field.
use_when: A positivity argument uses a hole in the Haar spectrum and a linear tilt moves eigenvalues into it.
kind: decay-and-gaps
field: Elliptic regularity and harmonic analysis
status: claimed
checked: Codex derived the weighted estimates and a counterexample by hand. Lean checked integer polynomials and moment sums in ../work/Angular.lean.
source: https://arxiv.org/pdf/2612.41220v1, pp. 25–28, (5.1)–(5.2) for the Haar form only. Weighted claims derived here.
found: 2026-12-26
---

## Statement

CHECKED by hand. On the round unit \(S^3\) let \(t=x_0\), \(\sigma\) be Haar probability, \(d\mu_\lambda=e^{\lambda t}d\sigma/Z_\lambda\), \(\lambda\ge0\). Use \(d_\lambda g=\operatorname{div}g+\lambda\nabla t\cdot g\) and \(L_\lambda=-d_\lambda\nabla\). The first positive eigenvalue satisfies
\[
 \rho_1(\lambda)\ge\max\{3,\ 5/4+\sqrt{35}\lambda/8\}.
\]
For smooth real \(f\), smooth tangent \(g\), \(0\le\kappa\le1\), set
\[
 a=12+35\kappa/12,\quad b=5+\kappa/4,\quad c=2-3\kappa/8,\qquad
 P=|\nabla f|^2+(d_\lambda g)^2+a f^2+2b f\,d_\lambda g+c|g|^2.
\]
Then \(\int P\,d\mu_\lambda\ge0\) for \(\lambda=0\) or \(\lambda\ge L_*:=54/\sqrt{35}\). At \(\lambda=4\) the sign fails even on radial data for every such \(\kappa\).

More precisely write \(x=(\cos\theta,\sin\theta\,\omega)\), \(\omega\in S^2\), and project \(f-\int f\,d\mu_\lambda\) in \(\omega\) onto degrees zero and one, obtaining \(f_0,f_1\). With \(\delta=[(b-\sqrt c)^2-a]_+\), all norms in \(L^2(\mu_\lambda)\),
\[
 \int P\,d\mu_\lambda\ge-\delta
 \left(\mathbf1_{0<\lambda<6}\|f_0\|^2+
 \mathbf1_{0<\lambda<L_*}\|f_1\|^2\right).
\]

## Why it works

CHECKED. Multiplication by \(m=\sin\theta\,e^{\lambda\cos\theta/2}\) changes the radial Hilbert space to ordinary \(d\theta\), up to a constant. Set \(A=\partial_\theta-\cot\theta+(\lambda/2)\sin\theta\), so \(A(mu)=mu'\). In angular degree \(\ell\) the new operator is \(A^*A+\ell(\ell+1)\csc^2\theta\). For \(\ell=1\) this is \(H_3\). In degree zero send each eigenfunction of positive eigenvalue through \(A\). Its image is nonzero and solves the partner equation \(AA^*=H_1\), at the same eigenvalue. Here
\[
 H_s=-\partial_\theta^2+2\csc^2\theta-1+
 \tfrac14\lambda^2\sin^2\theta-\tfrac{s\lambda}2\cos\theta .
\]
Both the transformed nonradial modes and radial images vanish at least quadratically at both poles by smoothness. This removes the boundary terms. CITED standard compact elliptic spectral theorem and spherical harmonics on \(S^2,S^3\).

Use \(B=\partial_\theta-u\cot\theta+v\lambda\sin\theta\), \((2u+1)v=s/2\). Expansion gives
\[
 H_s=B^*B+[2-u(u-1)]\csc^2\theta+u^2-1+
 (1/4-v^2)\lambda^2\sin^2\theta .
\]
Use \(u=2\) for the floor 3. With \(u=3/2\), the last two variable terms are bounded below in sum by
\(5/(4\sin^2\theta)+7\lambda^2\sin^2\theta/64\ge\sqrt{35}\lambda/8\).
Higher degrees only increase the potential. For a separate estimate in degree \(\ell\ge2\), replace 2 in the square bracket by \(\ell(\ell+1)\), take \(s=3,u=\ell+1\), and get \(\ell(\ell+2)\ge8\). For \(H_1\), \(u=1\) gives \(2\csc^2\theta+(2/9)\lambda^2\sin^2\theta\ge4\lambda/3\).

Pair a normalized positive eigenmode of eigenvalue \(\rho\) with its gradient divided by \(\sqrt\rho\). The matrix has diagonal \(\rho+a,\rho+c\) and off-diagonal \(-b\sqrt\rho\). Gradients from different eigenmodes are orthogonal, and the orthogonal remainder of \(g\) has weighted divergence zero. At \(\kappa=0\) the determinant is \((\rho-3)(\rho-8)\). At one it gains \((23-2\rho)/96\). For \(\rho\ge8\) the latter determinant times 96 is \(96(\rho-8)^2+478(\rho-8)+7\). Both endpoints work at 3 too. Convexity of the positive matrix cone covers the whole interval. At zero tilt the positive eigenvalues are \(j(j+2)\). Constants cost \(a\) per squared unit.

On each remaining sector complete the two squares under the integral,
\[
 \int P\,d\mu_\lambda
 =\int\left[(d_\lambda g+(b-\sqrt c)f)^2+
 |\nabla f-\sqrt c\,g|^2+
 (a-(b-\sqrt c)^2)f^2\right]d\mu_\lambda .
\]
Weighted integration by parts gives the cross term. Applying this only to the remaining modes proves the stated loss bound. At \(\kappa=0\) the cost per unit is \(15-10\sqrt2\).

## Limits

CHECKED counterexample. At \(\lambda=4\) take \(p=-2+t+3t^2+2t^3,\ f=e^{-2t}p,\ g=2\nabla f/3\). Then \(L_4 f=e^{-2t}q\) with
\[
 q=-(1-t^2)p''+3tp'+(4-6t-4t^2)p=-14+7t+38t^2+16t^3-24t^4-8t^5 .
\]
The tilt cancels in quadratic integrals. Haar moments satisfy \(M_0=1,\ M_{2j}/M_{2j-2}=(2j-1)/(2j+2)\) by parts against \(\sqrt{1-t^2}\), odd moments zero. Thus
\[
 (U,V,W)=\int(p^2,pq,q^2)d\sigma=(51/16,157/8,989/8).
\]
An independent expression for \(V\) is \(\int(1-t^2)(p'-2p)^2d\sigma\). Both give
\[
 Z_4\int P\,d\mu_4=(108U-43V+4W)/9+\kappa(35U-6V)/12
 =-41/72-33\kappa/64.
\]
Keeping ordinary divergence under the tilted measure also fails. For \(\kappa=0,f=t,g=\nabla t\) the integrand is \(3-12t^2\). Every positive tilt raises the second moment strictly above \(1/4\), by the positive covariance of \(t^2\) and \(\cosh(\lambda t)\).

CHECKED [Lean certificate](../work/2026-12-25/b15/Angular.lean) for integer polynomial expansions, the two routes to \(V\), moment arithmetic scaled by 512, and determinant and square identities over integers. The spectral argument, real inequalities and moment recurrence are hand derivations. The [source tool](spherical-null-modes.md) concerns unweighted volume.

## Tried on

- SU(2) Wilson theory (2026-12-26) CHECKED. Fix all other links on a periodic four-dimensional box of sides at least three. The six three-link staples have quaternion sum \(S\), giving the rotated tilt \(\lambda=\beta|S|\). A uniform sign test fails. For \(\beta\ge2/3\) set the transverse links to identity and use the six distinct displaced parallel links to realize three conjugate pairs with scalar part \(2/(3\beta)\), accounting for orientation. This realizes \(\lambda=4\). Strict negativity persists on an open set of positive probability at every such finite coupling. The restricted bound works with a loss on weak fields. See [coverage](../coverage/2026-12-25.md) for a probability bound. Open step — controlling the exceptional cost after many links and converting the energy to a time-transfer estimate.
- U(1) comparison (2026-12-26) CHECKED. The unperturbed form with these same coefficients already fails on the unit circle at frequency two, since \(4\in(3,8)\). This tests the angular mechanism only.
