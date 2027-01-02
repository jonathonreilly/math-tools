# A test at the best failing box

**ARGUED** I would look for a strict inequality comparing the same four slabs before and after spatial enlargement. There is a useful split. One part of the problem concerns redistribution of spectral weights and the other concerns almost equal leading weights. The two examples below separate the obstructions. The comparison on Wilson data remains open.

**CITED** The [Clay problem, pp. 5–6](https://www.claymath.org/wp-content/uploads/2022/06/yangmills.pdf#page=6) asks for existence and a gap for each compact simple group. I keep this target. LANE, library/cmtev-skeleton-r1.md, S1b, S3, S9, S12, S14 and S16 specify the more limited scalar route used here. No new continuum construction or identification of all fields is asserted. I used [translated contact](../../../tools/translated-contact.md) for selection, the [conjugation estimate](../../../tools/separated-conjugations.md) for one possible test of multiplicity and [coefficient positivity](../../../tools/toric-denominator.md) to test finite certificates.

## 1. Exact selection with no cutoff-dependent success

**CHECKED** Fix the construction's joint \(L,M,\delta,g_0\) and a reference multiplier \(n\ge1\) with the S14 bound, all before the cutoff \(k\). Use the same \(\beta_k=\mathrm{betaAt}(L,M,k,g_0)\) for all shapes. For \(j\ge0\), put
\[
 D=n2^jL^k,\qquad
 Y_{j,k}=\frac{Z_{\beta_k}(2D)}{Z_{\beta_k}(D)^{16}}=\exp(-\Phi_{j,k}),
 \qquad b=\exp(-1/100).
\]
Assume the usual positive rectangular traces, so \(0<Y\le1\) by the product identity below. A hit means \(Y\ge b\). Suppose no fixed \(j\) has infinitely many hits. Then
\[
 0<e^{-S}\le A:=\sup_{j\ge0}\limsup_{k\to\infty}Y_{j,k}\le b<1
\]
by the S14 bound \(\Phi_{0,k}\le S\) eventually. This uses a bound at only one side. It avoids an upper bound on the defect over an increasing window of sides.

For each \(m\ge1\), let \(B_m\) be the greatest integer \(t\) such that **some fixed** \(j\) has \(\lfloor2^mY_{j,k}\rfloor\ge t\) at arbitrarily large \(k\). The finite range ensures a witness \(j_m\). At every fixed side higher scores eventually disappear. Intersect those tails and the failure tails at \(j_m,\ldots,j_m+m\). There remain arbitrarily large \(k\) with
\[
 \lfloor2^mY_{j_m,k}\rfloor=B_m,\qquad
 Y_{j_m+i,k}< b,\quad \lfloor2^mY_{j_m+i,k}\rfloor\le B_m
 \quad(0\le i\le m).
\]
Moreover \(B_m2^{-m}\le A\le(B_m+1)2^{-m}\), including when the supremum is never attained. Choose \(k_m\) strictly increasing in these sets. The central scores converge to \(A\), with every fixed forward shift having upper limit at most \(A\). In particular the upper limit of the one-step log gain is at most zero. Only the step \(i=1\) is needed below.

**CHECKED** [Contact.select](../../../work/2026-12-25/b22/Contact.lean) and its axiom report cover the bounded integer maximum, the eventual upper bound at every fixed side and the simultaneous frequent failing windows. The application to real ratios, limits and Wilson data is by hand. A success at \(j_m\) for just one \(k_m\) would have been insufficient. The proof uses the moving centers only under the **negation** of fixed-side success. For testing inequalities that hold eventually at each fixed side, \(k_m\) can also exceed any prescribed finite bound depending on \(m,j_m\).

## 2. A conditional reduction to finite multiplicity

**CHECKED** For each \(D\), write \(Z_i\) for the rectangle with its first \(i\) sides doubled, \(i=0,\ldots,4\). In the \(i\)-th step trace along axis \(i\), with the other three lengths held fixed. Write \(x_s=\lambda_s^D/\sum_t\lambda_t^D\) for that transfer operator's normalized eigenweights, with multiplicity. Assume nonnegative eigenvalues and finite nonzero trace at every time used. Denote by
\[
 p_i(D)=Z_i/Z_{i-1}^2=\sum_s x_s^2,\quad
 q_i(D)=\frac{\sum_s x_s^4}{p_i(D)^2},\qquad w_i=2^{4-i}
\]
the purity at time \(D\), the purity at time \(2D\) on the **same** spatial rectangle, and the telescoping weight. All quantities keep the same cutoff. In \(p_i(2D)\) all three spatial lengths have doubled too. Thus
\[
 Y(D)=\prod_{i=1}^4p_i(D)^{w_i},\qquad
 \log\frac{Y(2D)}{Y(D)}=G(D)-C(D),
\]
\[
 G=\sum_i w_i\log(q_i(D)/p_i(D)),\qquad
 C=\sum_i w_i\log(q_i(D)/p_i(2D)).
\]
The spatial cost \(C\) can have either sign in this argument. The same-space gain \(G\) is nonnegative. In fact for \(p=p_i,\ q=q_i\) and \(z_s=x_s/p\) one has the exact remainder
\[
 H:=q/p-1=\sum_s x_s(z_s-1)^2(z_s+2)
\]
by expanding the cubic and using \(\sum_s x_sz_s=1\).

**ARGUED — open input.** On a sequence selected in §1 try to prove, for some fixed \(\eta<1\),
\[
                         C\le\eta G+o(1).                 \tag{*}
\]
It suffices to find one selection with this property under failure. This asks for a comparison of spatial and temporal changes at the best failing ratios. Positivity proves only the sign of \(G\). I have no proof of (*) for SU(2).

**CHECKED** Under (*), \(0\ge\limsup(G-C)\ge(1-\eta)\limsup G\). Thus every \(H_i\to0\). Let \(J=\{s:x_s\ge p/2\}\) and \(N=|J|\). Then
\[
 \sum_{s\notin J}x_s\le2H,\qquad
 \sum_{s\in J}|x_s-p|\le 2\sum_s x_s|z_s-1|\le\sqrt{2H}.
\]
The first bound uses \((z-1)^2(z+2)\ge1/2\) below \(1/2\), the second uses Cauchy and \(z+2\ge2\). Consequently
\[
 |Np-1|\le 2H+\sqrt{2H},\qquad
 \|x-N^{-1}\mathbf1_J\|_1\le4H+2\sqrt{2H}.
\]
Here \(N\ge1\) since \(\max x_s\ge p\). Each \(p_i\ge Y^{1/w_i}\) stays bounded away from zero along the selected centers, so \(N_i\le 2/p_i\) stays bounded. Pass to a subsequence fixing the four integers. We obtain the restriction
\[
                A=(N_1^8N_2^4N_3^2N_4)^{-1}\le 1/2,
\]
since \(A\le b<1\). This is stronger than just constancy of a limiting profile.

**CHECKED — conditional conclusion.** Together with (*) either of the following additional inputs contradicts failure and hence gives some fixed \(n2^j\) with infinitely many passing cutoffs.

- A fixed side in this family has \(\limsup_k Y_{j,k}>1/2\), equivalently \(\liminf_k\Phi_{j,k}<\log 2\). The S14 bound alone does not give this.
- Along the selected centers every one of the four ratios of second to first eigenweight stays bounded below one by a fixed margin. An absent second mode counts as zero. Any \(N_i\ge2\) would force that ratio to tend to one. This alternative concerns just the top two weights once (*) is available. A ratio bound on its own allows large total mass in the rest.

Neither input has been verified. The conclusion would enter S1b for that construction. The separate full-field steps in S3 would remain.

## 3. Two independent failure tests

**CHECKED — almost degenerate vacuum.** At cutoff \(k\) set \(V_k=(nL^k2^{3k})^4\) and on arbitrary positive integral sides put
\[
 Z_k(a,b,c,d)=1+\exp(-abcd/V_k).
\]
Along every axis this is the trace of a positive two-state transfer operator with simple largest eigenvalue. At fixed cutoff \(\Phi(D)\to0\) for \(D\to\infty\). In fact writing \(t=e^{-D^4/V_k}\) gives
\[
 \Phi(D)=16\log(1+t)-\log(1+t^{16})\ge 15t/2,\qquad
 \Phi(2D)\le16t^{16}\le70\Phi(D)^2.
\]
This even satisfies the numerical propagation inequality of S12. Yet on every fixed physical side \(t\to1\) and \(\Phi\to15\log2\). For the stated \(n\) the convergence is uniform over \(0\le j\le2k\). Time doubling squares the smaller relative weight. Spatial doubling further decreases it, increasing binary purity \((1+x^2)/(1+x)^2\) as \(x\) decreases on \([0,1]\). Thus \(C\le0\) and (*) holds. All four limiting multiplicities are two. Finite-cutoff simplicity cannot replace the second input.

**CHECKED — scale invariance with a simple leading mode.** Motivated by the modular transformations in [2612.40125, §6.1, p. 72](https://arxiv.org/pdf/2612.40125#page=72), put
\[
 F(t)=\frac{\sum_{h\in\mathbb Z}e^{-\pi h^2t}}
 {e^{-\pi t/12}\prod_{\ell\ge1}(1-e^{-2\pi\ell t})},\qquad t>0 .
\]
**CITED** [Theta inversion](https://dlmf.nist.gov/20.7.E32) at zero and [eta inversion](https://dlmf.nist.gov/23.18.E5) with the [multiplier](https://dlmf.nist.gov/23.18.E6) give \(F(t)=F(1/t)\). Both factors acquire \(\sqrt t\). Define
\[
 Z(a,b,c,d)=e^{-\pi abcd/4}F\!\left(\frac{ab}{cd}\right)F\!\left(\frac{ac}{bd}\right)F\!\left(\frac{ad}{bc}\right),
\]
where each argument denotes a product of two lengths divided by the product of the other two.

**CHECKED** Inversion makes the three pair partitions permutation invariant. For transfer along \(a\), each argument is \(a u\) with \(u=b/(cd), c/(bd), d/(bc)\), respectively. The absolutely converging expansion of each factor has exponents \(\pi u(h^2+2s-1/12)\) with \(s\ge0\) and positive integer partition multiplicities from the reciprocal product. Multiplication and the extensive prefactor therefore give the trace of powers of a positive diagonal operator in each direction. The lowest energy is simple and nonnegative, since \(\sum u\le3bcd\) for \(b,c,d\ge1\). The excitation energy above it is \(\pi\min u\), proportional to inverse length on similar boxes. At the four fixed shapes, the second-to-first ratio at time \(D\) is at most \(e^{-\pi/4}<1\) since \(D\min u\ge1/4\).

The volume factor cancels from all purities. On cubes \(Y=F(1)^{-45}\) and \(\Phi=45\log F(1)\ge45\pi/12\). Doubling every side preserves the shape, so \(p_i(2D)=p_i(D)\). Every same-space spectrum is nonuniform, so \(G=C>0\), independent of scale. This defeats (*) while keeping a uniform top-two ratio at the tested times. This construction is my use of the modular identities. The paper makes no claim about these rectangular traces.

**ARGUED** Both examples obey positive rectangular transfer and permutation symmetry. Neither is a Wilson law, a local four-dimensional field construction or a calculation of compact U(1). They refute inferences from the stated trace properties alone. The second gives an exact scale-invariant comparison when testing proposed proofs. For a Wilson argument the weak U(1) comparison still requires matching the action, observables and limit assumptions.

## 4. What to try next

1. **ARGUED** Test (*) on a coarse SU(2) slab with spatial enlargement performed one direction at a time. Keep the four weights \(8,4,2,1\). The first quantity to estimate is \(\sum_i w_i\log(q_i/p_i(2D))\), with error vanishing at the selected centers. A scale-invariant contribution with nonzero \(G\) saturates the entire budget. A calculation using only axis positivity or common rescaling has already failed §3.
2. **CHECKED** For the top-two test, suppose a unitarily conjugated slab operator \(T^D\) is a rank-one operator plus block error \(E\), with \(\|E_{uv}\|\le\epsilon\|T^D\|K_{uv}\), \(K\) entrywise nonnegative and \(\epsilon\|K\|_{2\to2}\le1-\delta\). Component norms and the variational principle on the kernel of the rank-one map give the needed ratio \(\le1-\delta\). This is the envelope step from [separated conjugations](../../../tools/separated-conjugations.md). **ARGUED** Test the bound on the nearly degenerate sector first. No such slab approximation has been obtained.
3. **ARGUED** For a finite polynomial approach to (*), impose \(\eta=1/2\), abbreviate \(Q=\prod_i q_i^{w_i}\), \(Y'=Y(2D)\) and first try the stronger zero-error inequality. **CHECKED** Clearing positive denominators gives \(Y'^2\ge QY\). At the modular example it fails strictly. At a uniform spectrum it can be an equality, where strict toric positivity cannot be applied directly. To permit an additive log error \(\varepsilon>0\), test \(e^{2\varepsilon}Y'^2-QY>0\) with \(\varepsilon\) fixed and then send \(\varepsilon\downarrow0\). A certificate at each fixed error would need to cover arbitrarily fine cutoffs before the error is reduced. The exponent need not be uniform in the error. The [toric example](../../../tools/toric-denominator.md) shows exactly why the order matters. The [multiplier comparison](../../../tools/multiplier-transfer.md) gives one sufficient quantitative test even when the variable count grows. No finite presentation containing the Wilson shapes and excluding the counterexamples is known here.
