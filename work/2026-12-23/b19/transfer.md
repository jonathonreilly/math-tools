# A four-slab test and a sign obstruction on one cube

**ARGUED · Decision.** Try a moment on two ordinary periodic histories after integrating a slab of positive physical thickness. I would drop the attempt to impose a fixed sign on all conditional odds of raw plaquette trace tests. The obstruction in §4 is local. It does not preclude a bound averaged over the conditioning data.

## 1. Which gap question?

CITED. [Jaffe and Witten, pp. 5–6, 12](https://www.claymath.org/wp-content/uploads/2022/06/yangmills.pdf) ask for a nontrivial theory with the appropriate local physics and a gap for each compact simple group. I see no inconsistency. Specify the fields and the vacuum representation before speaking of the Hamiltonian. The same phase must supply the ultraviolet identification and the positive gap. No assertion about every subsequential limit is needed for this existence target.

CITED. The team's cmtev-skeleton-r1, §§0–2, distinguishes S1a with S10 from S1b with S9. On the former, fix one construction and refinement. Seek one finite physical upper bound \(r>0\) before taking cofinally many periods \(P\) and arbitrarily fine good meshes at each such period. For those meshes use the actual \(\beta_{N,P}>0\) and one \(3\le D\le\min(r/a_N,P/a_N)\). On the latter, choose the admissible construction parameters first and seek success at \(D=rL^k\) for infinitely many indices. That implication concerns the selected scalar hierarchy. Changing a coupling by a bounded offset or citing only its asymptotic slope does not identify these two routes. I did not replay either continuum construction. The obstruction inventory §8 also cautions against extending a failure for pinned exteriors to an averaged criterion.

ARGUED. For the first route my preferred question is whether four **averages** of a bounded function of an integrated transfer kernel can be controlled uniformly on those meshes. The ordinary periodic ensemble automatically counts repeated eigenvalues. A bound on a single eigenvalue ratio \(<1\) would miss them. For instance the spectrum \(1,1/N,\ldots,1/N\) with \(N\) small entries has normalized squared trace \((1+1/N)/4\), even though the largest excited eigenvalue tends to zero. None of the estimates below establishes the required Wilson averages.

## 2. A sufficient finite test

CHECKED by hand. Use normalized Haar measure and action factor \(e^{\beta(\operatorname{ReTr}(U_p)/2-1)}\) for each geometric plaquette. Write \(Z_j\) for the torus partition function with \(j\) sides doubled in a fixed order. For the next direction, regard links in the perpendicular slices as the state. Place half the spatial plaquette action at each endpoint of a time step. Include the transverse plaquettes and integrate the intervening time-directed links with Haar probability. This gives a strictly positive bounded kernel \(T\) at each finite cutoff. Time reflection exchanges the ends. Multiplication and Fubini recover each original link once, internal spatial plaquettes at full weight and the two periodic closures
\[
Z_j=\operatorname{Tr}T^D,\qquad Z_{j+1}=\operatorname{Tr}T^{2D}.
\]
The kernel and its spatial shape change with \(j\). Never retune \(\beta\) between the two traces.

Take four positive integer lengths summing to \(D\ge4\), differing by at most one. Compose **before** comparing the matchings, \(K_i=T^{l_i}\). Sample two independent \(Z_j\) loops at these four times. For one of their intervals write \(a=K_i(x,y)K_i(x',y')\), \(b=K_i(x,y')K_i(x',y)\), and \(r_i=(1-b/a)_+\). Define
\[
s_j=\tfrac14\sum_{i=1}^4 E\frac{r_i^4}{1+3(1-r_i)^2}.
\]
Only one interval marginal at a time is required. For equal lengths the four expectations agree. The single-loop edge density is \(K_i(x,y)T^{D-l_i}(y,x)/Z_j\), where the latter power denotes composition. Using the gauge-averaged kernels matters.

CHECKED. By the [exchange inequality](../../../tools/slab-switch-product.md),
\(1-Z_{j+1}/Z_j^2\le s_j\). Thus \(h_j=2\log Z_j-\log Z_{j+1}\le-\log(1-s_j)\le s_j/(1-s_j)\). The second bound follows by integrating \(1/(1-x)\). In particular
\[
\max_{0\le j<4}s_j\le1/1501
\quad\Longrightarrow\quad
16\log Z_0-\log Z_4=8h_0+4h_1+2h_2+h_3\le1/100.
\]
An unequal allocation using the same weighted sum of \(s_j/(1-s_j)\) also works. For side three the general three-slab estimate in the card remains available.

**What changed.** CITED. The existing slab-switch-product entry gives the product of positive residuals and suggests the fourth moment by Hölder. CHECKED. On a swap orbit only even orientations close both ordinary loops. Counting those orientations before bounding the joint residual reduces the one-edge cost by the factor \(1/[1+3(1-r)^2]\). This improves that sufficient moment, not the exact product. When a single orientation is overwhelming the improvement tends to one. Inspiration came from the [odd-kernel reflection](../../../tools/odd-reflection.md) and [legal exchanges](../../../tools/forbidden-swap.md). Neither paper contains this Wilson argument.

## 3. Numerical thresholds, an independent count and a gapless control

CHECKED by hand. For \(K(x,y)=1+xy/11\) with two equiprobable signs, \(K^l(x,y)=1+11^{-l}xy\) by convolution. For four steps the adjacent sign correlation is \(671/7321\). A positive miss requires two opposite starting signs and two preferred continuations. Its probability is \(7992^2/(8\cdot7321^2)\) and its value is \(11/36\). The old and new moments straddle \(1/1501\), as verified with cleared integers in Lean. [Direct enumeration](../../../work/2026-12-23/b19/enumerate.py) instead visits the ordered pairs of four-step loops using integer edge weights 12 and 10. Its log is a diagnostic, not a proof input.

CHECKED by hand. A useful abelian control on the circle with Haar probability is the positive convolution kernel
\(K(x,y)=1+2u\cos(x-y)\), \(u=1/4\). Its three nonzero eigenvalues are \(1,u,u\) on the constant and the two first harmonics. At four steps its exact defect as a fraction is
\[
1-\frac{1+2u^8}{(1+2u^4)^2}=\frac{1026}{258^2}>1/1501 .
\]
Thus the proposed test must reject even this elementary surviving pair of harmonics. It is a finite abelian control, not a construction of weak-coupling lattice electrodynamics. A genuinely gapless transfer family can be obtained by taking \(K_\epsilon\) to be the circle heat kernel, with eigenvalues \(e^{-\epsilon n^2}\), \(n\in\mathbb Z\). The ratio \(\operatorname{Tr}K_\epsilon^8/(\operatorname{Tr}K_\epsilon^4)^2\le1/\operatorname{Tr}K_\epsilon^4\to0\) by counting the modes \(|n|\le\epsilon^{-1/2}\). No group-independent bound from positivity and trace existence can pass.

ARGUED · Next test on Wilson data. Put \(L=\log(a/b)\). For equal lengths, a tail \(P(L\ge\log 2)>28/1501\) kills the one-edge certificate since \(F_4(1/2)=1/28\). More generally for any \(t>0\), split the cost at \(L=t\). On \(0<L<t\) it is at most \(L^4/(1+3e^{-2t})\), and on \(L\ge t\) at most one. Seek a fourth-moment estimate on the moderate part and a probability bound for the tail. The log ratio is a mixed difference, so separate endpoint and volume counterterms cancel exactly. A bound on one individual plaquette followed by a sum over microscopic boundary links would still have to pay for a growing number of terms. The SU(2)-specific estimate and physical-scale uniformity are open. An approach that also predicted this small cost for a gapless control would fail here.

### 3.1. A rejection test using measured endpoint pairs

CHECKED by hand. No access to the integrated kernels is needed for this direction. In a single ordinary periodic loop, record finite-valued functions of the two endpoint slices of each of the four slabs. For example, bin gauge-invariant spatial Wilson loops on each slice, using the same rule on both copies. For interval \(i\) let \(p_{ab}\) be its endpoint table. Define
\[
v_i=\frac12\sum_{a,b,c,d}|p_{ab}p_{cd}-p_{ad}p_{cb}|,\qquad \bar v=\tfrac14\sum_i v_i.
\]
This is the total variation distance between two independently sampled pairs and the same pairs with their second records exchanged. It can only decrease under separate observation of the endpoints, by summing over each cell before taking absolute values. The claim for each rectangular shape is
\[
 s_j\le 1/1501 \quad\Longrightarrow\quad \bar v\le 4/25+90s_j<11/50 .
\]
For a common table of binary signs, \(v=2|p_{++}p_{--}-p_{+-}p_{-+}|\), half the absolute covariance of the signs. Thus an absolute covariance of \(11/25\) or more also rejects this particular budget. These are population thresholds. An empirical value would need a justified uncertainty bound covering the sampling procedure and any selection of features.

**Proof.** For the full endpoints let \(a,b\) be the straight and swapped products on the one slab and \(c,d\) the corresponding products from the **composed** complementary three slabs. The paired ordinary density is \(ac/Z_j^2\), and the swapped density is \(bd/Z_j^2\). Integrating the positive difference gives
\[
v_i\le E(1-bd/(ac))_+\le E r_i+E(1-d/c)_+ .
\]
For fixed endpoints average the direct three-step integrand over swaps at its two internal vertices. The four patterns are the even orientations. Swapping the final endpoint pair gives the odd ones. The difference of the averages is one quarter the product of the three straight-minus-crossed differences. The positive part is bounded by the average of the direct integrand times the product of its three positive misses. Indeed, when the preferred orientations have even parity exactly that pattern contributes, and otherwise the positive part is zero. Integrate over the internal vertices and divide by \(c\). Thus the second miss is bounded by the conditional expectation of \(\prod_{k\ne i}r_k\) given the two endpoint pairs. AM–GM over those three misses and averaging \(i\) give
\[
\bar v\le\tfrac14\sum_i E(r_i+r_i^3).
\]
CHECKED in [Veto.lean](../../../work/2026-12-23/b19/Veto.lean). For \(0\le r\le1\), \(r+r^3\le 4/25+90F_4(r)\). With \(t=5r-1\), multiply the right side minus the left by \(3125[1+3(1-r)^2]\) to get
\[
(25t-2)^2+8+[795+1715(1+t)]t^2+[453+3(4-t)]t^4\ge0 .
\]
This proves the claim for unequal slab lengths as well.

**Why the distinction matters.** CHECKED. Take a product of \(n>1\) independent sign kernels of strength \(u=n^{-3/8}\) and four slabs. The exact doubled ratio \([(1+u^8)/(1+u^4)^2]^n\to1\) since \(nu^4\to0\). But with all signs observed, the mean over coordinates of the product of the first pair of endpoint signs has expectation \(z=(u+u^3)/(1+u^4)\ge u\) under the direct law and zero after swapping. Its variance is at most \(1/n\) under each law. Cutting at \(z/2\) and applying Chebyshev gives \(v\ge1-8/(nz^2)\to1\). The rejection can therefore be decisive even when the true trace loss tends to zero.

CITED and CHECKED · complementary test from the library's swap-affinity entry. With **half-period** separation on an even side, a symmetric transfer gives density \(T^{D/2}(x,y)^2/Z_j\), using the pointwise square. For the observed table set \(A=\sum_{a,b,c,d}\sqrt{p_{ab}p_{cd}p_{ad}p_{cb}}\). Without binning, expansion of the four square roots around the cycle gives exactly \(Z_{j+1}/Z_j^2\). Cellwise Cauchy–Schwarz increases affinity, so \(h_j\ge-\log A\). If all four shapes use the same even \(D\), a weighted sum of these lower bounds with weights \(8,4,2,1\) above \(1/100\) rejects the **actual** proposed pressure bound for that box. This is a different conclusion from rejecting the quarter-period certificate. No Wilson samples or measured bounds are claimed here.

## 4. Conditional odds really can have the wrong sign

CHECKED by hand · finite Wilson calculation. The [overlapping-paths tool](../../../tools/overlapping-paths.md) needs a nonnegative mixed difference of log probabilities under each terminal prescription. A tempting version would use signs of opposite parallel plaquettes. The following test rules out a fixed sign when the conditioning can resolve side plaquettes near either center element. All claims hold for each finite \(\beta\ge0\) on an ordinary four-dimensional Wilson torus of sides at least three.

Take one elementary cube and condition its four side plaquettes to be within Euclidean unit-quaternion distance
\[
\delta=1/[10000(1+\beta)]
\]
of specified \(s_i I\), \(s_i=\pm1\). Equivalently \(s_i\operatorname{ReTr}(U_i)/2>1-\delta^2/2\). Let \(\sigma=\prod_i s_i\), and let \(p_{ab}\) be the resulting two-by-two table of signs of half traces on bottom and top faces. If \(\sigma=-1\), then
\[
p_{++}p_{--}\le p_{+-}p_{-+}/16,\qquad p_{++}p_{--}<p_{+-}p_{-+}.
\]
If \(\sigma=+1\), the assertions hold with the two products exchanged. Either sign of association is therefore possible even though the tested faces and \(\beta\) have not changed.

**Coordinates.** Freeze all links except the eight horizontal edges of those two squares. Transport the top links to the lower frame via the fixed vertical links. Denote oriented bottom and transported top edges in matching cyclic order by \(A_i,B_i\). This is a product Haar change of variables. Each side constraint is \(\|B_i-s_iA_i\|<\delta\), since inversion, conjugation and multiplication by unit quaternions preserve distance. Fix \(C_i=B_i A_i^{-1}\) in the four allowed caps. Before Wilson weighting the \(A_i\) are still independent Haar, because changing \(B_i\) to \(C_i\) is a translation at fixed \(A_i\). The caps have positive measure. Write \(U=\prod_i A_i,\ V=\prod_i B_i\) and \(x=\operatorname{Re}U,\ y=\operatorname{Re}V\). Telescoping four products gives \(|y-\sigma x|<4\delta\). Any violation of the preferred sign relation is in the belt \(|x|\le4\delta\). Zero traces have measure zero.

**Weights in the belt.** Fix \(A_2,A_3,A_4\) as well. In place of \(A_1\) use \(U=(x,\sqrt{1-x^2}\,\omega)\), where \(\omega\in S^2\) and Haar density in \(x\) is proportional to \(\sqrt{1-x^2}\). From the belt, translate \(x\) by \(10j\delta\) for \(j=1,2,3,4\) at fixed \(\omega\), and separately by the four negative shifts. Reconstruct \(A_1\) and \(B_1=C_1A_1\). These maps preserve every side test and give disjoint intervals for a fixed sign. The four positive images all have \(x>4\delta\), hence signs \((+,\sigma)\). The negative images have signs \((-,-\sigma)\).

Every participating \(x\) has absolute value at most \(44\delta<1/2\), so the density ratio is at least \(\sqrt3/2\). The speed of \(U(x)\) is at most two, giving chord change at most \(80\delta\) for either modified link. In four dimensions a link occurs in six plaquettes. The total log-weight change in absolute value is bounded by \(12\beta\cdot80\delta<1/10\) by telescoping the unit products, even counting a common plaquette twice. Each image thus carries at least half the belt mass, since \(e^{-1/10}\ge9/10\). This argument is uniform in all frozen variables, so it integrates over them with the unnormalized Wilson weight.

**Conclusion.** If the two wrong cells have masses \(u,v\), the two right cells \(w,x'\) each have mass at least \(2(u+v)\) and are positive. Hence \(w x'\ge4(u+v)^2\ge16uv\), with \(w x'>uv\) even if \(uv=0\). For a second check on the sign, at \(\beta=0\) and shrinking caps, \(U\) stays Haar, \(V\) approaches \(\sigma U\) uniformly and the table tends to two cells of mass one half. At positive coupling the belt comparison avoids taking that limit.

ARGUED · Scope. This excludes a proposed uniform odds sign for resolved center tests. It also excludes any fixed relabeling of just the two tested faces that would keep the sign nonnegative for both side prescriptions. The caps shrink as the cutoff is removed, and one wrong-sign prescription can be very rare. An estimate using average costs, a different representation or a restricted conditioning scheme survives. The same central obstruction occurs for circle variables. It cannot be a mass-generating mechanism.

### 4.1. A second derivation for four coarse signs at small coupling

CHECKED by hand. Keep only the events \(s_i\operatorname{ReTr}(U_i)>0\), without the caps. The association still has strict sign \(\sigma\) for \(0\le\beta\le 1/10000\), uniformly in the exterior links and the size of the torus. This argument gives no conclusion for the same coarse test at large \(\beta\).

At \(\beta=0\), the variables \(s_i C_i\) above are independent and uniform on the positive-real hemisphere, independent of the bottom edges. In the product for the top face, move each \(A_i\) to the right. This conjugates the next hemisphere factors by fixed bottom prefixes conditional on the \(A_i\). Conjugacy invariance leaves their independent laws unchanged. Consequently \(\sigma V\) is a product of four independent hemisphere increments times a uniform \(U\), independent of those increments.

Let \(P\) average left translations by one such increment. It is self-adjoint in Haar \(L^2\) by inversion symmetry. For \(f(U)=\operatorname{sgn}\operatorname{Re}U\) and \(g(U)=\operatorname{Re}U\), both face signs are unbiased, and
\[
 E[f(U)\sigma f(V)]=\langle f,P^4 f\rangle
 =\|P^2 f\|_2^2
 \ge \frac{\langle f,P^2g\rangle^2}{\|g\|_2^2}
 =4\left(\frac{4}{3\pi}\right)^6>1/64 .
\]
Indeed \(Pg=\alpha g\) by rotation of the imaginary directions, with \(\alpha=E|g|=\langle f,g\rangle=4/(3\pi)\) by the semicircle density. Also \(\|g\|^2=1/4\) by symmetry and \(\pi<10/3\).

For a fixed exterior at most 48 plaquettes touch the eight edges. The conditional Wilson weight has log oscillation at most \(96\beta\). After normalization the density relative to the conditional Haar law lies between \(e^{-96\beta}\) and \(e^{96\beta}\), even after fixing the side signs. Since \(e^{96/10000}\le(1-96/10000)^{-1}<1+1/100\), each of the two sign means and the joint mean changes by less than \(1/100\). These bounds also survive mixing over exteriors. Thus the sign-corrected covariance exceeds \(1/64-1/100-1/10000>0\). For binary signs the covariance is four times the determinant of their table. This establishes strict reversal using ordinary sign conditioning in this regime.

## 5. Scope of verification

CHECKED. [Lean source](../../../work/2026-12-23/b19/Slab.lean) was checked by Lean 4.37.1 with one worker and a 650 MB Lean memory setting, warnings as errors. Final output lists the axioms. The cleared integer example is axiom-free. The ordered-ring proofs use only propext, Classical.choice and Quot.sound. Earlier unsuccessful elaborations and linter diagnostics are in attempt1.log through attempt4.log. Only kernel.log applies to the final file.

- The parity recursion sums orientation weights on lists. The orbit theorem checks the four-edge inequality after clearing normalizers on the preferred-even orbit, given geometric means and the algebraic definitions of the charges. The odd or tied case is the hand zero-product argument.
- The target and axes declarations check scalar propagation from the rational loss budget, given the hand logarithm inequality. The binary example checks the three integer comparisons.
- The cubeSign declaration checks the final table inequality, starting from the two mass bounds. The belt maps, group integration and Wilson comparison are hand calculations.
- The exchange declaration verifies the scalar derivative identity in the [corrected BGK argument](../../../tools/exchange-perspective.md). Differentiation under the integral, convexity and existence there are hand arguments.
- [Veto.lean](Veto.lean) was checked separately with the same version and limits. Output covers the polynomial majorant, the \(11/50\) threshold, the covariance perturbation implication and integer comparisons. The bridge, probability, group and spectral steps in §§3.1 and 4.1 are by hand.

None of these checks certifies a paper in full, a continuum witness, or a Yang–Mills gap.
