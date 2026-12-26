# Two tests of the magnetic-entropy paper on Wilson tori

**ARGUED · disposition.** The deterministic centre-flip estimate fails. The conditional information estimate below has a vanishing surface term and an unproved error term. Neither changes a Yang–Mills endpoint. No result here establishes an entrance, a phase, a continuum limit or a gap.

**CITED · target.** [Jaffe and Witten, pp. 5–6, 12](https://www.claymath.org/wp-content/uploads/2022/06/yangmills.pdf) require a nontrivial quantum theory and a positive spectral gap for each compact simple group. I see no reason to replace that target. The important ambiguity in the brief is which fields and which cutoff family the finite estimate would reach. LANE, `library/cmtev-skeleton-r1.md` §§0–2 treats S1b with S9 as scalar. It treats S1a with S10 as a route to full-field SU(2), conditional on the named construction and transfer inputs. S4 at the same phase and the other groups remain separate. I have not replayed those inputs.

## 1. An obstruction for all disjoint centre defects

**PROVED source.** [Magnetic entropy, §3.2](https://hexagonmath.org/2612.08313v1) pairs odd tests repeatedly. The cancellation works if the log weight change for each flip is invariant under all the other flips. See [odd Gibbs flips](../../../tools/odd-gibbs-flips.md).

**CHECKED by hand.** On a periodic four-dimensional hypercubic box with all sides at least three and \(V\) sites use independent probability Haar link measure, with weight proportional to
\[
 \exp(\beta\sum_p w_p),\qquad w_p=\tfrac12\Re\operatorname{tr} U_p,\quad \beta>0 .
\]
Multiplying chosen links by \(-I\) preserves the reference measure. It negates precisely the plaquettes \(S\) incident to an odd number of selected edges. Thus the log weight change is \(-2\beta\sum_{p\in S}w_p\). For disjoint \(S_i\) and \(|F|\le1\) odd under every corresponding flip,
\[
 |E F|\le E\prod_i|\tanh(\beta\sum_{p\in S_i} w_p)|
 \le C_{\rm sup}:=\prod_i\tanh(\beta |S_i|).
\]
A defect of size zero already forces zero mean for a test odd under it. Such a symmetry says nothing about even tests. Below every defect is nonempty.

Pick one affected plaquette. Each of its four incident elementary three-cubes contains another affected plaquette, since every edge occurs twice on a cube boundary. These four witnesses are distinct. Indeed two of the incident cubes share only the original plaquette as a two-face, including cubes extending in opposite directions because the corresponding period is at least three. The total size is even since each selected link contributes six incidences before cancellation in pairs. Hence \(|S_i|\ge6\), sharply for a single link. There are \(6V\) plaquettes, so at most \(V\) disjoint nonempty defects. Consequently
\[
 0\le1-C_{\rm sup}\le\sum_i(1-\tanh(\beta |S_i|))\le 2V e^{-12\beta}.
\]
The identity configuration attains every absolute log cost simultaneously. This is a limitation of the bound, not a lower bound on the expectation.

**CITED and CHECKED.** On S1b the lane’s S13 gives \(\beta/\log D\to 11/(3\pi^2)\) for \(D=rL^k\) with fixed \(r,L\). On any intermediate rectangle \(V\le16D^4\). Thus the right side is \(O(D^{4-44/\pi^2+o(1)})=o(1)\) since \(\pi^2<11\). More generally \(\liminf\beta/\log D>1/3\) suffices. No transfer of this asymptotic to a different construction is assumed.

**ARGUED · next test.** The sharper expectation would need appreciable probability of small absolute summed traces on disjoint defects. For any proposed family first estimate \(\sum_i E[1-|\tanh(\beta\sum_{S_i} w_p)|]\). If it tends to zero the expected product tends to one too. Even success would still require an odd observable controlling the full neutral contribution. The proof does not exclude overlapping changes with a shared weight removed, other group actions or averaged bounds.

## 2. Separating time slices and the cost of imperfect records

**CITED inspiration.** [Magnetic entropy, §4.1, equation (7)](https://hexagonmath.org/2612.08313v1) divides the relative entropy cost of a change of law among many boundaries. [The extracted lemma](../../../tools/shell-entropy.md) uses local sampling records. The team's existing library entry `separator-overlap.md` already gives the information-to-purity step. The multi-boundary test here is my adaptation.

**CHECKED by hand · information inequality.** Use nats. Let \(X,B_1,\ldots,B_k,Y\) be a Markov chain in this order on standard Borel spaces, with finite relevant mutual informations. The \(B_i\) can be whole separators. Produce joint records \(R=(R_i)\) from \(B=(B_i)\) by any kernel, conditionally independent of \(Y\) given \(B\). Write
\[
 C(R)=D(P_R\Vert\bigotimes_i P_{R_i}),\qquad
 E=C(R)+\sum_i I(Y;B_i\mid R_i).
\]
Then
\[
 k I(X;Y)\le I(B_k;Y)+E. \tag{1}
\]
Indeed, data processing gives \(I(X;Y)\le I(B_i;Y)\le I(R_i;Y)+I(Y;B_i\mid R_i)\) for every \(i\). The chain rule gives \(\sum I(Y;R_i)\le I(Y;R)+C(R)\) since the difference is conditional total correlation. Finally \(I(Y;R)\le I(Y;B)=I(Y;B_k)\). This proof allows randomized correlated records. It pays for their dependence.

**CHECKED by hand · a second error certificate.** In the positive bounded-density setting below, set
\[
 L_y(x)=\frac{dP_{X|Y=y}}{dP_X}(x),\qquad
 S_i(y,b)=\log E[L_y(X)\mid B_i=b].
\]
For each fixed \(y\), let \(f_i(y,R_i)=\log E[\exp S_i(y,B_i)\mid R_i]\), with the expectation under the **unconditional** joint law of \(B,R\). Then (1) also holds with
\[
 E=C(R)+\sum_i E_{Y,B,R}[S_i(Y,B_i)-f_i(Y,R_i)]. \tag{2}
\]
Jensen and the Markov property give \(E S_i(Y,B_i)\ge I(X;Y)\). At fixed \(y\), \(E_{R_i}\exp f_i(y,R_i)=1\). The entropy variational bound gives \(E f_i(Y,R_i)\le I(Y;R_i)\). Sum as before. This argument concerns just the likelihoods of the **inner** variable. It avoids estimating the whole conditional information of a shell. A further option without records is the single error \(E_Y\log E_B\exp(\sum_i S_i(Y,B_i))\) using the unconditional law of \(B\) inside. Apply entropy change of measure to \(B\mid Y=y\) once. Any upper bound on the chosen error suffices.

**CHECKED · failure counts.** If a record fixes a shell except for \(m_i\) spatial links and changing one link changes \(S_i\) by at most \(J\), (2) costs at most \(C(R)+J\sum E m_i\). Unlike an arbitrary Gibbs competitor, conditioning on \(Y\) and averaging recovers the reference law of the failures. For Wilson weights one may take \(J=24\beta\) with full spatial link coordinates. Given the shell, the conditional inside integral depends only on factors touching the inside. Changing one boundary link perturbs at most six plaquettes by at most \(2\beta\) each. The numerator with the positive insertion and the normalizer each pay at most \(12\beta\) in log scale.

## 3. A finite target on the four rectangles

**CHECKED by hand.** Take even \(D\ge10\). Double the four periods of the \(D^4\) torus successively, keeping \(\beta\) fixed. At a given step call the next direction time and let \(A\le(2D)^3\) be the number of spatial sites. Let \(X_0\) be the spatial links at time zero, \(Y\) those at \(D/2\). Put \(k=\lfloor(D-2)/8\rfloor\). For \(1\le n\le4k\) let \(B_n\) be the pair of spatial slices at times \(n,-n\). Integrating the time links slab by slab leaves only adjacent-slice factors. Hence
\[
 X_0,B_1,\ldots,B_{4k},Y
\]
is a Markov chain. Use (1) on each successive group of \(k\) pairs with \(X_j=B_{jk}\) for \(1\le j\le4\). Select an error bound \(E_j\ge0\) for group \(j\), where the inner variable is \(X_j\) and \(j=0,1,2,3\). Iteration gives
\[
 I(X_0;Y)\le \frac{12\beta A}{k^4}
       +\frac{E_0}{k}+\frac{E_1}{k^2}
       +\frac{E_2}{k^3}+\frac{E_3}{k^4}. \tag{3}
\]
For the last cost, condition \(Y\) on all remaining spatial slices. Its own spatial weight is common. The two incident slabs together contain \(6A\) temporal plaquettes, each Wilson factor between \(e^{-2\beta}\) and one. After integrating time links their product lies between \(e^{-12\beta A}\) and one. Relative to normalized spatial weight alone the conditional log density is therefore at most \(12\beta A\). Average relative entropy against that reference dominates mutual information. The first term in (3) vanishes if \(\beta=O(\log D)\).

**CHECKED · connection to the requested number.** Split spatial weights evenly between adjacent slabs. The resulting one-step kernel is symmetric by time reflection. Let \(K\) be its \(D/2\)-step kernel and \(Z=\int K^2\) the period-\(D\) partition function for that rectangle. The joint density of \(X_0,Y\) is \(K(x,y)^2/Z\) with common marginal \(m\). Set \(u=\sqrt m,\ H=K/\sqrt Z\). Jensen on the log of the affinity gives \(\langle u,Hu\rangle\ge e^{-I(X_0;Y)/2}\). Twice applying Cauchy–Schwarz gives
\[
 Z_{\rm doubled}/Z^2=\operatorname{Tr}H^4\ge\langle u,Hu\rangle^4.
\]
Therefore the single-axis log defect is at most \(2I(X_0;Y)\). The four coefficients in the cubic defect are \(8,4,2,1\) by telescoping. On every rectangle it suffices to have
\[
 12\beta A/k^4\le1/6000,\qquad
 \sum_{j=0}^3 E_j/k^{j+1}\le1/6000. \tag{4}
\]
Then each information is at most \(1/3000\) and the cubic defect at most \(1/100\). All four bounds must hold for the same coupling and side. This calculation has even side length as a hypothesis. No parity change or mesh interpolation is implicit.

## 4. Falsification before trying to certify (4)

- **CHECKED · conserved bit.** If every separator and \(Y,X\) reveal the same fair bit, then (1) for a chain consisting of just this bit needs \(E\ge(k-1)\log2\). More generally independent records with very small error cannot reproduce a persistent observable. First try bounding the record covariance of such a mode on two disjoint groups. A purely group-blind proof needs a separate check against weak four-dimensional U(1).
- **CHECKED · the information requirement can overshoot.** On \(N\) states take joint probabilities \(p_{ij}=(1-\epsilon)/N^2+\epsilon 1_{i=j}/N\) with \(0<\epsilon<1\). The symmetric matrix \(K_{ij}=\sqrt{p_{ij}}\) has a constant positive off-diagonal and a larger diagonal. Its fourth trace is at least \((1-\epsilon)^2\) by the constant unit vector. Yet \(I\ge\epsilon\log N-H_{\rm bin}(\epsilon)\) by revealing the mixture bit, where binary entropy is in nats. Its positive real matrix roots retain positive entries because the matrix has one eigenvalue on constants and a smaller positive one on the complement. Thus this is a genuine finite transfer example. Small defect alone cannot bound the proposed information target.
- **ARGUED · first experiment.** In group zero, price a record of only the conditional likelihood in (2). Retaining all adjacent raw slices charges their ultraviolet correlations. With independent exact-or-failed records, the coarse bound needs mean unresolved link count per pair of order \(1/\beta\) or smaller with a small constant. A fixed error per microscopic link is fatal to that estimate. Check the actual log oscillation on one unresolved block before attempting any iteration. No construction of low-cost records or estimate of the needed joint exponential moment is supplied. Section 5 addresses the excess strength of the first information target. The error bound remains open.

## 5. A bounded test that avoids the rare-event obstruction

**CITED and CHECKED.** The library's `prefix-hellinger.md` uses triangular discrimination and `label-recovery.md` gives the sharp affinity comparison below. The latter entry also flags the free photon comparison. I rederive the one-label case and a sign test here. The step added to [the paper's entropy method](https://hexagonmath.org/2612.08313v1) is to project a bounded log test on every separator.

For the short-box opposite slices write \(P=P_{X_0,Y}\), \(Q=P_{X_0}\otimes P_Y\), \(L=dP/dQ\). Define
\[
 z_y(x)=\frac{L(x,y)-1}{L(x,y)+1},\quad
 J=E_P z_Y(X_0)=\tfrac12 E_Q\frac{(L-1)^2}{L+1},\quad
 a=E_Q\sqrt L.
\]
The identity follows by subtracting \(E_Q(L-1)=0\). At fixed \(y\) the same identity applies because \(E_{X_0}L(X_0,y)=1\) almost everywhere. The quotient \((\sqrt L+1)^2/(L+1)\) lies in \([1,2]\), hence \(1-a\le J\le2(1-a)\). In §3 notation \(a=\langle u,Hu\rangle\). Write \(s=\|H\|_{\rm op}\), \(r=\operatorname{Tr}H^4\), \(h=-\log r\). Then \(a\le s\le r^{1/4}\). Testing \(H\) between its row at \(x\) and its column at \(y\) gives \(H^3(x,y)\le s u(x)u(y)\). Multiply by \(H(x,y)\ge0\) and integrate to get \(r\le sa\le r^{1/4}a\). Consequently
\[
 a^4\le r\le a^{4/3},\qquad
 1-e^{-h/4}\le J\le2(1-e^{-3h/4})\le 3h/2. \tag{5}
\]
In §4's mixture \(J\le 2\epsilon\) by total variation, independently of the number of states. This closes the loss in the choice of endpoint statistic. Estimating it is a different problem.

**CHECKED · transporting the bounded test.** In group zero fix \(y\) as a parameter, using the unconditional sampling law to define
\[
 S_i(y,B_i)=E[z_y(X_0)\mid B_i],\qquad
 f_i(y,R_i)=E[S_i(y,B_i)\mid R_i].
\]
Both lie in \([-1,1]\). Since \(e^z\le1/(1-z)=(1+L)/2\), Jensen gives \(E_{R_i} e^{f_i(y,R_i)}\le1\). Markov screening gives \(E S_i(Y,B_i)=J\) under the actual joint law. The proof of (2) now gives
\[
 kJ\le I(X_1;Y)+E_0,\qquad
 E_0=C(R)+\sum_i E[S_i(Y,B_i)-f_i(Y,R_i)]. \tag{6}
\]
One may use any nonnegative upper bound on \(E_0\). If \(R_i\) determines \(S_i\) for all \(y\) except on a record-measurable failure event of probability \(\eta_i\), the charge is at most \(C(R)+2\sum_i\eta_i\). More generally use the expected oscillation for compatible slices. In particular this price is capped at two per failure even if an entire spatial slice is missing. For a record-free version use \(E_Y\log E_B e^{\sum S_i(Y,B_i)}\) as in §2.

Apply (1) or (2) in groups one through three. Equation (3) holds with \(J\) on the left and the new \(E_0\) on the right. One sufficient budget is
\[
 \frac{12\beta A}{k^4}\le\frac1{12002},\qquad
 \sum_{j=0}^3 E_j/k^{j+1}\le\frac1{12002}. \tag{7}
\]
Then \(J\le1/6001\) and \(h\le-4\log(1-J)\le4J/(1-J)\le1/1500\). Use the same four weights to reach \(1/100\). If group zero gets the entire second budget with independent records and exact-or-failed projection, the allowed mean failure probability is \(1/24004\). This is a sufficient allocation, not a prediction of the actual rate. In particular (6) still uses information at the next boundary.

**CHECKED · negative control by a free mode.** On the last rectangle take one transverse Fourier component with momentum \(2\pi/(2D)\) along a doubled spatial direction in the noncompact free Maxwell action. Choose a distinct transverse polarization with zero momentum in that direction. The temporal difference of that component and its one nonzero spatial difference give, after rescaling, the scalar periodic Gaussian action
\[
 \tfrac12\sum_{t\bmod D}\big[(x_{t+1}-x_t)^2+4\sin^2(\pi/(2D))x_t^2\big].
\]
This nonzero mode is gauge invariant in the linear model. It needs no assumption on a zero-mode integral. Invert the tridiagonal precision by solving the homogeneous recurrence off zero. The periodic covariance is proportional to \(e^{-\omega t}+e^{-\omega(D-t)}\), \(0\le t\le D\), with \(\omega=2\operatorname{arsinh}(\sin(\pi/(2D)))\). Thus the correlation at half-period is \(\rho=\operatorname{sech}(D\omega/2)\ge\operatorname{sech}(\pi/2)>11/28\). For the last inequality use \(\pi^2<10\) and bound the cosh series by \(1+5/4+25/96+(125/5760)/(1-5/112)<28/11\).

Represent two correlated standard normals as projections of a rotationally invariant plane Gaussian on lines with oriented angle \(\arccos\rho\). The sign disagreement probability is that angle over \(\pi\), so the product of their signs has joint mean \(c=2\arcsin(\rho)/\pi>1/4\) using \(\pi<22/7\), versus zero under the product law. For any such test of modulus one, Cauchy–Schwarz with weight \(L+1\) gives \(c^2\le4J\). Hence \(J>1/64\) and \(h>1/96>1/100\) by (5), already on one axis. As an independent check for this scalar mode, the precision eigenvalues are \(2(\cosh\omega-\cos(2\pi j/D))\). Factoring over the roots of unity gives determinant \(4\sinh^2(D\omega/2)\) and \(r=\tanh(D\omega/2)\), consistent with the sign obstruction. This computation treats a free mode, without establishing the same estimate for compact interacting U(1).

**ARGUED · first decision.** Use (6) before pricing raw failures in §4. Estimate the oscillation of the projected bounded test caused by a single unresolved physical block, jointly with the dependence of the retained records. A variance or oscillation bound independent of the gauge group must explain where the free-mode obstruction enters. No such nonabelian estimate has been obtained.

## 6. A finite family can replace the three outer groups

**CHECKED by hand, conditional synthesis.** Combine [§5's bounded test](../../../tools/opposite-shell.md) with the [tensor packing argument](../../../tools/projective-packing.md) of [08322, §5](https://hexagonmath.org/2612.08322v1). The resulting [finite family bound](../../../tools/packed-shell.md) has a different price. It only needs a moderately sized approximation of the square roots of the conditional densities and a bound on the accumulated probes. Neither paper asserts this result.

Keep the same \(X_0,Y,L,J\) as in §5, but now use **all** \(k=D/2-1\) separating pairs in one group. For functions \(v_1,\ldots,v_N\) in \(L^2(P_{X_0})\) let \(A(Y)\) be a measurable nearest index to \(\sqrt{L_Y}\) among the pointwise moduli \(|v_a|\), breaking ties by the smallest index. Here \(A(Y)\) is a label, unrelated to spatial volume. Write \(\epsilon^2=E_Y\|\sqrt{L_Y}-|v_{A(Y)}|\|_2^2\). Define the contrast and the trial score by
\[
 t_a=\frac{|v_a|^2-1}{|v_a|^2+1},\qquad
 \tau_a=t_a-\tfrac12 t_a^2-E_{X_0}(t_a+\tfrac12 t_a^2).
\]
This score can be computed from a candidate and the marginal alone. Its oscillation is at most two. Two properties are needed.

1. **Normalization.** The derivative of \(\log(1+t+t^2/2)-(t-t^2/2)\) is \(t(2+t+t^2)/(2+2t+t^2)\), so its minimum is zero at zero. Thus \(E\exp(\tau_a)\le(1+b)e^{-b}\le1\) with \(b=E_{X_0}(t_a+t_a^2/2)\).
2. **Quadratic loss.** At fixed \(y\) put \(u=\sqrt{L_y},v=|v_a|,z=z_y\). Use \(E_{X_0}(u^2-1)=0\) to get
\[
 E_{X_0|y}(z-\tau_a)=
 \tfrac12 E_{X_0}\big[(1+u^2)(z-t_a)^2\big]
 =2E_{X_0}\frac{(u-v)^2(u+v)^2}{(1+u^2)(1+v^2)^2}
 \le2\|u-v\|_2^2.
\]
The last step uses \((1+u^2)(1+v^2)-(u+v)^2=(1-uv)^2\). No lower bound on the candidate's amplitude is needed.

Put \(S_{ia}=E[\tau_a(X_0)\mid B_i]\). Screening gives \(E S_{i,A(Y)}=E \tau_{A(Y)}(X_0)\ge J-2\epsilon^2\). Therefore
\[
 k(J-2\epsilon^2)\le E\max_a\sum_i S_{ia}
 \le\log\sum_a E\exp\left(\sum_i S_{ia}\right). \tag{8}
\]
The second inequality follows by bounding the exponential of the maximum by the sum and applying Jensen. This is usable directly when a fixed candidate has a small joint exponential moment.

For a version using records, set \(f_{ia}=E[S_{ia}\mid R_i]\) and \(d_i=E\max_a|S_{ia}-f_{ia}|\). Bound the first maximum in (8) by its counterpart with \(f\) plus the sum of the pointwise errors. Under the product of the record marginals each exponential of a fixed sum of \(f\)'s has mean at most one by two applications of Jensen and normalization. Restoring the actual record law costs \(C(R)\) by entropy duality. This proves
\[
 J\le 2\epsilon^2+\frac{\log N+C(R)+\sum_i d_i}{k}. \tag{9}
\]
In particular
\[
 24004\,\epsilon^2\le1,\qquad 12002\left(\log N+C(R)+\sum_i d_i\right)\le k \tag{10}
\]
suffice for §5. This estimate uses no terminal information bound. The error must cover the adaptively selected probe.

**ARGUED · where the net would come from.** In the Wilson notation \(\sqrt{L_y(x)}=H(x,y)/\sqrt{m(x)m(y)}\). Treat these as unit vectors in \(L^2(m)\). Suppose they admit a mean square approximation, up to phase, by normalized outputs of \(B\) multilinear patterns on \(s\) inputs of dimensions at most 16. Denote the root mean square error by \(\eta\). The span for each pattern is finite even in this ambient space. A projective \(\delta\)-net gives \(\epsilon\le\eta+\delta\) by the reverse triangle inequality and Minkowski. For fixed \(\delta\) the charge \(\log N\le\log B+O_\delta(s\log(2+s))\) is sublinear in \(k\) if both terms are. Use the explicit binomial inequality on the packing card for finite sizes. A tensor per microscopic link gives no such saving from this count. No low-complexity approximation of the Wilson rows has been demonstrated.

**CHECKED · obstruction to cheap records.** The shell geometry makes the projections highly dependent. For \(i<j\) the tower property and the Markov chain give \(E[S_{ia}\mid B_j]=S_{ja}\). Thus their covariance is exactly \(\operatorname{Var} S_{ja}\). Replacing the two factors by their record projections changes the covariance by at most \(2(d_i+d_j)\), since means are unchanged and each range has length at most two. Centre the projected variables at their range midpoints and compare joint and product record laws. Their product then has modulus at most one, so the covariance costs at most \(\sqrt{2I(R_i;R_j)}\) by Pinsker's inequality. For completeness, coarse-grain to an event attaining total variation. The second derivative of binary relative entropy in its first parameter is at least four, giving the required bound by Taylor's theorem.

For \(m_0\) disjoint ordered pairs, the sum of the pairwise informations is at most \(C(R)\) by grouping the records into pairs and applying the chain rule. Hence even allowing a different fixed probe for each pair,
\[
 \sum_{(i,j)}\max_a \operatorname{Var} S_{ja}
 \le 2\sum_i d_i+\sqrt{2m_0 C(R)}. \tag{11}
\]
Exact independent records force every projected variance beyond the first shell to vanish. With \(m_0=\lfloor k/2\rfloor\), (10) requires the mean on the left to be at most \(2k/(12002m_0)+\sqrt{2k/(12002m_0)}\). A lower bound above this number rules out that budget for that family. It does not rule out (8) or a different choice of probes.

**CHECKED · a small endpoint statistic does not imply this budget.** Let \(X\) be a fair sign, \(B_i=X\) for every \(i\), and let \(Y\) reveal \(X\) with probability \(p=1/2500\), returning an erasure otherwise, with the reveal coin independent. This is a Markov example, not a Wilson model. The likelihood of an erasure against the marginal of \(X\) is one, and a reveal gives values \(2,0\). Thus \(J=p/3=1/7500<1/6001\).

For **every** finite family meeting the first bound of (10), one of the two reveal rows has squared approximation error at most \(1/(24004p)<1/8\). Its selected amplitude has modulus at least \(\sqrt2-1/2>9/10\) on the matching sign and at most \(1/2\) on the other. Thus the two probe contrasts obey \(t_+>-1/9\), \(t_-\le-3/5\). Since \(t-t^2/2\) is increasing there, the score values differ by more than \(39/50-19/162>3/5\). Every separator reveals the sign exactly, so the projected variance exceeds \(9/100\). In (11) take \(m_0=\lfloor k/2\rfloor\). For all \(k\ge2\) the allowed mean under (10) is at most \(6/12002+\sqrt{6/12002}<1/40\). Thus no records satisfy the other half of (10). The example isolates the cost of retaining memory all the way to a rare final readout, even when the average endpoint dependence is small.

**ARGUED · order of tests.** Try one gauge-invariant candidate with overlap on a suspected slow mode and evaluate the variances in (11) before building the full family. If the budget survives, price the mean square error of a representation and the joint exponential moments in (8). Both inputs have to hold on the same four short rectangles. The Gaussian counterexample of §5 shows that a proof applying equally there must fail at some step.

## 7. Verification boundary

**CHECKED · Lean 4.37.1.** [Flip.lean](../../../work/2026-12-26/b02/Flip.lean) and log cover the count consequences given the incidence hypotheses, pairing algebra, scalar bias estimate and finite product bound. [Shell.lean](../../../work/2026-12-26/b02/Shell.lean) and log cover the four-step arithmetic, threshold split and weighted four-axis sum. [Contrast.lean](../../../work/2026-12-26/b02/Contrast.lean) and log check the score identities, cleared square comparisons, bounded-test thresholds and sign implication. [Codebook.lean](../../../work/2026-12-26/b02/Codebook.lean) and log check the trial-score algebra, derivative numerator and its sign factor, and the scalar budget in (10). All four ran with one worker and a 640 MB Lean allocation limit. The printed dependencies of the listed results are only propext, Classical.choice and Quot.sound. Earlier failed drafts are recorded as flip-attempt1.log through flip-attempt3.log. The lattice incidence argument, integrals, information inequalities, spectral identification, asymptotics and examples above are written checks only. No paper’s external proof project or lane theorem was rebuilt.
