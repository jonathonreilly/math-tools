---
name: A joint electric cutoff with full trace error
does: Bound the loss from compressing every transfer step and count the retained states using one total spin budget off a spanning tree.
use_when: A spectral window misses trace multiplicities and a worst-case per-link cutoff would waste rank on rare simultaneous high spins.
kind: comparison
field: Lattice gauge theory and harmonic analysis
status: claimed
checked: CHECKED by Codex by hand. Lean checked the discrete arithmetic and index encoding only. The joint estimate is derived here.
source: https://doi.org/10.5281/zenodo.25656942 §§2–4, (2.7)–(2.9), (3.1)–(3.4) and (4.2)–(4.5). CITED earlier library version of electric-trace-cutoff, 2026-12-26, inspired by https://hexagonmath.org/2612.08251v1 §7
found: 2026-12-26
---

## Statement

CHECKED extension. Let \(T\ge0\) be compact and self-adjoint on a separable Hilbert space, m a positive integer, \(0<Z=\operatorname{Tr}T^m<\infty\), and P a finite-rank orthogonal projection. Put \(Z_P=\operatorname{Tr}((PTP)^m)\) (trace of the power), and \(p=\operatorname{Tr}((I-P)T^m)/Z\). Then
\[
 (1-p)^m\ \le\ Z_P/Z\ \le\ 1-p.
\]
In particular for \(p<1\) the log loss is at most \(-m\log(1-p)\). If \(P=\prod_e P_e\) for commuting orthogonal projections, then \(p\le\sum_e\operatorname{Tr}((I-P_e)T^m)/Z\).

CHECKED spatially split specialization. On a periodic three-dimensional spatial cube of integer side S≥3, time period m≥3, probability Haar links, one \(\exp[\beta\operatorname{Re}\operatorname{tr}(U_p)/2]\) per geometric plaquette for SU(2), \(\beta\ge0\), take \(T=T_{\rm s}\) the unnormalized spatially split transfer below. On every spatial link retain all spin j coefficients with \(2j<n\), positive integer n. Then
\[
 p\le3 S^3 d_n^2,\qquad
 d_n=2e^{3\beta}(3\beta/2)^n/n! .
\]

CHECKED joint specialization. On the same torus switch the order of the two transfer factors as specified below. On gauge invariants pick any spatial spanning tree, let \(h=2S^3+1\) be the number of edges off it and retain total highest weight ≤ \(\lfloor 6h\sqrt{1+\beta}\rfloor\) on those edges. Then \(p\le e^{-h}\) and the rank is at most \([1458(1+\beta)^{3/2}]^h\).

## Why it works

**CHECKED — trace sandwich.** For the upper bound sum Jensen’s inequality \(\langle u,Tu\rangle^m\le\langle u,T^m u\rangle\) over an eigenbasis of the compression on the range of P. For the lower bound \(T^{1/2}PT^{1/2}\) has the same nonzero spectrum as PTP by factoring them as \(B^*B,BB^*\). Evaluate its m-th power on a T-eigenbasis \(v_i\) with eigenvalues \(\lambda_i\). Scalar Jensen on each vector gives
\[
 Z_P\ge\sum_i\lambda_i^m\langle v_i,Pv_i\rangle^m
 \ge Z\left(\sum_i\lambda_i^m\langle v_i,Pv_i\rangle/Z\right)^m .
\]
Nonnegative summands justify the sums. The union bound follows from \(I-P\le\sum_e(I-P_e)\). No commutation with T is required.

**CHECKED — spatially split insertion.** Write \(u=\Re\operatorname{tr}/2\), \(M(U)=\exp[(\beta/2)\sum_{p\ {\rm spatial}} u(U_p)]\). The transfer kernel on slice Haar space is
\[
 T_{\rm s}(U,V)=M(U)M(V)\int \prod_{e=(x,y)}
 \exp\{\beta u(U_e(k_xV_e k_y^{-1})^{-1})\}\,dk .
\]
The integral is over independent site gauge rotations. Without the gauge average each one-link convolution is positive by the exponential series in the fundamental character (powers are characters of tensor products). Conjugation by M preserves positivity. The simultaneous gauge symmetry makes averaging on the right a commuting orthogonal projection. The kernel is continuous and Hilbert–Schmidt, and cycling the m kernels integrates exactly the temporal links, giving Z. Using \(\exp[-\beta(1-u)]\) instead multiplies T by a scalar and preserves the ratio.

Insert \(I-P_e\) in this cyclic integral at one spatial link of one slice. Hold all exterior links including temporal links fixed. The two adjacent kernels, as functions of the marked link g, have positive factors \(D_\pm(g)=e^{t_\pm(g)}\) times constants independent of g. Each exponent has four half spatial terms and one whole temporal term. Its Haar mean is zero and \(|t_\pm|\le3\beta\). Consequently the conditional ratio is
\[
 \frac{\langle (I-P_e)D_-,(I-P_e)D_+\rangle}{\int D_-D_+\,dg}.
\]
This follows by integrating the two copies of g at the insertion, with identity identifying them. Average the ratio with the original exterior marginal. Its denominator is ≥1 by Jensen. Its numerator in absolute value is at most \(d_n^2\) by Cauchy–Schwarz. Indeed interpolate \(e^t\) at n Chebyshev roots on \([-3\beta,3\beta]\). The monic nodal polynomial has sup \(2(3\beta/2)^n\). Every term of degree <n in t is retained because entries and conjugates transform as spin one-half and tensor products add at most their highest weights. At β=0 the weights are constant. Only the averaged insertion needs a nonnegative sign.


**CHECKED — joint electric cutoff.** Write \(T_{\rm s}=MKM\) in operator notation, with K the gauge-averaged temporal convolution and M the spatial half-weight. Another split \(T_{\rm e}=K^{1/2}M^2K^{1/2}\) has the same nonzero spectrum by the same factorization. Restrict it to the gauge-invariant subspace, since it vanishes on the orthogonal complement. On the spatial graph fix a spanning tree. Let C be the set of chords (edges outside the tree), \(h=|C|=2S^3+1\). Use the projection P on this subspace retaining exactly
\[
 \sum_{e\in C}\ell_e\le L=\lfloor 6h\sqrt{1+\beta}\rfloor,\qquad \ell_e=2j_e .
\]
For any \(m\ge3\), in the notation of the statement,
\[
 p\le e^{-h},\qquad
 \operatorname{rank}P\le 2^h\binom{L+3h}{3h}
 \le [1458(1+\beta)^{3/2}]^h .
\]
The cutoff is on a sum. There is no assumption on independence of spins.

**CHECKED — proof.** Use the simultaneous link projections \(P_{\boldsymbol\ell}\) on any specified set of h edges. They commute with site gauge transformations by left and right invariance. Their probabilities are \(\operatorname{Tr}(P_{\boldsymbol\ell}T_{\rm e}^m)/Z\). On each marked edge average left translation by the conjugacy class of \(\mathrm{diag}(e^{i\theta},e^{-i\theta})\), independently. The product R of these averages commutes with K. In the cyclic trace move the outer square roots of K together to get \(\operatorname{Tr}(R(KM^2)^m)\). For real θ the normalized trace is the expectation of the product of normalized characters, by Schur orthogonality.

Inside the integral R now affects just one temporal plaquette per marked edge, leaving all spatial weights unchanged. Each affected half-trace becomes \(a\cos\theta+b\sin\theta\) with a the original half-trace and b real. Compactness gives an entire periodic function of θ. At \(\theta=is\), \(s>0\), each changed weight has modulus ratio at most \(e^{\beta(\cosh s-1)}\). On the real axis the Fourier coefficients are sums of nonnegative probabilities times weight fractions. Contour shifts give absolute convergence at every finite imaginary argument, so nonnegative regrouping gives
\[
 \mathbb E\prod_{e=1}^h
 \frac{\sum_{j=0}^{\ell_e}e^{s(\ell_e-2j)}}{\ell_e+1}
 \le \exp[h\beta(\cosh s-1)] .
\]
Taking one edge recovers the earlier library bound for the rectangular cutoff \(\ell_e<n\) on all links. The factor equals \(\sinh((\ell+1)s)/((\ell+1)\sinh s)\), increasing in ℓ and at least \(e^{sn}/(n+1)\) at n. Thus relative loss over m steps is at most \(3m S^3(n+1)e^{\beta(\cosh s-1)-sn}\). For \(s=1,n=\lceil\beta+6\log D\rceil\) on both tori this goes to zero at \(\beta=O(\log D)\).

For the new cutoff put \(t=1/\sqrt{1+\beta}\), \(s=2t\). At least a quarter of the weights in each factor have \(\ell-2j\ge\ell/2\). By the power series \(\cosh(2t)-1\le t^2(\cosh 2-1)<3t^2\) for \(0<t\le1\). Hence \(\mathbb E\exp(t\sum\ell_e)\le4^h e^{3h}\le e^{5h}\). Exceeding L entails \(t\sum\ell_e>6h\). Markov gives the announced p.

**CHECKED — counting after gauge fixing.** Starting from the root, use the tree transport to set each tree link to identity. For fixed tree links this only left and right translates each chord by matrices independent of the chords. The change to tree links and transported chords preserves product Haar, and preserves each chord degree. Gauge invariants are functions of the transported chords invariant under the residual simultaneous conjugation. Dropping just that last invariance bounds the dimension by the sum over permitted degrees of \(\prod_e(\ell_e+1)^2\). Encode a pair of indices \(0\le i,j\le\ell\) by its order bit and the three gaps \((\min(i,j),|i-j|,\ell-\max(i,j))\). Their sum is ℓ. Stars and bars for total ≤L gives the rank bound, using \(\binom{a}{b}\le(ea/b)^b\), \(e<3\) and \(1+L/(3h)\le3\sqrt{1+\beta}\).

## Limits

PROVED by the SU(3) paper are its local Haar insertion and spectral-window bound. CITED from the earlier library entry are the single electric rotation and the power comparison via \(T^{1/2}PT^{1/2}\). The two joint bounds, trace sandwich as stated, and finite periodic SU(2) spatial insertion are hand derivations. The two compressed operators need not have equal traces. The projection is applied after choosing the split. Neither positivity of the projected kernel as a function nor certified matrix entries follow. The local comparison needs the original positive integration measure and can fail for signed twists. At \(\beta\) of order \(\log S\), the rank bound replaces a factor of order \((\log S)^3\) per edge under the rectangular prescription by \(O((\log S)^{3/2})\) per chord. It is still exponential in spatial volume.

## Tried on

- Yang–Mills mass gap (2026-12-26). CHECKED for both versions. Write \(Z_n(S)=\operatorname{Tr}((P T_S P)^S)\), \(\Phi_n=16\log Z_n(D)-\log Z_n(2D)\), and Φ for the same uncompressed expression. The subscript means the chosen projection, with identical β in the two boxes and integer \(D\ge3\). For the electric transfer take the total budget L above separately for each spatial size. For the spatial split take a common integer \(n\ge12\beta,\ 2^n\ge2048D^2\). In either case
\[
 |\Phi-\Phi_n|\le 1/20000 .
\]
For the electric version Bernoulli gives \(Z_n(S)/Z(S)\ge 1-x_S\) with \(x_S=S2^{-h}\), \(h=2S^3+1\). For the spatial split \(n!\ge(n/e)^n\) by integral comparison, so \(d_n\le2(e^{1/4}e/8)^n\le2^{1-n}\) using \(e<3,\ e^{1/4}\le4/3\). Bernoulli gives \(Z_n(S)/Z(S)\ge1-x_S,\ x_S=12S^4/4^n\). Thus \(0\le e_S=\log Z(S)-\log Z_n(S)\le x_S/(1-x_S)\). The two positive costs occur with opposite signs, \(\Phi-\Phi_n=16e_D-e_{2D}\). Both \(20001(16x_D)\) and \(20001x_{2D}\) are ≤1. Each prescription therefore permits the sufficient finite-matrix target \(\Phi_n\le199/20000\). Increasing the cutoff tightens the margin. ARGUED, open. Test for a bound on the compressed traces uniform along the actual construction. A fixed n, a dimension loss in this comparison, or a proof unchanged for the Coulomb case defeats the proposed use. This gives no upper estimate on \(\Phi_n\).

- CHECKED arithmetic in this batch. work/JointCutoff.lean verifies the quarter count, recovery of a pair from its code and \(20001\cdot16D,20001\cdot 2D\le2^h\) for \(S\ge D\ge3\). work/SeedBudget.lean verifies the spatial budget, denominator clearing and a rational Bernoulli inequality. Neither file formalizes the analytic arguments.
