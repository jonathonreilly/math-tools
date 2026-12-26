# Which parts of the Wilson trace can these methods see?

**ARGUED** Keep the Clay goal for every compact simple group. Start with a nontrivial, identified full-field SU(2) vacuum phase in four dimensions. Ask whether the *connected propagation of gauge-invariant states* admits a uniform decomposition with a small tail. An adjoint contraction is useful only if one also controls the coefficient cost and the invariant part left over. Sections 2–3 give actual tests of these requirements. They do not establish the missing bound.

**CITED** The local references are the supplied revision of *cmtev-skeleton-r1*, §0, S1a, S1b, S1f, S3 and S9–S12, and *gap-obstruction-inventory*, G1–G5, W10 and N3. The skeleton describes a proposal with outstanding checks. In particular I have not verified the continuum construction, replayed the team's Lean developments, or used numerical comparisons as theorems.

## 1. The target and an exact diagnostic

**CITED** On the full-trace route S1a, fix one construction and refinement, then a physical \(r>0\) independent of period and cutoff. For cofinally many periods \(P\), at arbitrarily fine jointly admissible meshes \(a\) for each such \(P\), seek some integer \(3\le D\le\min(r/a,P/a)\) giving \(\Phi\le1/100\). Use the specified positive coupling at that pair on **both** untwisted boxes, Haar probability per link, one factor \(\exp[-\beta(1-\operatorname{Re}\operatorname{tr}(U_p)/2)]\) per geometric plaquette. The dyadic implication and the continuum conclusion have further hypotheses. S1b uses a different trajectory and infinitely many successful cutoffs. Its stated S9 conclusion concerns a scalar hierarchy. Agreement of leading asymptotics alone does not identify the two trajectories.

**CHECKED** In one already constructed phase with \(H\ge0\) and \(H\Omega=0\), the bound \(\langle v,e^{-\tau H}v\rangle\le q\|v\|^2\) for one \(\tau>0,\ 0<q<1\), on a dense linear subspace of \(\Omega^\perp\), extends by continuity. A nonzero spectral projection there below \(-\log(q)/\tau\) contradicts it. This is the direct S1f test. The phase, a total class of fields and a nonzero excitation must actually exist. A trace additionally sees multiplicities and sectors that local tests may miss.

**CHECKED** Put \(Z_j=Z((2D)^j\times D^{4-j})\), meaning \(j\) doubled directions. With transfer in the next direction, assume a positive transfer \(T_j\) with \(Z_j=\operatorname{Tr} T_j^D\), \(Z_{j+1}=\operatorname{Tr}T_j^{2D}\). This is the rectangular input of S10. For the positive eigenvalues write \(E_i=-D\log(\lambda_i/\lambda_0)\) and \(A_j(t)=\sum_{i\ge1}e^{-tE_i}\), removing just one top eigenvalue and counting multiplicities. Then
\[
 \Phi=16\log Z_0-\log Z_4=\sum_{j=0}^3 2^{3-j} b_j,\quad
 b_j=2\log(1+A_j(1))-\log(1+A_j(2)).
\]
Since \(0\le A_j(2)\le A_j(1)\), one has \(\log(1+A_j(1))\le b_j\le2A_j(1)\). All four \(A_j(1)\le1/3000\) suffice.

**CHECKED** A diagnostic from [paired witnesses](../../../tools/paired-witnesses.md) and [unequal mollifiers](../../../tools/piecewise-mollifiers.md) follows. If the box fails and all \(A_j(1/2)\le M\) uniformly for \(M\ge1\), some \(A_j(1)>1/3000\). Above \(\Lambda=2\log(6000M)\), the time-one mass is at most \(1/6000\). In one of the first \(N=\lceil\Lambda\rceil\) unit bands \(I\) the mass is \(>1/(6000N)\). Cauchy–Schwarz gives
\[
 \left(\sum_{E_i\in I}e^{-E_i/2}\right)
 \left(\sum_{E_i\in I}e^{-3E_i/2}\right)>(6000N)^{-2}.
\]
The same band matters. The shorter-time bound is open and positivity need not give a useful opposing estimate. With \(m\) excitations at \(\log m\), time-one mass is one while time-half mass grows like \(\sqrt m\). Every fixed low-energy test eventually misses this example. It is a transfer spectrum example, with no claim that it comes from Wilson theory.

## 2. Two loops

**CHECKED** The word test in [polynomial shifts](../../../tools/shift-commutators.md) can force commutators in free Lie expressions. The Wilson measure has no such shift symmetry established here. The following calculation instead tests an actual word and uses [ordered products](../../../tools/damped-unitaries.md), a separate extension of degree control. Related library entries are *staple-commutator* for crossed endpoint data and *line-holonomy* for a full spin sum. Here both endpoints may see the same links, with a restriction on the number of coordinates in each interaction.

### What fails at the cutoff

**CHECKED** Identify SU(2) with unit quaternions. Write \(U=(u,a),V=(v,b)\), real and vector parts, and \(R_U=\operatorname{Ad}U\) on \(\mathbb R^3\). For the based commutator set
\[
 W=1-\operatorname{Re}(UVU^{-1}V^{-1})=2|a\times b|^2
  =b^t(I-R_U)b.
\]
The first equality after the definition follows from \(\tfrac12|UV-VU|^2\). For every \(\xi\),
\[
 \|(R_U-I)\xi\|^2+\|(R_V-I)\xi\|^2\ \ge\ W\|\xi\|^2 .
\]
Indeed \(\|(R_U-I)\xi\|=2|a\times\xi|\) by quaternion multiplication. Rotate a unit \(\xi\) to \(e_3\), write \(a=(x,y,z), b=(u',w,t)\), \(X=x^2+y^2,\ Y=(u')^2+w^2\). The slack divided by two is
\[
 2(X+Y)-|a\times b|^2
 =2(1-|b|^2)X+2(1-|a|^2)Y+(yt+zw)^2+(zu'+xt)^2
  +3XY+(xu'+yw)^2.
\]
[Holonomy.lean](../../../work/openai/b34/Holonomy.lean) checks the expansion and the distance calculation over the rationals. The distance identity before using the unit norms is the parallelogram identity. All polynomial equalities extend to real coordinates.

**CHECKED** This test loses strength on any bounded number of fixed elementary plaquettes. On a periodic cube with \(n=D^4,\ D\ge3\), restrict every link to angle \(\le\beta^{-1/2}\), \(\beta\ge1\). Its Haar mass is at least \(c\beta^{-3/2}\), \(c=8/(3\pi^3)\), by integrating \(2\sin^2\theta/\pi\) and using \(\sin\theta\ge2\theta/\pi\). Each plaquette angle is at most \(4/\sqrt\beta\) by the spherical triangle inequality. With \(4n\) links and \(6n\) plaquettes,
\[
 F=-\log Z\le 4n\big(\tfrac32\log\beta-\log c\big)+48n .
\]
The second derivative of \(F\) is minus the variance of total action, so \(F'\le F/\beta\) since \(F(0)=0\). By symmetry,
\[
 E(1-\operatorname{Re}U_p)=F'/(6n)
 \le (\log\beta+8-\tfrac23\log c)/\beta .
\]
The squared operator norm of \(R_{U_p}-I\) is \(4\sin^2\theta\le8(1-\cos\theta)\). Summing this bound also allows arbitrary transports to the base and a configuration-dependent unit direction. Thus no fixed positive lower bound is possible this way. This argument neither assumes independent plaquettes nor covers a growing collection or a singular change of measure.

### A bound that survives on long loops

**CHECKED** In a four-dimensional periodic Wilson box of periods at least three, take two based loops \(U,V\) with \(k\) selected links apiece. Require that the selected links be distinct, each occur exactly once in its own loop and never in the other, and no plaquette contain two of the \(2k\) links. Two straight winding loops in different directions work upon omitting the two links touching their common base on each loop. For equal periods this gives \(k=D-2\). Condition on all unselected links.

Every selected link then has its own independent Haar tilt. The six staples contribute a linear form \(\beta\operatorname{Re}(gS)\) with \(|S|\le6\). A fixed rotation gives density proportional to \(e^{\kappa x}\sqrt{1-x^2}\,dx\) for the real part \(x\), with uniform imaginary axis, \(0\le\kappa\le6\beta\). If \(S=0\) use the unrotated link. Write \(K=4+6\beta\). Conjugation invariance and the rotation trace give the mean adjoint of a centered link as \(\rho I,\ \rho=(4E x^2-1)/3\).

The tilt increases \(E x^2\) from \(1/4\), since the tilt of \(|x|\) by \(\cosh(\kappa|x|)\) has nonnegative covariance with \(x^2\). With \(s_0=E(1-x^2)\), integration of the derivative of \(x(1-x^2)^{3/2}e^{\kappa x}\) gives
\(3=4s_0+\kappa E[x(1-x^2)]\le(4+\kappa)s_0\).
Thus \(0\le\rho\le1-4/K\). Fixed rotations and link inversions preserve this mean norm.

Let \(f\) be a scalar square-integrable function, conditionally a sum of functions each involving at most \(s\) selected links from the first loop and at most \(s\) from the second. Other dependence is unrestricted. Set
\[
 \epsilon=4^s e^{-3k/(2K)}.
\]
If \(\epsilon<1\), then under every such exterior
\[
 \boxed{\displaystyle E[W |f|^2]\ \ge\ \tfrac34(1-\epsilon)^2 E|f|^2.}
\]
Indeed condition also on the second loop's links. In [the product estimate](../../../tools/damped-unitaries.md) take \(t=1/2\), both orders \(s\), and vector \(bf\). This bounds \(|E[|f|^2 b^t R_U b]|\) by \(\epsilon E[|b|^2|f|^2]\). Now hold the first loop fixed and apply the same estimate to \(e_j f\) on the second for three standard basis vectors. Since \(4|b|^2=3-\operatorname{Tr}R_V\), the claim follows. For vector \(f\) apply it componentwise. Combining with the preceding pointwise inequality gives a direction bound even for vectors depending on both loops.

**CHECKED** If \(P\) projects onto those two degree ranges, \(\alpha=\|(I-P)f\|_2/\|f\|_2\), and \(c_*=\tfrac34(1-\epsilon)^2\), the square root of the normalized left side is at least
\[
 \max\{0,\sqrt{c_*}\sqrt{1-\alpha^2}-\sqrt2\,\alpha\}.
\]
Use the reverse triangle inequality and \(0\le W\le2\). For \(D/\beta\to\infty\) and \(s=o(D/K)\) the coefficient \(c_*\to3/4\). In U(1) the commutator is identically one as a group element and the corresponding \(W\) vanishes. The SU(2) argument also works with a changed staple count in other dimensions. It does not select the four-dimensional dynamics.

### A gauge-invariant failure test

**CHECKED** Even the centered adjoint character can have almost no mass at low interaction order. Condition as above for one winding loop, \(R_U=\prod_i R_i\) with fixed rotations absorbed. For each \(i\) the mean is \(\rho_i O_i\) with \(O_i\) orthogonal. The centered matrix has mean squared action \((1-\rho_i^2)\|v\|^2\) on every vector \(v\). Expand into mean and centered terms. Orthogonality across different coordinate subsets and successive conditioning give
\[
 \|\Pi_s R_U\|_{L^2(\mathrm{Frob})}^2
  =3\,\Pr\{\textstyle\sum_i B_i\le s\},\qquad
 B_i\ \text{independent Bernoulli of means }1-\rho_i^2 .
\]
Thus \(\|\Pi_s\operatorname{Tr}R_U\|_2^2\le9\Pr(\sum B_i\le s)\). The count has mean at least \(4k/K\) and variance at most its mean. This probability vanishes for \(k/K\to\infty,\ s=o(k/K)\).

The denominator stays large. Write \(\chi_j(\theta)=\sin((j+1)\theta)/\sin\theta\), so \(\operatorname{Tr}R_U=\chi_2(U)\) and \(\chi_2^2=1+\chi_2+\chi_4\). **CITED** Use the SU(2) symmetric powers and Schur's lemma as in the library's *line-holonomy*. **CHECKED** The normalized character of dimension five is an average of a triple of adjacent phases and a pair. Their absolute averages are \(|1-\tfrac43\sin^2\theta|\) and \(|\cos\theta|\), both \(\le1-\tfrac12\sin^2\theta\). This also works for the triple alone. Therefore
\[
 E|\operatorname{Tr}R_U|^2\ge 1-8(1-3/(2K))^k .
\]
Centering removes only the degree-zero part, already small. This is a test on an actual gauge-invariant function, not an assertion about its coefficient in the transfer trace.

**ARGUED** The next calculation worth doing on a proposed expansion is to bound the squared coefficient mass of these high-order terms *after* summing cancellations. Test a winding character before summing over all spins. A singlet that propagates independently need never see \(W\). Even uniform control of both-loop directions would leave that possibility. This is the limitation behind the G5 warning in the obstruction inventory.

### A direct test of the box ratio

**CHECKED** Here is a way to falsify a proposed use of the compression *on the actual partition ratio*. For one of the four doublings draw two independent copies of the smaller rectangle. For a time cut \(c\) reconnect the temporal links across that cut to the opposite copy, with each link variable kept at its original starting site. Write \(r_c\) for the new Boltzmann weight divided by the old one. The two sheets now form one rectangle with time period \(2D\). Haar measure is unchanged. Only the spatial edges at the far ends of crossing plaquettes change sheets in the action. Thus
\[
 E r_c = q = Z_{j+1}/Z_j^2,\qquad 0<q\le1,\qquad b_j=-\log q .
\]
For deterministic \(w_c\ge0,\ \sum_c w_c=1\), set \(H=1-\sum_c w_c r_c\), so \(E H=1-q\). A bound \(E H\le1/1501\) on each rectangle would suffice, since \(b_j\le1/1500\).

Suppose a proposed decomposition is
\[
 H = e+\sum_\nu \langle a_\nu,M_\nu b_\nu\rangle,\qquad
 E|e|\le A,\qquad \sum_\nu\|a_\nu\|_2\|b_\nu\|_2\le C .
\]
Each \(M_\nu\) is an ordered product through at least \(k\) selected independent links as above, each read once, in a nontrivial irreducible representation. Allow exterior unitary matrices between them, and condition on a fixed choice of exterior for each term. Each endpoint has interaction order \(\le s\) on that term's selected links. Any dimension \(\ge2\) splits its phases into pairs and, for odd dimension, one triple. The preceding character estimate bounds each mean norm by \(1-3/(2K)\). Apply compression and then Cauchy–Schwarz in the exterior. For any scalar \(|Y|\le1\) depending on at most four links,
\[
 |E(HY)|\le A+4^{s+4}e^{-9k/(16K)} C .
\]
Indeed multiplication of one endpoint by \(Y\) adds at most four to its interaction order and cannot increase its norm. The same argument at \(Y=1\) saves the extra factor \(4^4\).

**CHECKED · obstruction for a single cut.** Take \(Y\) equal to the original normalized trace of a plaquette crossing the chosen cut. In the reconnected rectangle this old word has an unpaired endpoint. A gauge transformation equal to \(-I\) there and identity elsewhere changes its sign. Thus \(E(r_cY)=0\), and \(E(HY)=EY\to1\) uniformly as \(\beta\to\infty\). For a rectangular box the pressure estimate in §2 bounds the mean action in any given orientation by at most six times its bound on the overall average, by translation invariance and nonnegativity. The obstruction also holds after averaging \(H\) over the original gauge group, because \(Y\) is invariant there. For \(k=D-O(1)\), \(\beta=O(\log D)\) tending to infinity and \(s=o(D/K)\), a polynomial \(C\) and a small absolute residual \(A\) cannot give such a decomposition.

**CHECKED · even after mixing the cuts.** Before any further gauge averaging, let \(c\) have largest weight. Take \(Y_c\) equal to the trace divided by two of the *new* crossing plaquette at that cut. Under the original measure and under every other reconnection its expectation is zero by the same endpoint sign change. Under the matching reconnection it has mean \(m\to1\). Hence
\[
 \max(|EH|,|E(HY_c)|)=\max(1-q,w_c q m)\ge m/(D+m)
\]
for \(m>0\), by \(w_c\ge1/D\). This excludes exponential smallness of the displayed absolute budget even for the averaged ratio. A single plaquette loses a factor of order \(D\) here.

### A sparse test against every mixture of cuts

**CHECKED** One can remove even the loss of a factor \(D\) in this obstruction. It is important here that the decomposition is of the original \(H\) before any extra gauge averaging. Take \(D\) large, choose one spatial direction of period \(L_1\) and let the other two have periods \(L_2,L_3\). Put
\[
 N=\lfloor L_1/2\rfloor L_2L_3,\quad h=\lceil16\log D\rceil\le N,\qquad
 \eta_\beta=(\log\beta+8-\tfrac23\log(8/(3\pi^3)))/\beta .
\]
For \(\beta\ge1\) and \(15h/N\le 9/(32K)\), every decomposition above satisfies
\[
 \boxed{\displaystyle
  1-1/D-12\eta_\beta\ \le\ A+4^s e^{-9k/(32K)} C .}
\]
In particular mixing deterministic cut positions cannot make the absolute error budget small at polynomial \(C\), \(k=D-O(1),\ s=o(D/K)\), \(\beta=O(\log D)\) tending to infinity. The argument consists of two separate estimates.

**Distinguishing the path laws.** For each possible cut use new crossing plaquettes going from sheet one to sheet two. In the chosen spatial direction use the edges \((0,1),(2,3),\ldots\) at every transverse coordinate. These give \(N\) templates at each cut. They use disjoint links across the entire collection. Temporal edges start in sheet one at the specified time, near spatial edges are in sheet one, and far spatial edges are in sheet two one step later. Within one cut even the far endpoints of different templates are disjoint.

Sample \(h\) templates uniformly without replacement per cut, independently across cuts. Let \(Y\) indicate that **every** cut's sample average of the new normalized plaquette traces is at most \(1/2\). Under the original law at a fixed cut, independent center flips at one far endpoint per template randomize the signs without changing the law. For any fixed sample the probability that its mean exceeds \(1/2\) is at most \(e^{-h/8}\). Indeed averaging \(e^{t\sum X_i}\) over these signs gives \(\prod\cosh(tX_i)\le e^{ht^2/2}\) for \(|X_i|\le1\), then take \(t=1/2\). A union bound gives \(E Y\ge1-1/D\).

Under the law with cut \(c\) reconnected, the sample at \(c\) consists of true plaquettes. Each has expected action at most \(6\eta_\beta\) by the rectangular pressure estimate. If \(Y=1\), their average action is at least \(1/2\). Markov's inequality gives \(E(r_c Y)\le12q\eta_\beta\), without any independence under the new law. Thus \(E(HY)\ge1-1/D-12\eta_\beta\) for every sample, using \(\sum w_c=1,\ q\le1\).

**Cost of reading the samples.** Fix one term with \(k_\nu\ge k\) selected links. If the sample touches \(J\) of them, multiplying one endpoint by \(Y\) raises its order by at most \(J\). Compression bounds the cost relative to the product of endpoint norms by \(4^s 2^J e^{-9k_\nu/(16K)}\). At most \(k_\nu\) templates meet those links, by disjointness. If \(X\) of these templates are sampled then \(J\le4X\). Any prescribed \(b\) such templates are all sampled with probability at most \((h/N)^b\), by falling factorials on each cut. Expanding the product of \(1+15\mathbf1_{\text{sampled}}\) over the touched templates yields
\[
 E_{\rm sample}2^J\le E_{\rm sample}16^X
 \le(1+15h/N)^{k_\nu}\le e^{15hk_\nu/N}.
\]
This spends at most half the exponential gain. Average over the samples **after** bounding each term, then sum the coefficient costs. The absolute residual still costs only \(A\). This proves the boxed bound. No one sample must work simultaneously for all possible decompositions. The [abstract test](../../../tools/sparse-mixture-test.md) applies whenever support overlap has a comparable cost.

**ARGUED** These obstructions concern a proposed representation of a random variable, not the size of its mean. They explain why taking absolute errors on the raw cut can be ruinous. A better target is the kernel after integrating out the interior, where rare changes of path weight can cancel before estimating the error.

## 3. Relative truncation across a slab

**CHECKED** The [block estimate](../../../tools/relative-block-truncation.md) suggests grading local approximations by cost. The correct path law can be obtained without any independence approximation. Let \(K(x,y)=\int W(x,y,z)\,dz\) be a nonzero Hilbert–Schmidt kernel with \(W\ge0\), using reference measures with conditional integrals well-defined. Here \(W\) denotes the path weight. Replace it by \(W\prod_i(1+e_i)\) to obtain \(B\). Use the probability law
\[
 d\nu=\frac{K(x,y)W(x,y,z)}{\|K\|_{HS}^2}\,dx\,dy\,dz.
\]
It integrates out a second path with the same ends. Jensen conditioned on the ends gives
\[
 \delta:=\|B-K\|_{HS}/\|K\|_{HS}\le
 \big\|\prod_i(1+e_i)-1\big\|_{L^2(\nu)}.
\]
Suppose the finite list is adapted to a filtration \(\mathcal F_i\) with \(E_\nu(|e_i|^2\mid\mathcal F_{i-1})\le\eta_i^2\) for deterministic \(\eta_i\). Each error subset has squared norm at most the product of its squared budgets by conditioning on its last index repeatedly. Thus \(\delta\le\prod_i(1+\eta_i)-1\). If also \(E_\nu(e_i\mid\mathcal F_{i-1})=0\), the partial products form a mean-one martingale and
\[
 \delta^2\le\prod_i(1+\eta_i^2)-1 .
\]
Indeed the second moment at each step grows by a factor at most \(1+\eta_i^2\). Centering under a different law is insufficient.

**CHECKED** If \(\|B-R\|_{HS}\le\alpha\|B\|_{HS}\) with rank at most one, let \(v=\delta+\alpha(1+\delta)\). The factor \(1+\delta\) permits signed approximants. Then \(\|K-R\|_{HS}\le v\|K\|_{HS}\). For a reflected slab \(A=K^*K\) giving the required traces \(Z_j=\operatorname{Tr} A,\ Z_{j+1}=\operatorname{Tr} A^2\), its largest normalized eigenvalue is at least \(1-v^2\) by projection onto the range of \(R\). Hence \(b_j\le-2\log(1-v^2)\le2v^2/(1-v^2)\) when \(v<1\). With \(v\le1/55\) on each rectangle, \(\Phi\le30/3024<1/100\). The library's *slab-purity* uses deletion. The change here allows signed, adapted products inside the path integral. A suitable uniform rank-one fit is open.

### What one link already costs

**CHECKED** Here is a two-sided degree test for the relative norm above. For \(x=\operatorname{Re}g\), set \(d\mu=(2/\pi)\sqrt{1-x^2}\,dx\) on \([-1,1]\), \(w=e^{-\kappa(1-x)},\ Z=\int w\,d\mu,\ \kappa\ge1\). In a half-slab, a selected interior link whose full staple is in that half has conditional law \(w\,d\mu/Z\) after rotation, given everything else. For every polynomial \(q\) of degree at most \(m\),
\[
 E_{w\,d\mu/Z}|q/w-1|^2
 \ \ge\ 1-\frac{5\,11^{2m}e^{-\kappa}}{Z}.
\]
This also holds for a polynomial of total degree \(m\) in the four real link coordinates by averaging the axis at fixed \(x\). Odd imaginary powers average to zero, and even total imaginary degree \(2h\) contributes a multiple of \((1-x^2)^h\). Jensen decreases the error.

To prove the bound write \(J=\int |q|^2/w\,d\mu\). Normalize the interval \([-1/2,0]\) by \(y=4x+1\). There \(w\le e^{-\kappa}\), and \(d\mu(x)\ge(\sqrt3/8)d\mu(y)\). Hence the sum of squares of the coefficients of \(q((y-1)/4)\) in the orthonormal basis \(\chi_j(\arccos y)\) is at most \((8/\sqrt3)e^{-\kappa}J\). Orthogonality follows by integrating the sines against \(2\,d\theta/\pi\). The basis polynomials satisfy \(P_0=1,\ P_1=2y,\ P_{j+1}=2yP_j-P_{j-1}\), so \(|P_j(y)|\le11^j\) on \([-5,5]\). Extending back to the full interval by Cauchy–Schwarz gives
\[
 |\textstyle\int q\,d\mu|^2\le\|q\|_\infty^2
 \le \frac{8}{\sqrt3}\frac{121}{120}11^{2m} e^{-\kappa}J
 < 5\,11^{2m}e^{-\kappa}J
\]
for \(J>0\). Complete the square in \(\sqrt J\) in \(1+(J-2\operatorname{Re}\int q\,d\mu)/Z\). For \(J=0\) the conclusion is immediate.

Restricting the angle as in §2 gives \(Z\ge c e^{-1/2}\kappa^{-3/2}\). Any fixed relative error strictly below one thus needs \(m\ge(\kappa-\tfrac32\log\kappa-O(1))/(2\log11)\). Equal staples give \(\kappa=6\beta\). Nearby configurations have positive measure at each finite cutoff, so this matters for bounds uniform in the exterior. This lower bound applies to that particular relative approximation, without ruling out direct approximation of the integrated kernel.

**CHECKED** Linear degree actually suffices at fixed accuracy. Take \(q=e^{-2\kappa}\sum_{j=0}^m(\kappa(1+x))^j/j!\). The pointwise relative shortfall is a Poisson upper tail of mean \(\lambda=\kappa(1+x)\le2\kappa\), at most \(e^{2\kappa}2^{-(m+1)}\) by the expectation of \(2^N\) for \(N\) Poisson. With \(B_0\) original plaquette factors and \(0<\eta<1\), taking
\[
 (m+1)\log 2\ge 2\beta+\log(B_0/\eta)
\]
for each one makes the relative shortfall of the entire nonnegative product at most \(\eta\) by the union bound. The number of terms and the effective rank can still be enormous. This approximation also works in U(1). It pays the truncation cost only.

## 4. Two quick rejections

**CHECKED** For [compensated marks](../../../tools/compensated-mark.md), let \(e_D\) be the mean action per plaquette. At fixed \(D\),
\[
 \partial_\beta\Phi=96D^4(e_{2D}-e_D),\qquad\Phi(0)=0.
\]
Integration needs the volume-scaled difference on the whole interval or a separate starting bound. Independent Euler factors have no immediate analogue. For example, at zero coupling fix all links except one shared by two plaquettes to the identity. Both normalized trace insertions then equal the real part of that link. Their conditional covariance is \(1/4\) by spherical symmetry. This is a conditional failure, compatible with unconditional independence when each plaquette has a private Haar link. The identical U(1) experiment gives \(1/2\).

**CHECKED** For [matched damping](../../../tools/matched-damping.md), test the character kernel \(\sum_{j\ge1}r^{2j}\chi_j(g)\chi_j(h)\), \(0<r<1\). A mode with self costs \(a^2,b^2\) and mixed gain \(2\gamma ab\) has nonpositive net gain for all \(a,b\) exactly when \(|\gamma|\le1\). Even with this sign, a missing diagonal costs \(r^2/(1-r^2)\) on average under Haar by orthogonality. At the identity it costs \((1+r^2)/(1-r^2)^3-1\) by summing \((j+1)^2 r^{2j}\). Both diverge when damping is removed. This rejects the version that drops the diagonal without a compensating term. It gives no assertion that the Wilson action itself has this kernel.

## 5. Scope of the checks

**CHECKED** [Budgets.lean](Budgets.lean) checks the scalar slack in the compression and fibre steps, telescoping, and three integer comparisons. [Holonomy.lean](Holonomy.lean) checks two quaternion polynomial identities. [Sampling.lean](../../../work/openai/b34/Sampling.lean) proves the falling-product comparison and the weighted expansion inequality by induction. A true bit requests inclusion and a false bit leaves the template unconstrained. With \(m\) candidate templates, the function on masks counts joint inclusions among the equally likely samples. Dividing the last theorem by the number of samples times \(N^m\) gives the expected cost bound. The correspondence between these counts and Wilson observables is a hand argument. [Endpoint.lean](../../../work/openai/b34/Endpoint.lean) checks the separate polynomial certificate in the zero-free-region paper. Kernel logs are Budgets, Holonomy, Sampling and Endpoint. An initial failed arithmetic tactic was replaced by comparisons after clearing positive denominators. All integrals, operator estimates, counterexamples, transfers to real coefficients and uses of cited theory here are hand arguments. No paper or physical mass-gap theorem has been formalized here.
