---
name: A redraw threshold for hidden Wilson slices
does: Show that even a growing number of conditional copies can miss a fixed trace defect.
use_when: One estimates independence by resampling only the visible end of a shared hidden channel.
kind: counterexample
field: Lattice gauge theory and probability
status: claimed
checked: CHECKED by Codex by hand. Lean checked the finite redraw identity, scalar power remainder and pressure margins.
source: https://hexagonmath.org/2612.09570v1 §2 Lemma 2.1 for the pinned sampling mechanism only. The Wilson counterexample below is a new derivation.
found: 2026-12-28
---

## Statement

**CHECKED by hand · New application.** On a periodic four-dimensional \(SU(2)\) box use probability Haar on links, with plaquette factor
\(\exp[-\beta_{ij}(1-\tfrac12\operatorname{tr}U_p)]\)
once per geometric plaquette in directions \(i,j\). Fix even \(D\ge16\). On both boxes of sides \(D,2D\) choose
\[
 \left(I_2(\beta_{01})/I_1(\beta_{01})\right)^{D^2/2}=1/D,\qquad
 \beta_{ij}=D^{-6}\quad(ij\ne01),
\]
where \(I_j\) is the modified Bessel function of the first kind. Write \(Z\) for the partition function. Use the entire spatial link configurations \(X,Y\) at times zero and \(D/2\) on the smaller box, integrating out all other links. Let \(\mu\) be the one-slice marginal. Draw \(X\) from \(\mu\), then \(m\) independent copies of \(Y\) conditional on that one \(X\). Hide \(X\). Let \(L_m\) be the joint law of the copies.

Then
\[
 \begin{aligned}
 16\log Z(D)-\log Z(2D)&>14,\qquad\text{with limit }16,\\
 Z(2D,D,D,D)/Z(D)^2&\longrightarrow e^{-2},\\
 \|L_m-\mu^{\otimes m}\|_{\rm TV}&\longrightarrow
 \begin{cases}
 2\Phi(\sqrt 2\,c)-1 & m/D\to c\in[0,\infty),\\
 1 & m/D\to\infty .
 \end{cases}
 \end{aligned}
\]
The rectangle in the second line doubles time. Sequences are through even \(D\), with the couplings of that \(D\) used throughout. \(\Phi\) denotes the standard normal distribution function. No optimizer or finite alphabet restriction is placed on tests of the copies. In contrast, keeping \(X\) with **one** observation gives \(\|\mathcal L(X,Y)-\mu^{\otimes 2}\|_{\rm TV}\to2\Phi(1)-1\).

More generally replace \(1/D\) in the coupling prescription by \(b/D\) with fixed \(b>0\) and work for sufficiently large even \(D\). The three limits become \(16b^2,e^{-2b^2},2\Phi(\sqrt 2\,c b^2)-1\) for finite \(c\). Keeping \(X\) gives \(2\Phi(b)-1\). The finite \(>14\) bound above concerns \(b=1\).

## Why it works

**CHECKED · First remove the five weakly weighted orientations.** Set their couplings to zero. Each transverse site supports an independent two-dimensional torus, \(N=D^2\) of them on the smaller box. The other links have independent Haar laws. Put \(t=1/D,\ \lambda_j=I_j(\beta_{01})/I_1(\beta_{01})\), \(j\ge1\). Removing a common per-plaquette factor, a single torus of area \(A\) contributes
\[
 F(A)=\sum_{j\ge1}\lambda_j^A.
\]
Here is the normalization. **CITED** compact group character orthogonality and the \(SU(2)\) character basis \(\chi_j(\theta)=\sin(j\theta)/\sin\theta\) with Haar class density \(2\sin^2\theta/\pi\). Integrating the plaquette weight against \(\chi_j\) gives \(e^{-\beta}(I_{j-1}-I_{j+1})=2je^{-\beta} I_j/\beta\), by the cosine integral and integration by parts. Normalize by the trivial coefficient. Convolution thus has eigenvalue \(\lambda_j\). Temporal links average over vertex gauges. On a spatial row of length \(D\) the invariant functions are class functions of the product of the links (gauge away a spanning path). Each of its \(D\) links convolves once per time step, giving \(\lambda_j^D\) on \(\chi_j\) of that product. Closing time takes the trace. The removed factor cancels exactly in both ratios.

The first nonconstant eigenvalue \(\lambda_2\) is the expectation of \(\cos\theta\) under the tilted class density. Its derivative is a positive variance. Its range as \(\beta\) increases from zero to infinity is \([0,1)\) by concentration on every fixed neighborhood of zero. Thus the prescription exists uniquely and \(\beta_{01}\to\infty\).

**CHECKED · Tail without a cutoff.** The bilateral sequence \(I_j\) is the convolution of \(a_k=(\beta/2)^k/k!\) for \(k\ge0\), zero for negative indices, with its reflection. This follows by expanding the two exponentials in the Fourier series of \(e^{\beta\cos\theta}\). The Toeplitz matrix of \(a\) has nonnegative two-row minors by decreasing successive ratios and interval support. So does its transpose. Multiply with a finite intervening index set, use the two-row Cauchy–Binet identity, then take increasing limits of the entries. Hence \(I_j^2\ge I_{j-1}I_{j+1}\), and \(a'_j=\lambda_j^{D^2/2}\le t^{j-1}\), with equality at \(j=1,2\).

Write \(u=D^2\). We have \(1+1/u\le F(D^2)\le(1-1/u)^{-1}\), and \(1\le F(kD^2)\le(1-u^{-k})^{-1}\) for \(k=2,4\). The cube defect is \(16u\log F(D^2)-4u\log F(4D^2)\), since doubling both transverse lengths quadruples the number of tori. Its lower bound is \(16u/(u+1)-4u/(u^4-1)\), its limit 16. The rectangular ratio is \([F(2D^2)/F(D^2)^2]^u\), tending to \(e^{-2}\).

**CHECKED · Likelihood calculation.** On a single torus the half-period kernel is
\[
 K(x,y)=\sum_j a'_j\chi_j(x)\chi_j(y)
\]
in holonomy coordinates. It also gives the full-row kernel pulled back along the products. Opposite ends have density \(K(x,y)^2/Z_0\) relative to independent Haar, \(Z_0=F(D^2)\). Write \(w(x)=\int K(x,y)^2dy\) and \(\nu(dx)=w(x)dx/Z_0\). The conditional density relative to \(\nu\) is \(r_x(y)=Z_0K(x,y)^2/[w(x)w(y)]\). Since \(|\chi_j|\le j\) and \(\sum_{j\ge2}j^2 z^{j-1}=(1+z)/(1-z)^3-1\le8z\) for \(0\le z\le1/4\),
\[
 |K-1|\le8t,\quad 1\le w\le1+8t^2,\quad
 1\le Z_0\le1+2t^2,\quad |r_x-1|\le24t .
\]
For the last inequality bracket \(r_x\) between \((1-8t)^2/(1+8t^2)^2\) and \((1+2t^2)(1+8t)^2\) at \(t\le1/16\).

For independent \(x,x'\) from \(\nu\), put \(q=\int r_x r_{x'}\,d\nu\). Then \(E q=1,\ q\ge0,\ |q-1|\le576t^2=:a\) by centering both factors. Squaring the mixture likelihood before integrating the \(m\) redraws gives exactly
\[
 1+\chi^2(L_m\Vert\mu^{\otimes m})=(E q^m)^N
 \le \exp\!\left(Nm^2 a^2(1+a)^m/2\right)
\]
in the decoupled model. Indeed the tangent term averages to zero. The remainder \(R_m=q^m-1-m(q-1)\) obeys \(R_{m+1}=qR_m+m(q-1)^2\), so \(0\le2R_m\le m^2(1+a)^m(q-1)^2\). The exponent tends to zero for \(m=o(D)\). Total variation is at most half the square root of chi-square divergence.

**CHECKED · At the transition.** Write \(t=b/D\), take \(m/D\to c\in(0,\infty)\) and work under the independent reference. On a single sheet the likelihood is \(1+V=E_x\prod_{i=1}^m(1+h_x(Y_i))\), where \(h_x(y)=r_x(y)-1=2t\chi_2(x)\chi_2(y)+O(t^2)\) uniformly. Put \(z_i=\chi_2(Y_i)\). These variables are centered by the invariance of \(w\) under the center, bounded by two, and have variance \(1+O(t^2)\). The degree-one terms vanish since \(E_x h_x(y)=0\). Distinct index sets in the expansion are orthogonal since \(\int h_x\,d\nu=0\) for each \(x\). It follows that
\[
 U=4t^2\sum_{i<j}z_i z_j,\qquad
 E(V-U)^2=O(m^2t^6)+\sum_{k\ge3}\binom mk O(24^{2k}t^{2k})
 =O(D^{-3}).
\]
Indeed the pair coefficient has uniform error \(O(t^3)\), and all higher products are bounded pointwise by \((24t)^k\). Thus \(NEU^2\to v=8c^2 b^4\). Also \(EU^4=O(t^8m^4)\) since the eight factors in a surviving term involve at most four indices.

**CITED** Lyapunov's central limit theorem. Over the \(N\) independent sheets, \(\sum U\) converges to a centered Gaussian of variance \(v\), \(\sum U^2\to v\) in probability and \(\max|U|\to0\), by the fourth moment bound. The same conclusions hold for \(V\) since the errors are centered, independent across sheets and have vanishing summed second moments. Taylor expansion with remainder bounded by a constant times \(\max|V|\sum V^2\) when \(\max|V|\le1/2\) gives \(\sum\log(1+V)\Rightarrow G\sim N(-v/2,v)\). Total variation is the reference mean of the bounded continuous function \(u\mapsto(1-e^u)_+\) of this log likelihood. Integrating the two Gaussian tails at zero gives \(2\Phi(\sqrt v/2)-1\). With \(X\) visible and one copy, the per-sheet \(V=h_X(Y)\) has \(NEV^2\to4b^2\) and \(NEV^4\to0\). The same proof applies. For \(c=0\) use the previous chi-square bound. For the two pressure limits substitute \(t^2=b^2/u\) in the single-sheet sums.

**CHECKED · A separating statistic.** For \(m\ge2\) average \(\chi_2(Y_i)\chi_2(Y_j)\) over unordered pairs and then over the \(N\) tori, using spatial holonomies. Under independence its mean is zero by center symmetry. Under redraws,
\[
 E[\chi_2(Y)\mid x]=2t\chi_2(x)+O(t^2)
\]
uniformly, by the kernel series, orthogonality and \(w=1+O(t^2)\). The statistic has mean \(4t^2+O(t^3)\). On one torus equal pairs cost \(O(1)\) in the second moment, pairs sharing one index cost \(O(t^2)\) by conditioning on the hidden row, and disjoint pairs cost \(O(t^4)\). Independence across tori gives variance \(O((m^{-2}+t^2/m+t^4)/N)\) under either hypothesis. Thresholding at \(2t^2\) separates with error tending to zero when \(m/D\to\infty\).

**CHECKED · Restore strictly positive couplings.** On a box of volume \(V\) the extra action lies in \([0,10VD^{-6}]\). The cube defect changes by at most \(320/u\), and the log rectangular ratio by at most \(40/u\). Thus even the lower bound \(15.9-0.01-1.25>14\) holds at \(b=1\). On the small box the density relative to the decoupled law is between \(e^{-10/u}\) and \(e^{10/u}\). The same bounds hold for marginals and, by separately normalizing the raw weight on each fiber, for conditional laws. Each of the redraw and product laws changes relative to its own decoupled law by factors within \(e^{\pm10(m+1)/u}\), negligible for \(m=o(D^2)\). For faster growth project onto the first \(\min(m,\lfloor D^{3/2}\rfloor)\) copies. This retains the separation.

## Limits

The visible list includes the pin. The hidden slice itself is excluded. Tests accessing it, unbounded likelihood scores, or rate-sensitive bounds converting vanishing TV into a summed estimate are outside this obstruction. The family is strongly anisotropic. The library's class-purity tool treats one class channel. Here the growing number of independent channels and the posterior mixture change the detection scale.

**CHECKED** Lean 4.37.1 verifies the two finite product expansions giving the exact second moment for any finite rational weighted alphabets and arbitrary \(m,N\) ([source](../work/Redraw.lean), [receipt](../work/Redraw.log)). The rational tangent remainder by induction and cleared pressure margins are in a [second file](../work/Transfer.lean) with [receipt](../work/Transfer.log). Continuous integration, representation theory and the limit arguments are by hand.

**CHECKED · Numerical cross-check only.** [Direct Haar quadrature](../work/redraw.py) on the decoupled sheets with \(b=1\) gave cube defect 15.99988 at \(D=256\). The log likelihood second moment was 7.96794 for \(m=D\) and 3.99965 with \(X\) retained and one observation. The limiting second moments on the log scale follow from \(N\log(1+EV^2)\to v\). [Output](../work/redraw.log) covers five sizes with ten characters retained. No verified quadrature error bound.

## Tried on

- **CHECKED** Yang–Mills (2026-12-28) — failed as a dimension-free route from small bounded redraw tests to pressure purity. This is a Wilson control with positive couplings, including a diverging planar coupling. It does not obey the isotropic trajectory. A proposed repair should identify the interaction between transverse sheets or retain the hidden information. For a cross-check of the counting, deleting the two transverse dimensions would leave one sheet and its defect would tend to zero.
