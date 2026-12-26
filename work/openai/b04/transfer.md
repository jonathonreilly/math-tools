# What survives the cutoff test?

**ARGUED · Decision.** Keep the finite-volume route as a sufficient test for a particular reconstructed phase. Isolate the volume cancellation first. For the remaining integral, seek a bound on the weight of fluctuations that escape a genuinely nonabelian estimate. A local comparison which must contract separately in every spin sector already has a counterexample below. The estimate in §2 is a separate finite-dimensional calculation prompted by [row 08](../../../tools/three-slot.md). The manuscript makes no Wilson or recoupling claim.

## 1. A finite budget for the early scales

**CHECKED · Conditional calculation.** Normalize Haar measure consistently and put \(\Phi=16\log Z(D)-\log Z(2D)\). On both tori at identical coupling suppose there is an exact decomposition
\[
 \log Z(N)=\sum_{j=0}^{J}(N/r_j)^4(c_j+\epsilon_{N,j})+R_N,\qquad N\in\{D,2D\}.
\]
Here \(r_{j+1}=Lr_j\) divides both sides, \(L\ge2\), the \(c_j\) are common, and \(|\epsilon_{N,j}|\le B\exp(-cN/r_j)\) with **uniform** \(B,c>0\). No condition on the sign of the final log integral \(R_N\). Set \(x=D/r_J\). The common terms cancel exactly. By the triangle inequality
\[
 |\Phi-(16R_D-R_{2D})|\le32B\sum_{m=0}^J(xL^m)^4e^{-cxL^m}
 \le64B x^4e^{-cx}\quad(cx\ge\log 32).
\]
Indeed the ratio is at most \(L^4e^{-(L-1)cx}\), decreasing for \(L\ge2\) in this range, and at most \(1/2\) at two. This bound is independent of the number of integrations. For instance, if the last bound is at most \(1/200\), it suffices to prove \(16R_D-R_{2D}\le1/200\) on that same sequence. Keeping \(x\) large but fixed in lattice units of the final blocks would leave a bounded number of blocks. The residual interactions still depend on the cutoff. Taking a volume limit at each coupling can erase exactly this information.

**ARGUED · First test.** Preserve the scalar from one gauge-equivariant integration with a translation-covariant placement of blocks. Before taking constants, compare the full generating supports, including normalization and gauge constraints, as in [periodic lifting](../../../tools/periodic-lift.md). Test the first winding contribution. A small output support alone says nothing about it. This is a sufficient budget. Failure of these absolute bounds would leave signed cancellations possible. The cancellation applies to U(1) too.

**CHECKED · Failure at zero buffer.** In four dimensions fix the neighboring links of one SU(2) link. The Wilson factor uses \(\exp((\beta/2)\operatorname{ReTr} U_p)\). Arrange all six complementary three-link paths to equal \(+I\), or all to equal \(-I\), possible on a sufficiently large torus by changing the six distinct opposite parallel edges. The conditional Haar densities of the link are proportional to \(\exp(\pm3\beta\operatorname{ReTr}U)\). Their normalizers agree by \(U\mapsto-U\). Their ratio at \(I\) is \(e^{12\beta}\), also the limiting probability ratio for shrinking neighborhoods there. One can close the tested link by a fixed longer detour avoiding the six altered edges. This excludes a uniform arbitrary-boundary likelihood comparison right at the link. It does not test mixing across free layers. For [positive tilts](../../../tools/positive-tilt.md) the next test needs a genuine collar and the same reference law on both volumes.

## 2. A spin-uniform loss on the four equal legs

**CITED · Inputs.** Use ordinary unitary spin representations \(V_s\) with \(\hbar=1\), Casimir \(s(s+1)\), and the multiplicity-one [Clebsch–Gordan decomposition, lecture 4](https://www.math.ucdavis.edu/~bxn/introduction_to_qss-lecture4-su2.pdf#page=6). The tensor product of two spins contains once each spin from their absolute difference to their sum in unit steps. Below, all additional estimates are hand derivations. No claim of priority.

**CHECKED · Statement.** On \(\mathcal H=\operatorname{Inv}_{SU(2)}V_s^{\otimes4}\), \(2s\) any positive integer, each of the three partitions \(12|34,13|24,14|23\) gives an orthonormal basis of singlets, indexed by the intermediate spin \(j=0,\ldots,2s\). Write \(P_{rj}\) for the corresponding line projections, tensored with identity on any finite-dimensional spectator space \(E\). For every \(m\ge3\) and \(H\in(\mathcal H\otimes E)^{\otimes m}\), with no symmetry assumption, define
\[
 \mathcal L_m(H)=\|H\|^2-\tfrac13\sum_{r=1}^3\sum_j\|P_{rj}^{\otimes m}H\|^2 .
\]
Then
\[
 \mathcal L_m(H)\ \ge\ \tfrac23\big[1-(28/29)^{(m-2)/2}\big]\|H\|^2
 \ \ge\ \tfrac1{96}\|H\|^2.
\]
The projection requires the **same** intermediate label in every slot. Summing independently over labels in the slots would give the identity and zero loss.

### The overlap estimate

**CHECKED.** Let \(J_i\) denote the three spin generators at site \(i\), \(S=s(s+1)\), and \(A,B,C\) the pair Casimirs \((J_1+J_i)^2\) with \(i=2,3,4\), respectively. On singlets total spin vanishes, so \(A+B+C=4S I\). Write \(X=A/(4S),Y=B/(4S)\). These operators have spectrum in \([0,1]\). Choose unit basis vectors \(a_j,b_k\) with \(X a_j=x a_j,\ Y b_k=y b_k\). Set \(e=1-|\langle a_j,b_k\rangle|^2\).

Swapping 3 and 4 preserves the line of \(a_j\) and interchanges \(B,C\). Thus \(\langle Y\rangle_{a_j}=(1-x)/2\). The distribution of \(Y\) in \(a_j\) has mass \(1-e\) at \(y\). It follows that
\[
 |y-(1-x)/2|\le e,\qquad
 \operatorname{Var}_{a_j}Y\le\langle (Y-y)^2\rangle_{a_j}\le e,
\]
and likewise with \(X,x\) and \(Y,y\) interchanged.

For the crucial reverse inequality use a positive operator on a **single pair**. Let \(K=V_s\otimes V_s\), \(T_i=J_1^i-J_2^i\) for components \(i=1,2,3\), and \(\Pi_j\) the pair spin-\(j\) projection of rank \(n=2j+1\). On the pair take time reversal \(\Theta\), extending the product of the two basis rules \(|s,t\rangle\mapsto(-1)^{s-t}|s,-t\rangle\) antilinearly. The ladder coefficients give \(\Theta J^3\Theta^{-1}=-J^3\) and \(\Theta J^\pm\Theta^{-1}=-J^\mp\) at either site. Thus \(\Theta\) commutes with rotations, preserves \(\Pi_j\) and negates each \(T_i\).

Identify an operator \(F\) on \(K\) with \(\operatorname{vec}_\Theta F=\sum_p Fe_p\otimes\Theta e_p\) for an orthonormal basis. This is independent of basis and isometric for the Hilbert–Schmidt norm. We can choose \(a_j=\operatorname{vec}_\Theta\Pi_j/\sqrt n\) by invariance and multiplicity one. On singlets
\[
 B-C=(J_1-J_2)\cdot(J_3-J_4).
\]
Indeed the difference between the expressions is the total spin dotted with \(J_3-J_4\), since the two last Casimirs agree. Each same-component factor commutes with that component of total spin. Consequently
\[
 (B-C)a_j=-\operatorname{vec}_\Theta F/\sqrt n,\qquad
 F=\sum_{i=1}^3 T_i\Pi_jT_i\ \ge0.
\]
Its rank is at most \(3n\). Since \(\sum_i T_i^2=4S I-A\) on the pair, \(\operatorname{Tr}F=n(4S-j(j+1))\). Cauchy–Schwarz on its nonzero eigenvalues gives
\[
 \|(B-C)a_j\|^2=\operatorname{Tr}(F^2)/n\ \ge\ (4S-j(j+1))^2/3.
\]
On \(a_j\), \(B-C\) acts as \(2(B-\langle B\rangle_{a_j})\). Therefore \(12 e\ge(1-x)^2\) and by relabelling \(12 e\ge(1-y)^2\).

Use \(9(1-x)^2-(1-3x)^2=8-12x\) and the same identity for \(y\). Twice the first inequality \(8-12x\le108e\) plus the second gives \(24-12(2x+y)\le324e\). The mean estimate \(2x+y\le1+2e\) implies \(1\le29e\). All cross-basis entries have modulus at most \(u=\sqrt{28/29}<63/64\).

### From a single overlap to the whole sum

**CHECKED.** For a fixed pairing the isometry from a direct sum of copies of \(E^{\otimes m}\) inserts the basis vector to power \(m\) in each summand. Between two such isometries the Gram block has entries \(U_{jk}^m I\) where \(U\) is the unitary basis change. Its absolute row and column sums are at most \(u^{m-2}\) by squared normalization, so its operator norm has the same bound. In the Gram matrix of all three isometries the diagonal blocks are identities. Bounding twice each cross term by \(u^{m-2}\) times the two squared norms gives norm at most \(1+2u^{m-2}\). The synthesis operator times its adjoint is the sum of the projections. This proves the claim.

**CHECKED · Independent small case.** At \(s=1/2\) the two products of normalized antisymmetric pair singlets share two of four basis words with matching relative sign, hence overlap modulus \(1/2\). The change of basis is two by two, so its other modulus is \(\sqrt3/2\). The two spin-zero lines have a commutator with singular values \(\sqrt3/4\). At \(m=2\) take the identity tensor in a common real convention. Each basis accounts for its entire norm, so the deficit vanishes. At spin zero or for a nonempty fixed-charge U(1) invariant sector the space has dimension one and there is no loss in any degree.

## 3. Why deleting the one-dimensional sectors is insufficient

**CHECKED · Counterexamples.** For \((1/2,1/2,1/2,3/2)\) the only possible common intermediate label is 1 in every pairing. More seriously take
\[
 (j_1,j_2,j_3,j_4)=(1/2,s,s,2s-1/2),\qquad 2s\in\mathbb N_{>0}.
\]
The invariant space has dimension two for every \(s\). In the first three factors use the weight one below the maximum and orthonormal vectors \(e_i\) with just spin \(i\) lowered once. The total raising operator has row \(\sqrt2(\sqrt{j_1},\sqrt{j_2},\sqrt{j_3})\). Its kernel is the highest-weight multiplicity space for \(j_4=j_1+j_2+j_3-1\). Pairing this representation with the last spin by a normalized singlet identifies the multiplicity space isometrically with the invariants and preserves all pair projections on the first three factors.

For pair \(ab\) the line at intermediate spin \(j_a+j_b-1\) is spanned by
\[
 r_{ab}=\frac{\sqrt{j_b}e_a-\sqrt{j_a}e_b}{\sqrt{j_a+j_b}} .
\]
It is killed by the pair raising operator with the third spin highest. Its perpendicular in the kernel is the maximum pair-spin line. Pair \(23\) represents partition \(14|23\). Put \(q=1/(4s+2)\). Direct scalar products give
\[
 |\langle r_{12},r_{13}\rangle|=1-2q,\qquad
 |\langle r_{12},r_{23}\rangle|^2=q .
\]
Use \(H=r_{12}^{\otimes m}\). Keep one term from each pairing, selecting the *upper* line for pair \(23\). Thus
\[
 0\le\mathcal L_m(H)
 \le 1-\tfrac13\{1+(1-2q)^{2m}+(1-q)^m\}
 \le \frac{5m}{3(4s+2)} .
\]
The last step uses \(1-t^m\le m(1-t)\) for \(0\le t\le1\). At fixed \(m\ge3\) this tends to zero with increasing cutoff. These tensors are symmetric. Appending two trivial legs embeds the obstruction in a six-leg space if only the original four legs are tested. This says nothing about an integration which also mixes the added legs or changes spin labels.

**ARGUED · A test that survives.** Determine the *actual* nonnegative loss \(Q\) for one blocked Wilson transformation in a specified norm, with the scalar term recorded separately. For orthogonal components \(H_\nu\) a sufficient target would be
\[
 Q(H)\ge c_0\sum_{\nu\in G}\mathcal L_{m_\nu}(H_\nu),\qquad
 \sum_{\nu\in G}\|H_\nu\|^2\ge\eta\|H\|^2
\]
with \(m_\nu\ge3\), equal positive four-leg sectors \(G\), and \(c_0,\eta>0\) uniform on the relevant subspace. Then \(Q(H)\ge c_0\eta\|H\|^2/96\). A claim on all fluctuations fails immediately if arbitrary unequal sectors are allowed and unmixed. Test the explicit family above against the true weights and the action on neighboring sites *before* trying larger truncations. A Wilson link has six incident plaquettes in four dimensions. Neither the comparison, the mass fraction, the treatment of the lower degrees, nor the conversion to a bound for \(R_N\) is established. This is an obstruction to one strategy and a small test for a replacement. It gives no spectral gap for the lattice or the continuum.

## 4. A finite-test route that keeps the normalization

**ARGUED · First choice for a trial.** This is a different sufficient condition for \(\Phi\), motivated by [finite tests](../../../tools/finite-tests.md) and [stopping tables](../../../tools/stopping-table.md). The [Ising input](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Logarithmic-Relative-Fluctuations-in-the-Weakly-Disordered-Planar-Ising-Model-October-5-2026/build/sections/reference.tex#L423-L478) has no SU(2) conclusion. Whole-slice mixing and purity already occur in LANE (for example the neutral variant in the registry entry WMIX-SLICE). The substantive test here splits approximation of conditional laws from a finite sum of **diagonal** correlations and assigns a separate numerical allowance to each.

### A finite family of tests for a symmetric joint law

**CHECKED · Hand derivation.** Let \(\pi(dx,dy)=p(dx)\kappa_x(dy)\) be symmetric with marginal \(p\) on a standard Borel space. Assume a positive semidefinite covariance form on bounded real tests
\[
 C(f,g)=\int f(x)g(y)\,d(\pi-p\otimes p).
\]
Take any finite list of probability laws \(q_i\), a measurable selector \(i(x)\), and events \(A_i\) maximizing \(q_i(A)-p(A)\) by a positive Hahn set. All TV distances below use the supremum over events. Set \(B_i=\{x:i(x)=i\}\) and abbreviate indicators by their events. Write
\[
 \epsilon=E_{x\sim p}\|\kappa_x-q_{i(x)}\|_{\rm TV},\quad
 S=\sum_i C(A_i,A_i),\quad d=\|\pi-p\otimes p\|_{\rm TV}.
\]
Then
\[
 \boxed{d\le 4\epsilon+S}.
\]
Indeed \(d=E_p\|\kappa_x-p\|_{\rm TV}\) by disintegration (or directly by integrating the positive part of the joint density difference here). At \(x\in B_i\) the conditional TV is at most \(\kappa_x(A_i)-p(A_i)+2\|\kappa_x-q_i\|_{\rm TV}\). Thus \(d\le c+2\epsilon\) for \(c=\sum C(B_i,A_i)\). Positivity on \(1_{B_i}-1_{A_i}\) gives \(2c\le\sum C(B_i,B_i)+S\). The first sum is bounded by \(d\), since it is the excess probability of the **single event** that both selectors agree. Rearrangement gives the bound without a factor counting selectors in the approximation error.

**CHECKED · Kernel formulation.** There is also a per-cell proof. Integrate only on \(B_i\) against the unnormalized restriction of \(p\). Write \(d_i,\epsilon_i\) for its integrals of the true TV and the approximation error. Now \(C(B_i,B_i)\le d_i\) by using \(B_i\) as a row test. Polarization as above gives \(d_i\le4\epsilon_i+C(A_i,A_i)\). [Selectors.lean](../../../work/openai/b04/Selectors.lean) proves this deduction from a monotone additive integral on the cell, evaluation on events, maximizing events, and a symmetric positive semidefinite form additive under subtraction. It also proves the finite sum rule. In the Wilson application a jointly measurable maximizing row event is given by \(\{y:\kappa_x(y)>p(y)\}\) in density notation. Integrability, symmetry, positivity and the identification with TV are proved by hand here.

### Exact account on the four rectangles

**CHECKED · Finite lattice derivation.** Restrict this sufficient test to \(4\mid D\), \(D\ge4\). Require that restriction on the same good meshes as the intended construction. For \(k=0,\dots,4\), let \(Z_k\) denote the ordinary periodic partition function with the first \(k\) sides doubled from \(D\), all at one coupling. At step \(k<4\) use axis \(k+1\) for time. Take \(x,y\) to be *whole* spatial-link configurations at opposite times in the \(Z_k\) law.

For clarity, the one-layer kernel \(T(x,y)\) multiplies half the purely spatial log weight on each end (exponentiated) by the integral of the temporal plaquette factors over independent temporal link Haar measures between them. The plaquette with temporal links \(g_z,g_{z+\hat i}\) has trace of \(x_i(z)g_{z+\hat i}y_i(z)^{-1}g_z^{-1}\). Interchange \(x,y\) and invert the temporal links. Trace cyclicity and invariance of the real trace under inversion give symmetry. Products integrate by Fubini since the finite-lattice weights are positive and bounded. Use spatial product Haar for all kernel operations.

Let \(K=T^{D/2}\) be the composed kernel. Then
\[
 \pi(x,y)=K(x,y)^2/Z_k,\quad
 p(x)=\int\pi(x,y)\,dy,\qquad
 \kappa_x(y)=\pi(x,y)/p(x).
\]
The Gram representation \(K(x,y)=\langle T^{D/4}(x,\cdot),T^{D/4}(y,\cdot)\rangle\) makes \(K(x,y)^2\) a Gram kernel by tensor squaring. Applying it to the centered test \(f-pf\) gives \(C(f,f)\ge0\). This avoids a positivity assumption on an unrelated conditioned law.

For independent \(x,x'\) of law \(p\), put \(a(x,x')=\int\sqrt{\kappa_x(y)\kappa_{x'}(y)}\,dy\). Writing out the four half-period kernels around the longer torus gives exactly
\[
 P_k=\frac{Z_{k+1}}{Z_k^2}
 =E_{p\otimes p}\,a(x,x')^2 .
\]
The positive kernel matters in taking the square root. No unrecorded additive free energy has been discarded. Since \(\sqrt{uv}\ge\min(u,v)\),
\[
 1-P_k\le2E(1-a)\le2E\|\kappa_x-\kappa_{x'}\|_{\rm TV}\le4d.
\]
Thus **if on each of the four starting rectangles**
\[
 \epsilon\le1/64000,\qquad S\le1/16000,
\]
then \(d\le1/8000\), \(P_k\ge1999/2000\), and \(-\log P_k\le1/1999\) by integrating \(1/t\) on \([P_k,1]\). Telescoping with the multiplicities gives
\[
 \Phi=\sum_{k=0}^3 2^{3-k}(-\log P_k)
 \le15/1999<1/100.
\]
This calculation uses the full untwisted partition functions. It does not import an electrically neutral trace in place of any \(Z_k\).

### How to test it without assuming the conclusion

**ARGUED.** Fix the scale and construct the list from a smaller free collar or restricted algebra of block variables before estimating long-range correlations. A uniform finite-rank approximation in the dual sup norm as in row 03 supplies actual representatives, and an exceptional set of marginal mass \(\delta\) costs at most \(\delta\) in \(\epsilon\). A closer sufficient input uses only an approximation of the maximizing events. If \(E[\|\kappa_x-p\|_{\rm TV}-(\kappa_x(A_{i(x)})-p(A_{i(x)}))]\le r\), the same proof gives \(d\le2r+S\). The \(A_i\) must admit a summable covariance estimate even if they change with mesh. The one-entry choice \(q_1=p\) puts the entire question back into \(\epsilon\). A rapidly growing list can put it all back into \(S\). No such useful family has been established here for Wilson theory.

**CHECKED · Hidden-bit test.** Augment visible data by an independent fair sign \(f(x)\). Let \(d\pi/d(p\otimes p)=1+\rho f(x)f(y)\) with \(0<\rho<1\). Then \(C(g,g)=\rho(E_p gf)^2\) and \(d=\rho/2\), although every visible test has zero covariance. Any selector that ignores the sign has \(\epsilon\ge\rho/2\) by the TV triangle inequality between the two conditional rows. With the two exact rows as representatives, \(\epsilon=0\), \(A_\pm=\{f=\pm1\}\) and \(S=\rho/2\). The coefficient of \(S\) cannot be reduced. This example even has a positive semidefinite square-root density kernel, of the form \(a+b f(x)f(y)\) with \(a,b>0\). Use a center-flux or other omitted degree of freedom as the first challenge to a proposed list. A successful approximation theorem must pay for it somewhere.

**ARGUED · Scope.** The finite-test inequality is group independent. A comparison with U(1) must match observables and normalizations. A fixed U(1) charge has no multiplicity, but a sum of charges can carry a hidden sign. Neither §2 nor the failure of a fixed-charge analogue proves different large-scale dynamics. A useful next result would control either the approximation loss or the covariance sum on a specified family along the physical trajectory. The existence of a limiting quantum theory and its identification remain independent obligations.

## 5. Verification boundary

**CHECKED · Lean 4.33.1.** [Checks.lean](../../../work/openai/b04/Checks.lean) and [Selectors.lean](Selectors.lean) use Init only. The first report covers twelve conditional lemmas and the second covers four more. Both runs used one thread and an 855 MB Lean limit. Earlier attempts 01, 02, 04 failed at namespace resolution, the lower memory limit with Std and a missing cast instance respectively. 03 and 05 checked earlier subsets. No numerical certificates from a paper were executed.

| Theorems | What the kernel checks |
|---|---|
| polarization, eventLoss, oneCell, combine | The per-cell event bound from a prototype, the covariance inequality and the finite sum, under the abstract hypotheses in §4. |
| moveSlots | Metric inequality for the four moves of [the tensor argument](../../../tools/three-slot.md) assuming contractions, cross-slot commutations and slot differences. |
| spinLoss, overlapCap | Mean and variance inequalities imply the squared-overlap loss, then the rational bound on its square root, in a linearly ordered commutative ring. |
| synthesisCap | The three scalar cross-term estimates imply the \(95/96\) upper bound after averaging. |
| powerLoss, unequalLoss | Power loss for arbitrary natural degree and the scaled upper bound in §3 from the three specified terms. |
| scaleError, finiteBudget | One-sided scalar cancellation and finite summation under a halving majorant. Apply to opposite errors for the other side. |
| finiteTests, purityLoss, logCost, boxCost | The scalar deduction from selection, positivity and TV inequalities through the four error allowances. The integral identities, event construction and logarithm inequality are hand steps. |

**ARGUED · Remaining scope.** The kernel does not check the spin representation calculations, the spectral or tensor norm reductions, the exponential majorant, the manuscripts, or any Wilson or reconstruction hypothesis. The handwritten steps above expose the links that require separate verification.
