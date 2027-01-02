---
name: Five matching averages on antisymmetric pairs
does: Control a fourth trace on the exterior square using norms and second traces after five different compressions.
use_when: A transfer kernel lives on a product of SU(2) groups and different averages can remove different slow modes.
kind: decay-and-gaps
field: Compact groups and positive transfer operators
status: conditional
checked: CHECKED by hand for the operator comparison and model, Lean kernel for the paths, scalar implications and rational example
source: Derived here from ideas in https://arxiv.org/pdf/2612.35684v1 Appendix B p. 7 and https://arxiv.org/pdf/2612.35727v1 Eq. A4 p. 12
found: 2026-12-26
---

## Statement

CHECKED by hand. This is a new application of [overlaying matchings](bell-matchings.md) and [a frame bound inside a trace](frame-entropy.md). Neither source states this comparison. Its application to a prescribed transfer kernel is conditional.

Let \(L=SU(2)^\ell,\ \ell\ge1,\ X=L^5,\ H=L^2(X)\) with product Haar probability. Identify \(\wedge^2 H\) with antisymmetric functions of \(x,y\in X\). Label the five slots by \(\mathbb Z/5\). For each \(r\), form the three orbits of \(i\mapsto 2r-i\), a singleton and two pairs. For each orbit draw an independent Haar \((a,b)\in L\times L\). Replace each slot \(u\) in that orbit by \(aub^{-1}\), using **the same** rotation on both copies. Let \(P_r\) average the pullbacks and \(Q_r=I-P_r\).

For a nonzero positive semidefinite Hilbert–Schmidt operator \(K\) on \(H\), write
\[
 A=(K\otimes K)|_{\wedge^2 H},\quad C_r=Q_r A Q_r,\quad
 b_r\ge\|C_r\|,\quad B_r=\operatorname{Tr} C_r^2,\quad B=\sum_r b_r^2 B_r .
\]
With \(S=(\operatorname{Tr}K^4)^2,\ V=\operatorname{Tr}K^8,\ N=\operatorname{Tr}A^4=(S-V)/2\), one has
\[
 256N\le125\sum_r\operatorname{Tr} C_r^4\le125 B,\qquad
 187625\,B\le128\,S\quad\Longrightarrow\quad\log(S/V)\le 1/1500.
\]
The identity for \(N\) counts each unordered pair of distinct eigenvector indices once. No commutation between \(K\) and rotations is required.

## Why it works

**A tree makes two averages exact.** Each \(P_r\) is an orthogonal projection by Haar invariance. For \(r\ne s\), draw six vertices, the three orbits on each side. Every slot gives an edge between the two orbits containing it. Starting at the singleton \(r\) and alternating the \(s,r\) involutions visits the slots \(r,r+2d,r-2d,r+4d,r-4d=s\) for \(d=s-r\). The incidence graph is connected with five edges and hence a tree.

In a composition of the two averages each edge receives the product of its independent Haar vertex labels, with the order fixed by the two layers. Integrate a leaf label first. Its edge label is Haar conditional on all remaining vertex labels. Repeat, obtaining **independent** two-sided rotations at all five slots.

In one \(SU(2)\) coordinate, \(u^{-1}v\) is conjugate to its inverse by interchanging eigenlines with determinant one. Take \(b(u^{-1}v)b^{-1}=v^{-1}u\) and \(a=vbu^{-1}\). This sends \(u\) to \(v\) and \(v\) to \(u\). The independent average is therefore unchanged on swapping the arguments and vanishes on antisymmetric functions. First use continuous functions, then density. Thus \(P_rP_s=0\) on this space and \(\sum Q_r\ge4I\).

**Trace comparison.** Put \(D_r=A^{1/2}Q_r A^{1/2}\). Its nonzero eigenvalues agree with those of \(C_r\) by reversing the two factors \(A^{1/2}Q_r\) and its adjoint. For a unit eigenvector \(v\) of \(A\) of eigenvalue \(a\), \(x_r=\langle v,D_r v\rangle\) satisfy \(\sum x_r\ge4a\). The identity
\[
 625x^4+768a^4-1280a^3x=(5x-4a)^2((5x+4a)^2+32a^2)
\]
gives \(256a^4\le125\sum x_r^4\). CITED spectral Jensen gives \(x_r^4\le\langle v,D_r^4v\rangle\). Sum over an eigenbasis and bound each fourth trace by \(b_r^2 B_r\). The stated test gives \(3002N\le S\), whence \(1500S\le1501V\). Use \(\log(1+t)\le t\).

**How to estimate the inputs.** Extend \(A\) by zero on symmetric functions. Its kernel is
\[
 \tfrac12[K(x,z)K(y,w)-K(x,w)K(y,z)].
\]
Apply the complementary averages in the two pairs of arguments before taking absolute values. The squared integral of this compressed kernel is \(B_r\). A positive weight \(g\) with \(\int|C_r(s,t)|g(t)\,dt\le b_r g(s)\) a.e. suffices by the Schur test and self-adjointness. A unit trial vector gives \(S\ge\langle u,Ku\rangle^8\).

## Limits

CHECKED. Replacing \(SU(2)\) by \(U(1)\) leaves a relative angle fixed. The sine of a single relative angle is antisymmetric and in every range of \(P_r\), so the lower frame bound fails. Even for \(SU(2)\) any one projection can retain an excitation, as in the example below. The comparison costs \(125/256\) times the sum of five estimates. Accurate cancellation in the kernels may be essential. This is sufficient only.

## Tried on

- **Finite-rank separation (2026-12-26) — CHECKED, worked.** For \(\ell=1\), use \(f_{r,d}(x)=\chi_d(x_{r-1}x_{r+1}^{-1})\), with the dimension-\(d\) character of \(SU(2)\), \(2\le d\le129\). These are orthonormal and centered by CITED character orthogonality and integrating a private slot for different pairs. On \(1\wedge H_0,\ H_0=1^\perp\), \(P_i\) keeps \(1\wedge f_{r,d}\) for \(i=r\) by conjugation invariance and kills it otherwise by independent rotations. Use normalized wedges.

  Give \(K\) eigenvalue 1 on constants, \(\sqrt{x}\) on \(F=(f_{0,2}+f_{1,2})/\sqrt2\), and \(\sqrt y\) on each of \(G_d=(f_{2,d}+f_{3,d}+f_{4,d})/\sqrt3\), zero elsewhere. Take \(x=1/320,\ y=1/1280\). This defines a positive operator. Pointwise kernel positivity and a Wilson realization are not assumed.

  The compressed vectors in \(1\wedge H_0\) remain mutually orthogonal. Their squared lengths for \(F,G_d\) respectively are \((s_r,t_r)=(1/2,1)\) for \(r=0,1\), and \((1,2/3)\) for the other three. Thus the compressed eigenvalues are \(\sqrt{x}s_r,\sqrt y t_r\). The other invariant block \(\wedge^2 H_0\) has uncompressed norm \(\sqrt{xy}\) and squared Hilbert–Schmidt norm \(D=128xy+8128y^2\). Neither increases under compression. Take \(b_r=\sqrt x\,s_r\). Then \(S=(1+x^2+128y^2)^2\) and
  \[
  187625 B\le187625\sum_r xs_r^2(xs_r^2+128yt_r^2+D)<128 S.
  \]
  The unsplit sufficient test \(3002\|A\|^2\operatorname{Tr} A^2\le S\) fails since its left side is \(3002x(x+128y+D)>S\). This separates the two tests on this model only.

- **Wilson doubling (2026-12-26) — CHECKED conditional reduction, failed as an improvement.** For each of the four doublings, assume the positive full transfer operator \(T\) on the transverse box gives partition functions by its traces, with \(j\) transverse sides \(2D\) and \(3-j\) sides \(D\), \(j=0,1,2,3\). Extend the physical operator by zero in the link Haar space. Group the links in five equal slots, padding by at most four dummy coordinates via a rank-one projection onto constants. Put \(K=T^{\lfloor D/4\rfloor}\) for integer \(D\ge4\), assuming it is Hilbert–Schmidt. For \(f(t)=\log\operatorname{Tr}T^t\), convexity makes \(2f(t)-f(2t)\) nonincreasing, so \(h_j=2f(D)-f(2D)\le\log(S/V)\). Four successful tests at the **same coupling** give \(8h_0+4h_1+2h_2+h_3\le1/100\) by telescoping.

  CHECKED the [singlet obstruction](gauge-projection-loss.md) rules out improving the unsplit sufficient test on these original links. Instead, on a connected slice take the based holonomies of the non-tree edges after fixing a spanning tree. Successive left and right translations at fixed tree variables preserve the product Haar law on the remaining edges. The physical space is the subspace invariant under simultaneous conjugation at the root. Its zero extension still gives the same nonzero transfer spectrum. The model above lies in this subspace, so this placement escapes that particular obstruction.

  CHECKED a [forced Haar marginal](haar-witness.md) rejects any gain after this gauge fixing for sufficiently large Wilson coupling parameter \(\beta\), uniformly in the box size under the transfer insertion identities. For a different kernel or a given box one can use unit \(z_r\in\ker P_r\). If \(187625\sum_r\langle z_r,A z_r\rangle^4>128 S\), even optimal \(b_r\) cannot pass. A certified upper bound on \(S\) suffices for rejection. Failure rejects this sufficient test. No uniform upper bound meeting the Wilson target has been established.

- **Verification boundary.** CHECKED in Lean 4.33.1 with the kernel. [Matching.lean](../work/2026-12-23/b05/Matching.lean) checks the paths, involutions, scalar tangent and sum, budget and four weights. [Separation.lean](../work/2026-12-23/b05/Separation.lean) checks sizes and both strict rational inequalities. First log and second log list axioms. The analytic steps, operator model and Wilson application are outside those formalizations.
