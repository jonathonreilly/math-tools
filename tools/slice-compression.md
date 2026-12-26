---
name: From opposite-slice correlations to the missing trace mass
does: Bound the part of a doubled trace unresolved by a label using the compressed correlation operator and a shorter trace.
use_when: An operator bound holds after removing coarse features but a trace estimate must sum every remaining mode.
kind: decay-and-gaps
field: Transfer operators and probability
status: conditional
checked: CHECKED by Codex by hand. Lean checks the finite projection inequality from its Gram identities, weighted sum, spectral cost, sufficient budget and binary polynomial identities. The spectral factorization, integration and application to Wilson theory are not formalized.
source: Conditional pair kernel, inspiration only. Separate derivation here using the existing library entry label-purity, Statement https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/The-joint-Dickman-law-for-consecutive-integers-September-24-2026/build/sections/channels.tex#L70-L121
found: 2026-12-26
---

## Statement

CHECKED deduction from a two-draw operator comparison. The source concerns arithmetic channels. No Yang–Mills result is attributed to it.

On a standard probability space let \(M\) be a real symmetric positive semidefinite trace-class kernel, \(\|M\|_{\rm HS}=1\). Put \(r(x)=\int M(x,y)^2\,dy>0\) almost everywhere, and use \(r\) also for the probability with this density. Set
\[
 P=\operatorname{Tr}M^4,\qquad R=(\operatorname{Tr} M)^2,\qquad
 K f(x)=\int \frac{M(x,y)^2}{r(x)}f(y)\,dy .
\]
Here \(M^4\) denotes composition and \(M(x,y)^2\) an entrywise square. The two endpoint law has density \(M(x,y)^2\). Take a finite label \(B(x)\) with positive masses, \(Q=I-E_r[\,\cdot\mid B]\) and \(\gamma=\|QKQ\|_{L^2(r)\to L^2(r)}\). This is the largest same-test covariance on opposite endpoints for tests of unit variance with zero mean in each label, or zero for an empty test space. Let
\[
 H=\sum_b\frac{1}{P r(B=b)}
       \int_{B(x)=B(y)=b} (M^2)(x,y)^2\,dx\,dy.
\]
Then \(H\ge1\) and
\[
 0\le1-PH\le\gamma\left(\frac{R+1}{2}-P\right).
\]
Consequently if \(H>\gamma\),
\[
 1-P\le\frac{H-1+\gamma(R-1)/2}{H-\gamma}.
\]
For one label \(H=1\). Pointwise nonnegativity of \(M\) is unnecessary.

## Why it works

Form the rank-one projector \(F_x\) on \(M(x,\cdot)/\sqrt{r(x)}\). Its mean is \(M^2\), and \(\langle F_x,F_y\rangle=(M^2)(x,y)^2/(r(x)r(y))\). Thus \(PH=\|E_r[F\mid B]\|_{L^2({\rm HS})}^2\ge P\) and \(1-PH=\|QF\|^2\).

Take positive eigenvalues \(a_i\) with real orthonormal eigenfunctions \(\phi_i\). In the real symmetric tensor square write
\[
 z_x=\frac{u_x\otimes u_x}{r(x)},\qquad (u_x)_i=\sqrt{a_i}\phi_i(x),\qquad
 w=E_r z=\sum_i a_i e_i\otimes e_i .
\]
Trace class ensures \(\int\|u_x\|^2dx=\sum a_i<\infty\). The Gram kernel of \(z\) relative to \(r\) is precisely \(K\). Indeed \(M(x,y)=\langle u_x,u_y\rangle\) almost everywhere by the spectral expansion. Thus for bounded \(f\), \(\|E_r[fz]\|^2=\langle f,Kf\rangle\). This extends by density because \(K\) is a reversible Markov contraction. In particular \(K\ge0\). Also \(\|w\|=1,\ \langle z_x,w\rangle=1\). By duality for every tensor \(v\)
\[
 \|Q\langle z,v\rangle\|_2^2\le\gamma(\|v\|^2-|\langle v,w\rangle|^2).
\]
The subtraction is valid since the component along \(w\) gives a constant.

CHECKED second derivation for a basis vector \(e_j\). Set \(f=Qz_j\), \(n=E_r f^2\), \(g=E_r[fz]\), \(a=w_j\). Then \(g_j=n,\ g\perp w,\ \|g\|^2\le\gamma n\). Completing the square gives
\[
 0\le\|g-\gamma(e_j-aw)\|^2\le\gamma\,[\gamma(1-a^2)-n].
\]
If \(\gamma=0\), \(g=0\) directly. The [finite certificate](../work/openai/b35/Projection.lean) uses these scalar inputs and sums with nonnegative weights. The [spectral arithmetic](../work/openai/b35/Compression.lean) computes their cost.

In the diagonal and normalized symmetric off-diagonal basis, the coordinates of \(F_x\) are those of \(z_x\) multiplied by \(\sqrt{a_i a_j}\), using one copy of each \(i\le j\). The squared norm bound therefore costs
\[
 \gamma\left[\sum_i a_i^2(1-a_i^2)+\sum_{i<j}a_i a_j\right]
 =\gamma\left[(R+1)/2-P\right].
\]
The factor one half comes from symmetric coordinates. The subtraction of \(P\) comes from the constant. Trace class permits monotone summation. The same estimate applies to any orthogonal projection annihilating constants if the left side is written as \(\|QF\|^2\).

## Limits

CHECKED two-state test. On a uniform bit take the kernel \(M(x,y)=(1+sxy)/\sqrt{1+s^2}\), \(0<s<1\), and one label. Its eigenvalues are \(1,s\) divided by \(\sqrt{1+s^2}\). Hence \(\gamma=2s/(1+s^2)=R-1\) and \(1-P=\gamma^2/2\). The leading \(1/2\) in the one-label bound is optimal as \(s\downarrow0\).

Taking the product of \(m\) such bits with \(s=m^{-1/2}\) leaves \(\gamma\to0\) since the largest nonconstant product eigenvalue is the single-bit value. Yet \(P=(1-\gamma^2/2)^m\to e^{-2}\) and \(R=(1+\gamma)^m\to\infty\). An operator estimate without a trace cost fails. A fine label can make \(\gamma\) vanish while \(H\) absorbs the defect. Compare the existing library's random-sign test in return-direction, which charges a different moment.

## Tried on

- Yang–Mills (2026-12-26, CHECKED reduction, open estimate). At even period \(D\) in a given direction use \(M=T^{D/2}/\sqrt{Z_D}\) with other sides fixed. Then \(P=Z_{2D}/Z_D^2,\ R=Z_{D/2}^2/Z_D\). Compute \(H\) from label coincidence in the doubled box with the short-box masses. For \(H>\gamma\), \(3000(H-1)+\gamma[2+1501(R-1)]\le2\) suffices for \(P\ge1500/1501\). At a multiple of four condition on the two quarter-period guards. The independent bridges to opposite slices give \(K=UU^*\) as in [exclusive splits](exclusive-splits.md). The first falsifier is a large within-label correlation of a centered winding observable on the **short** box. A growing \(R\) can also exhaust the budget. Neither input has been bounded along the required Wilson trajectory.
- Finite-size criteria for quantum spin systems (2026-12-26, ARGUED, untested). Look for a positive transfer representation with a controlled shorter-cylinder partition ratio. Check tensor-product spectator modes before attempting a rank-free inference.
