---
name: Hidden holonomy with exactly matching slice observations
does: Construct continuous positive gauge-invariant transfer kernels agreeing on every proper slice observation at every period while their trace purities differ.
use_when: A proposed pressure certificate observes many links but always omits at least one on each slice.
kind: counterexample
field: Probability on groups and quantum measurement geometry
status: proved
checked: Codex hand construction and Lean 4.37.1 kernel check of moment contraction, trace induction and ratios in work/Probe.lean
source: https://arxiv.org/pdf/2612.40278v1 Theorem A pp. 2, 15 for the observation principle. Library cycle-closure (2026-12-22), Statement and Tried on, for the group product. Transfer extension derived here.
found: 2026-12-26
---

## Statement

CHECKED · Original group fact retained. For independent normalized Haar variables \(X_i\) on a compact group, \(H=a_L X_L\cdots a_1X_1\) with fixed \(a_i\) is Haar independent of every proper subtuple. Tilting by a nonnegative mean-one \(w(H)\) leaves all such marginals unchanged. With independent nonuniform factors on a finite group, let \(p_S(h)=\Pr(H=h\mid X_S)\), \(p(h)=\Pr(H=h)>0\). The total variation change on \(S\) on conditioning at \(h\) is
\(\mathbb E|p_S(h)-p(h)|/(2p(h))\).

CHECKED · New application of the observation principle in [Theorem A](https://arxiv.org/pdf/2612.40278v1#page=2). On a periodic three-dimensional spatial lattice of side at least three, put normalized product Haar measure on its positively oriented SU(2) links. For any integer \(D\ge3\) there are two symmetric, stochastic, continuous, strictly entrywise positive, positive semidefinite transfer kernels on slices, invariant under separate gauge transformations on both slices. At **every** period, observing arbitrary proper subsets of links on each slice gives exactly the product Haar law in both models. Yet for \(Z_n=\mathrm{Tr}(T^n)\) at fixed spatial size their ratios \(Z_{2D}/Z_D^2\) are respectively \(1\) and \(17/25\). The same kernels are used at both time lengths. This is my construction, independent of the paper's quantum code.

## Why it works

The original fact follows by integrating an omitted factor first. The total variation identity follows from the conditional density \(p_S(h)/p(h)\).

**Build the hidden coordinate.** Partition all links into straight periodic coordinate lines in the three positive directions. Each link belongs to one line. For each line take its ordered holonomy \(U\) and the class angle \(\theta=\arccos(\mathrm{Tr}(U)/2)\). Under Haar, \(\theta\) has density \(2\sin^2\theta/\pi\) by spherical coordinates on the unit three-sphere. Hence \(F(\theta)=(\theta-\sin\theta\cos\theta)/\pi\) is uniform on \([0,1]\). Add these values modulo one to obtain \(u\). Conditional on all but any one link, the affected holonomy is Haar, so \(u\) is still uniform. Conjugation at a basepoint does not change the class angle.

**Put one hidden eigenvalue in the transfer.** Set \(a=4^{-1/D}\). Let \(g_M(u)=\tanh(M\cos(2\pi u))\) and \(f=g_M/\|g_M\|_{L^2[0,1]}\). Translation by half a period changes the sign, and dominated convergence gives \(\|g_M\|_2^2\to1\). Choose \(M\) so \(\|g_M\|_2^2>a\). Thus \(a\|f\|_\infty^2<1\). Write \(f(x)\) for the resulting function of a slice. Use
\[
 T_a(x,y)=1+a f(x)f(y),\qquad T_0(x,y)=1.
\]
The functions \(1,f\) are orthonormal. The only nonzero eigenvalues of \(T_a\) are \(1,a\). Consequently \(Z_n=1+a^n\). At \(D,2D\) these are \(5/4,17/16\). The trace purity is \(17/25\).

**Check exactly what is invisible.** For any observed event on a proper subset of a slice, its restricted measure has mass \(m\), first hidden moment zero and second moment \(m\). With \(K_b(x,y)=1+bxy\) in hidden coordinates, integrating \(K_b(x,y)K_c(y,z)\) over that restricted slice gives \(m K_{bc}(x,z)\). Closing the last slice gives \(m(1+a^n)\) after the earlier mass factors. Division by \(Z_n\) leaves just the product of observed masses. Rectangle events suffice by uniqueness of probability measures. This is exact at finite \(D\) even for different missing links on different slices.

CHECKED · [Lean source](../work/Probe.lean) and [axioms](../work/lean.log). The formal proof starts with slice scaling and quadratic moment hypotheses in a commutative ring. It verifies the splice, closing, chain and periodic trace identities and rational comparison. The Haar realization, continuity, integration theorem, power choice and logarithms are hand arguments.

## Limits

Spatially nonlocal, anisotropic and allowed to depend on \(D\). No Wilson plaquette action, spatial reflection claim or continuum construction. The observation rule excludes joint probes whose union within one copy fills a slice. Seeing the complete hidden function immediately defeats invisibility. Neither positivity nor local marginal agreement alone bounds this residual.

CHECKED · The earlier discrete example remains useful when locality in the time chains is wanted. For one independent sign chain per transverse site with transition \((1+b st)/2,\ 0<b<1\), increments are independent mean-\(b\) signs conditioned on positive product. On \(k<D\) increments the density relative to the independent law is \((1+b^{D-k}\prod X_i)/(1+b^D)\). The chain eigenvalues \(1,b\) give the cubic defect \(16D^3\log(1+b^D)-8D^3\log(1+b^{2D})\to16c\) when \(b^D=c/D^3\) for fixed \(c>0\). This comparison gives only asymptotic local agreement.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED · Worked as a falsifier outside Wilson. With the same line rule, \(a,M\) on both cubic boxes, the second model has defect \(16\log(5/4)-\log(17/16)\ge-\log(17/25)\ge8/25>1/100\), the first zero. For any label seeing a proper subset, the opposite-slice coincidence test of library label-purity has \(H_A=1\) and misses residual \(1-P=8/25\) in the second model. Demand a bound using the actual spatial interaction, or a probe sensitive to the global mode. The same hiding device works with uniform U(1) phases and therefore supplies no nonabelian gap mechanism.
