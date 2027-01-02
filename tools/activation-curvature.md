---
name: Strict mixed differences from repeated slice insertions
does: Disprove diminishing returns for two translates of one local perturbation, even in the fully coupled background.
use_when: A proposed subset approximation needs submodularity of a periodic log partition function.
kind: counterexample
field: Statistical mechanics
status: claimed
checked: CHECKED by Codex · derived the spectral sum and tested the same sign by an independent Haar integration
source: https://hexagonmath.org/2612.09591v1 · Motivation only, §§2–3, the uniform submodular estimates. The transfer test and the cube calculation are derived here
found: 2026-12-29
---

## Statement

CHECKED here by hand. Let \(T\) be a positive, self-adjoint, injective trace-class transfer operator on a nonzero Hilbert space. Let \(F\) be a bounded nonnegative nonscalar self-adjoint insertion. For \(1\le s<N\) define
\[
 Z_0=\operatorname{Tr}T^N,\quad Z_1=\operatorname{Tr}(FT^N),\quad
 Z_2=\operatorname{Tr}(F T^s F T^{N-s}).
\]
The log partition function for enabling this insertion at either or both of the two slices has strictly positive mixed difference
\[
 \Delta=\log(Z_2 Z_0/Z_1^2)>0.
\]
The same holds for disabling both, since reversing both indicators preserves the difference. Any all-subsets diminishing-returns inequality with additive slack \(\eta\) requires \(\eta\ge\Delta\).

## Why it works

CHECKED. Center at \(a=Z_1/Z_0\). In an eigenbasis with \(T e_i=\lambda_i e_i\),
\[
 Z_2-Z_1^2/Z_0=\sum_{i,j}\lambda_i^{N-s}\lambda_j^s
 |\langle e_i,(F-aI)e_j\rangle|^2 .
\]
Every weight is positive. A single nonzero matrix entry supplies a lower bound. The sum converges by trace class and boundedness.

For SU(2) Wilson theory with Haar probability, positive \(\beta\), and periodic sides at least three, take the invariant subspace of spatial link functions. Use \(u(g)=1-\mathrm{Re\,tr}(g)/2\). Let \(M\) multiply by \(\exp(-\beta\sum_{\rm spatial}u(U_p)/2)\). The one-step transfer there is \(T=M C^{\otimes E} M\), where \(E\) is the spatial link set and \(C(x,y)=e^{-\beta(1-x\cdot y)}\) on unit quaternions. Indeed the temporal links average vertex gauge transformations on the next slice. The simultaneous left and right actions preserve the dot products and \(M\), so the average is the projection onto invariant functions and commutes with the transfer. The periodic integral is its trace on that subspace.

The expansion of \(C\) in powers of \(x\cdot y\) gives positive finite-rank terms of trace \(e^{-\beta}\beta^j/j!\). Their quadratic forms are these weights times squared polynomial moment norms. Vanishing of all moments forces the function to vanish by polynomial density. Products retain injectivity by the product eigenbasis. Multiplication by \(M\) is invertible at fixed size. Deleting a given spatial plaquette corresponds to \(F=e^{\beta u(U_p)}\), nonconstant on the invariant space already on the constant function. Hence the test applies to two distinct time translates with all other plaquettes left at full coupling.

## Limits

The theorem gives a strict sign at finite size. It supplies no uniform lower bound for the full-background \(\Delta\) as the cutoff changes. It does not address the opposite sign for the negative log, translated *different* insertions, or a seam with no such pair. With a nontrivial kernel only the compression of \(F\) to the support of \(T\) matters.

CHECKED separately on a sparse background. Enable only faces of one elementary three-cube. Set \(w=e^{-\beta u}\), \(m=\int w\) with normalized Haar. Each proper face set \(A\) has \(Z=m^{|A|}\) by repeatedly integrating a free boundary edge, which exists by connectivity of the dual graph. For all six faces, orient coherently and integrate along a dual spanning tree. Each integration joins two faces by central convolution. The complementary primal edges form a tree (a primal cycle would disconnect the dual tree), so the final boundary word reduces to the identity. Thus \(Z=w^{*6}(1)=\|w^{*3}\|_2^2>m^6\). Indeed \(\int g w(g)\,dg\) is a positive scalar times \(I\) by conjugation and pairing \(g,-g\). Its cube is nonzero, whereas a constant function has zero fundamental moment.

The excess is large on this sparse background. Here \(m\asymp\beta^{-3/2}\) by the density \((2/\pi)\sqrt{u(2-u)}\) on \([0,2]\). Dropping one factor gives \(Z\le m^5\). Fix a primal spanning tree to identity by a Haar change of variables. Keeping the five remaining links within \(\beta^{-1/2}\) of identity costs order \(\beta^{-15/2}\) in measure and keeps the weight bounded below. Thus the final two faces have mixed difference \(\log(Z/m^6)=(3/2)\log\beta+O(1)\).

## Tried on

- Yang–Mills (2026-12-29) · CHECKED · The exact [middle-slice](middle-slice-shapley.md) and [regression](forced-regression.md) assumptions fail for the positive log on arbitrary plaquette subsets and on any full-background deletion family containing the translated pair above. The sparse example also rules out uniformly small slack for arbitrary subsets. A restricted seam needs its own test. Neither sign distinguishes a non-Abelian gap.
