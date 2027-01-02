# Which variance must disappear on a Wilson face?

**ARGUED · Recommendation.** Test two complementary statements. Can three fixed conditional rotations remove the fluctuation of a whole colour class of links? How much of the information about the other face persists in the conditional mean after those links are redrawn? There is a positive local answer to the first in the [three-axis argument](../../../tools/circle-redraw.md). The second can dominate even on the Wilson lattice for a winding observable. My first test for the projector itself is the opposite-slice winding correlation in the doubled box. It prices a part of the missing variance using physical measurements.

**CITED · Scope.** The [official problem, pp. 5–6](https://www.claymath.org/wp-content/uploads/2022/06/yangmills.pdf#page=5) asks for a nontrivial quantum theory with positive finite mass threshold for each compact simple group. There is no inconsistency I can identify in that target. One needs to specify the observable fields and short-distance identification when turning it into an operational criterion. The team's `cmtev-skeleton-r1.md` §1 S1a, S1b, S3, S4, S10 and S12 identifies these distinctions. I have not replayed its implications. For S1a fix one construction and its refinement and choose a positive physical upper side \(r\) before the periods or meshes. At cofinally many periods and arbitrarily fine good meshes at each, use the family coupling, and an integer \(3\le D\le\min(r/a,P_{\rm period}/a)\). S1b has different data and a scalar conclusion. Rates, higher fields and a nonzero excitation must refer to the same phase. The inequalities below address only the finite-volume entrance. They use even \(D\) for the half-slab representation. Requiring such a choice can strengthen a given entrance problem.

## 1. Four positive kernels, with no choice of a leading eigenvector

**CHECKED by hand under the transfer assumptions.** Write \(Z_j\) for the Wilson partition function with the first \(j\) axes doubled from \(D\) to \(2D\), at exactly the same bare coupling for \(0\le j\le4\). In the next axis assume the positive self-adjoint transfer \(T_j\) has the rectangular trace formula. On that rectangle take \(K=T_j^{D/2}\) a real symmetric Hilbert–Schmidt kernel on the face with product Haar probability \(dy\), so
\[
Z_j=\int K(x,y)^2\,dx\,dy,\qquad Z_{j+1}=\operatorname{Tr}((K^*K)^2).
\]
These are the usual gluing identities with symmetric boundary weights. Each \(j\) uses its own spatial shape. No common spectrum across shapes is assumed. Use only \(j<4\) for kernels. Set
\[
r(y)=\int K(x,y)^2dx/Z_j,\quad
\psi_y=K(\cdot,y)/\sqrt{Z_j r(y)},\quad F(y)=|\psi_y\rangle\langle\psi_y|.
\]
On zero columns choose any unit vector, irrelevant to \(r\,dy\). In the Hilbert space of Hilbert–Schmidt operators, \(\|F(y)\|=1\), and \(\mathbb E_rF=KK^*/Z_j\). Consequently
\[
V_j:=\operatorname{Var}_r F
=1-\operatorname{Tr}((KK^*)^2)/Z_j^2
=1-Z_{j+1}/Z_j^2 .
\]
Equivalently \(V_j=\mathbb E_{r\otimes r}(1-|\langle\psi_y,\psi_{y'}\rangle|^2)\), by expanding a squared distance. This is the feature identity behind LIBRARY's `label-purity.md`. See the [extension to exterior tests](../../../tools/label-purity-2026-12-24.md). The exact ledger is
\[
16\log Z_0-\log Z_4
=\sum_{j=0}^3 2^{3-j}[-\log(1-V_j)] .
\]
Since \(-\log(1-v)\le v/(1-v)\) for \(0\le v<1\), it suffices that \(V_j\le1/1501\) on the four shapes. Other allocations can also suffice. Conversely, \(2^{3-j}V_j>1/100\) on even one rectangle vetoes that box.

**CHECKED · Observable veto.** Take two trial states on one face, orthonormal in the original metric, and compress \(K^*K/Z_j\) to them by reflected boundary pairings. If the smaller eigenvalue is at least \(b>0\), [the block test](../../../tools/bracket-block.md) gives \(V_j\ge2b(1-b)\). For example at \(j=0\) even \(b=1/1500\) is fatal since \(16\cdot1499>1500^2/100\). Nonorthogonal trials require the corresponding generalized eigenvalue. This calculation needs a bound relative to the **full trace**. It can rule out a chosen box without locating its ground state.

## 2. Two global rotations after sampling the correct law

**CHECKED · Sharp comparison, conditional application.** Fix any measurable sampling map \(Y\) from a finite product of Haar SU(2) groups to the face law \(r(y)dy\). Such a sampler exists for standard Borel spaces, for example by extracting independent uniform numbers from Haar variables and taking conditional quantiles. No regularity or locality follows. Use the same sampler on both sides of each rotation. For \(a=u,v\), draw independent circle angles for the different factors and set \(g'=t_a g\). Put
\[
E_j=\sum_{a=u,v}\mathbb E[1-|\langle\psi_{Y(g)},\psi_{Y(g')}\rangle|^2] .
\]
Each term is the squared distance of \(F\circ Y\) from the corresponding circle-invariant space. This follows from idempotence and invariance of Haar. With \(c=(1+3x)/5,\ x=(\sqrt6-1)/5=|u\cdot v|\), the [optimal pair](../../../tools/two-axes.md) gives
\[
(1-c)V_j\le E_j\le2V_j,\qquad 1-c>5/8 .
\]
Thus \(E_j\le1/2402\) suffices on each rectangle, since \(8\cdot1501\le5\cdot2402\). **CHECKED**. This step charges two projection losses regardless of the number of links. A single common random angle per face would leave relative modes fixed. If \(Y(g)=g\) the law must really be Haar. At large coupling the physical slice generally is not product Haar.

**ARGUED · Kill test.** A uniform upper estimate on \(E_j\) is still needed. The two-sided inequality above proves equivalence up to constants. Even an abelian problem can be sampled by auxiliary quaternions. To distinguish SU(2) one needs the physical action in the estimate on the rotations, for example control of how noncommuting local frames change when a seam is altered. Pure gauge moves fix physical observables. A purely auxiliary parametrization provides no such gain. I would use the test as a diagnostic, without counting the reformulation as progress on S1.

## 3. Three actual rotations before integrating out the exterior

**CHECKED · Variance identity.** Partition the face links into any finite ordered blocks, no two links of a block sharing a plaquette. Singletons always work. Let \(Y\) be the face under the full short-period Wilson measure. Set \(H_b=\mathbb E[F(Y)\mid Y_{\le b}]\), starting at \(H_0=\mathbb E F\). For each block with prefix fixed let \(W_b\) be all lattice links except that block, including the prefix. Conditional on \(W_b\), the new links have product law \(\nu_{W_b}\) of aligned linear tilts, as in [circle-redraw](../../../tools/circle-redraw.md). Write \(m_b(W_b)=\int H_b\,d\nu_{W_b}\). Then
\[
V_j=\sum_b(L_b+R_b),\qquad
L_b=\mathbb E\operatorname{Var}_{\nu_{W_b}} H_b,\qquad
R_b=\mathbb E\|m_b(W_b)-H_{b-1}\|^2 .
\]
Indeed the martingale increments are orthogonal. Split each at its conditional mean on \(W_b\). The cross term vanishes and the conditional mean of \(m_b\) on the prefix is \(H_{b-1}\). Here \(H_b\) integrates out unexposed face variables **before** the local test. The underlying law remains the full Wilson law.

**ARGUED · Use of the new result.** Write \(B_b\) for the expectation of the sum of three squared conditional projection losses of \(H_b\), with angles redrawn independently on links of the block. With the uniform constant \(g_*=\inf_{t\ge0}g(t)\) from the three-axis hand proof, \(g_* L_b\le B_b\le3L_b\), by tensorization and componentwise application to a Hilbert-valued function. Therefore a sufficient condition is
\[
\sum_b(B_b/g_*+R_b)\le1/1501 .
\]
Neither a numerical all-tilt lower bound for the fixed triple nor this Wilson inequality has been obtained. For each block the exact \(L_b\) can instead be used directly. One can test \(R_b\) by taking two independent exteriors conditional on the same prefix and averaging half the squared distance between their \(m_b\)'s. The first useful bound must control the **sum** as the mesh shrinks.

### What gauge invariance buys

**CHECKED by hand · One axis after the exterior average.** Assume the transfer kernel is invariant under simultaneous conjugation on the two faces, as for the Wilson slab by a change of interior variables. Then \(F\) transforms by a unitary action on its Hilbert space, and so do \(H_b\) because each prefix is carried into itself as a set of coordinates. A gauge-projected kernel invariant separately in each face is more than enough. For a fixed unit imaginary \(a\), let \(C_{b,a}\) be the exterior-averaged squared loss of \(H_b\) in a product redraw on the block using that same axis and independent conditional angles. Simultaneous conjugation of **all** links by \(h\) sends axis \(a\) to \(hah^{-1}\), conjugates the staple sums, and preserves both the Wilson law and the norm. It follows that \(C_{b,a}=C_{b,hah^{-1}}\). Averaging \(h\) produces the uniform random axis. Applying the [explicit product comparison](../../../tools/circle-redraw.md) within each exterior, then integrating, gives
\[
C_{b,a}\le L_b\le200 C_{b,a},\qquad B_b=3 C_{b,a}.
\]
In particular \(\sum_b(200 C_{b,a}+R_b)\le1/1501\) suffices. For a fixed exterior the one-axis claim would be false. This explains exactly where the two-direction counterexample stops applying to the physical test. The bound holds for all cutoffs, with no factor from the number of links in one block.

**CHECKED · Which prefixes to test.** If the kernel is invariant under independent gauge transformations on the two faces, \(H_b\) is invariant under all vertex gauge transformations on the exposed links. As long as the exposed graph is a forest its labels lie on a single orbit, by fixing one root per tree and solving outwards. Therefore these prefixes cost zero in both \(L_b\) and \(R_b\). One may order a maximal forest first, using singletons, then add chord links. At the first independent cycle \(H_b\) depends only on the conjugacy class of the cycle holonomy. The full projector is still a function of all the subsequent cycles at the end of the process.

**ARGUED · First falsification experiment.** At any stage take a real square-integrable exterior statistic \(\eta(W_b)\) of nonzero variance, centered conditionally on the prefix. A natural test at the first cycle is the real trace of its path closed using a parallel return path in the exterior in place of the missing edge, centered as above. The ordinary Hilbert-space Cauchy–Schwarz inequality gives
\[
R_b\ \ge\
\frac{\|\mathbb E[(H_b-H_{b-1})\eta]\|^2}{\mathbb E\eta^2}.
\]
Indeed the numerator uses only the conditional mean on \(W_b\). Orthonormal tests in \(L^2\) give additive lower bounds by Bessel. Sum over \(b\) with the rectangle weights. Crossing \(1/100\) vetoes the chosen box. Small correlations with a few probes alone do not bound \(R_b\) from above. No physical data have been inserted.

### A winding-loop test on the actual Wilson law

**CHECKED by hand.** Choose a straight even once-winding spatial loop on the face as the first cycle. Reveal the path first, then its closing link, before other links. Let \(h\) be half its trace, \(v=\mathbb E_{Z_j}h^2\) and \(\ell=\mathbb E_{Z_j}\operatorname{Var}(h\mid W_b)\). Let \(c\) be the product expectation of the two matching loops on opposite faces, distance \(D\), in the **doubled** rectangle \(Z_{j+1}\). Put \(P=1-V_j\). The [winding calculation](../../../tools/label-purity-2026-12-24.md) gives
\[
v\ge1/4,\qquad \ell\le2(48+4\log24+6\log\beta)/\beta,\qquad
(100\cdot 2^{3-j}-1)c>v\ \Longrightarrow\ \text{box rejected}.
\]
Center symmetry kills the prefix mean of \(h\). Reflection writes the trace as the dot product of conditionally independent, identically distributed unit quaternions. Replacing the closing link by a three-link detour costs at most twice one plaquette action in squared error. This proves that redrawing the link or redrawing everything outside this loop with equal probabilities loses a uniform gap even after common information is removed.

For the actual projector increment \(X=H_b-H_{b-1}\), the relation to the doubled box is exact:
\[
Pc=\|\mathbb E_{Z_j}hX\|^2\le v V_j,\qquad
\sqrt{Pc}\le\sqrt{\ell L_b}+\sqrt{(v-\ell)R_b}.
\]
The first equality follows by expanding on independent copies via the kernel overlap. The inequality on the right uses the orthogonal splitting for \(W_b\). Thus the detour isolates what a nonzero measured \(c\) would charge to the exterior. There is no inference from \(v\ge1/4\) to a nonvanishing \(c\). There is also no upper bound on the other modes from a small \(c\). All these claims concern the specified updates and probes.

### An auxiliary example with known projector variance

**CHECKED · Veto for deleting the residual.** Let \(B\) be Haar SU(2), \(Q\) independent with density proportional to \(e^{t\operatorname{Re}Q}\), and \(Y=QB\). The marginal \(Y\) is Haar for all \(t\). The conditional law given \(B\) is a right translate of a single tilt. For \(h(Y)=\operatorname{Re}Y\),
\[
\operatorname{Var}h=1/4,\qquad
\mathbb E[h\mid B]=m(t)\operatorname{Re}B,\qquad
R=m(t)^2/4,\quad L=(1-m(t)^2)/4,\quad m(t)=\mathbb E\operatorname{Re}Q .
\]
Isotropy gives the moments and \(m(t)\to1\) by concentration at the pole. More generally for any continuous Hilbert-valued \(F\) on the compact group, uniform continuity gives \(\mathbb E\|F(QB)-F(B)\|^2\to0\). Hence \(L\to0\) and \(R\to\operatorname{Var}_{\rm Haar}F\). This also occurs for normalized kernel-column projectors. For example take \(K(x,y)=1+\operatorname{Re}(xy^{-1})/2\). It is strictly positive, is a positive operator by the quaternion dot product, and has constant squared column norms. Its eigenvalues are \(1\) once and \(1/8\) four times by spherical symmetry. Therefore \(V=1-(1+4/8^4)/(1+4/8^2)^2=131/1156\), independent of the auxiliary tilt. [Lean](../../../work/2026-12-24/b00/Veto.lean) checks this arithmetic. The residual alone can dwarf the entire allowance. This example tests the conditional argument with an artificial exterior coupling.

## 4. What has been verified

**CHECKED by hand.** The sharp angle calculation, the operator sweep limit and the conditional identities are written proofs with the stated external inputs. The [flat finite-group control](../../../tools/flat-count-normalization.md) separately shows how an order-one defect remains after all extensive factors cancel, even with trivial centre. It is another veto for a proposed proof from flatness alone.

**CHECKED in Lean 4.33.1, single worker.** [Minimax inequalities](../../../work/2026-12-24/b00/Checks.lean) with output, [rotation and block algebra](../../../work/2026-12-24/b00/Three.lean) with output, [projection, budget and counting algebra](../../../work/2026-12-24/b00/Transfer.lean) with output, [random-axis and veto inequalities](Veto.lean) with output, and [winding-loop inequalities](../../../work/2026-12-24/b00/Winding.lean) with output. These files import Init. The printed dependencies are confined to the usual propositional extensionality, choice and quotient axioms or fewer. The file with the budget has a linter warning about extra order assumptions on a telescoping equality. The early failed attempt hit a Lean memory limit with a larger import. The smaller import allowed the checks to proceed. A first attempt at the reflection inequality failed in the arithmetic tactic. Using the squares of the centered diagonal entries gave the successful proof. Failed runs are excluded from the statement count.

**ARGUED · Remaining work.** None of the representation decompositions, probability limits, Hilbert-space identities, Wilson transfer inputs, or continuum theorems has been kernel-checked in this run. No library theorem has been promoted to a locally certified mass-gap result.
