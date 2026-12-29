---
name: Counting transfer eigenvalues with a smoothed quadratic form
does: Convert a two-step energy comparison into a multiplicity-sensitive trace bound and test the reference spectrum using disjoint plaquettes.
use_when: A gap estimate misses multiplicity and an unbounded reference form can be applied after one step of smoothing.
kind: comparison
field: Hilbert space estimates applied to lattice gauge theory
status: conditional
checked: CHECKED by Codex by min–max, a direct family of gauge-invariant test functions and the Hilbert–Schmidt tail. Lean checked the scalar cap and doubling arithmetic.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/The-abelianity-conjecture-for-special-compact-Kahler-manifolds-September-23-2026/build/sections/spectral.tex#L374-L497 (§3, quadratic coercivity motivating the test only. The transfer criterion and obstruction below are local)
found: 2026-12-26
---

## Statement

**ARGUED · local application.** The [weighted inverse](weighted-lift.md) combines a derivative squared with a linear energy. To count modes, compare this combination with a reference energy on the **smoothed** state. The paper does not make this transfer.

Let \(P\) be a positive semidefinite self-adjoint compact contraction with unit eigenvector \(\Omega\) of eigenvalue 1. On \(\Omega^\perp\) write \(p_1\ge p_2\ge\cdots\ge0\) for its eigenvalues with multiplicity. Let \(K\) be a nonnegative self-adjoint operator there with compact resolvent, form \(\mathcal E\), and eigenvalues \(\kappa_1\le\kappa_2\le\cdots\). Let \(b\ge0,\ c>0\). Assume \(Pf\) is in the form domain and
\[
 c\mathcal E(Pf)\le\|(I-P)f\|^2+b\langle Pf,(I-P)f\rangle \tag{1}
\]
for **all combinations** of the first \(J\) positive excited eigenvectors. One can use \(J=\infty\) with finite combinations, or stop when positive eigenvalues run out. Then for \(1\le j\le J\),
\[
 p_j\le u_j=\frac{1}{1+g_j},\qquad
 g_j=\frac{\sqrt{b^2+4c\kappa_j}-b}{2}.
\]
For integers \(n>2\), finite \(J\), and \(\sum_{j\ge1}p_j^2\le M\),
\[
 \operatorname{Tr}P^n-1\le
 \sum_{j=1}^J u_j^n+M\min\left(1,\frac M{J+1}\right)^{(n-2)/2}.
\]
For all ranks one may instead sum \(u_j^n\) directly if summable. A repeated eigenvalue one is included among the excitations.

## Why it works

**CHECKED.** For \(p_j>0\), take a nonzero \(f\) in the first \(j\) modes with \(Pf\) perpendicular to the first \(j-1\) reference eigenvectors. Then \(\mathcal E(Pf)\ge\kappa_j\|Pf\|^2\). Expand (1) in the \(P\) basis. At least one participating \(p_i\ge p_j\) satisfies
\[
 (g_j^2+bg_j)p_i^2\le (1-p_i)^2+b p_i(1-p_i).
\]
The difference factors with first factor \(1-p_i-g_jp_i\) and second \(1-p_i+g_jp_i+bp_i\), giving the cap even when the second is zero. For the tail, \((J+1)p_{J+1}^2\le M\), then spend two powers on the sum. No commutation with \(K\) is used. For a proposed uniform comparison on the full space, measure the right side of (1) by \(C_0+(b-2)C_1+(1-b)C_2\), \(C_i=\langle f,P^i f\rangle\). Failure on any centred test vector rules that version out.

**CHECKED · pressure.** Use the physical positive transfer \(T\) on a spatial rectangle and \(P=T/\|T\|\). If \(Z_n=\operatorname{Tr}T^n\) up to a factor exponential in \(n\), then with \(S_n=\operatorname{Tr}P^n-1\)
\[
 2\log Z_D-\log Z_{2D}=2\log(1+S_D)-\log(1+S_{2D})\le 2S_D .
\]
Double one of the four sides at a time at the same coupling, choosing that side for time. The weights in the telescope are \(8,4,2,1\). Hence \(S_D\le1/3000\) on all four spatial shapes suffices for the requested \(1/100\). [Lean](../work/Transfer.lean) checks the scalar cap, weights and budget. The operator and logarithm arguments are by hand.

## Limits

**CHECKED · a failed reference for the full sum.** In the SU(2) spatial Haar representation take the form of \(I+\sum_e(-\Delta_e)\) restricted to invariant vectors orthogonal to \(\Omega\), using the unit three-sphere metric per link. On a rectangle of sides \(D\) or \(2D\), \(D\ge3\), take \(m=D\) disjoint spatial plaquettes, one per layer in the third direction. For a plaquette holonomy of eigenangle \(\theta\), the functions \(\sin((l+1)\theta)/\sin\theta\), \(0\le l\le L\), are orthonormal under Haar by the radial density \(2\sin^2\theta/\pi\). Applying \(-(\sin^2\theta)^{-1}\partial_\theta(\sin^2\theta\,\partial_\theta)\) gives eigenvalue \(l(l+2)\). Holding the other links fixed acts by isometries on each of its four links.

Products over the plaquettes give \((L+1)^m\) orthonormal gauge-invariant states of energy at most \(1+4mL(L+2)\). Removing the vacuum costs at most one dimension. Thus \(\kappa_j\le C_D(j+1)^{2/D}\) and \(g_j\le\sqrt{c\kappa_j}\). The proposed upper series \(\sum u_j^D\) dominates a positive constant times the harmonic series **at every cutoff**, even for very large finite \(c\). This rejects that bound. The actual Wilson trace can be finite.

**CHECKED · finite tail.** With spatial volume \(V\), the unnormalized temporal-gauge kernel on Haar probability is the exponential of \(\beta\) times the sum of the \(3V\) temporal plaquette half-traces and half the spatial sums on both slices. It lies below \(e^{6\beta V}\). Gauge averaging cannot raise the Hilbert–Schmidt norm. The invariant constant function gives a Rayleigh quotient at least one by Jensen, since each unweighted term has zero mean. Thus \(M=e^{12\beta V}\) suffices. This crude cost is enormous. The finite comparison still has to control very many states. The standard transfer representation is an input here, as in the library's line-holonomy.md.

## Tried on

- **CHECKED · Yang–Mills box test (2026-12-26).** A finite-rank repair with that crude \(M\) and the same reference also fails asymptotically if \(c\) grows at most polynomially in \(D\) and \(\beta\ge1\). A tail budget below one forces \(J+1>M\). Now take \(m=D\lfloor D/2\rfloor^2\) disjoint plaquettes on a spacing-two grid within layers and \(L=1\). Since \(2^m<M\), the retained sum is at least \((2^m-1)(1+\sqrt{c(1+12m)})^{-D}\), which tends to infinity. This countertest uses invariant functions throughout.
- **ARGUED · Next test (2026-12-26).** A multiscale reference must penalize these many microscopic excitations enough while still satisfying (1) on the low modes. Test the one- and two-plaquette singlet sectors of (1) first. Neither a suitable reference nor the Wilson form comparison is supplied. The scalar criterion also applies to U(1), so a group-specific estimate remains essential.
