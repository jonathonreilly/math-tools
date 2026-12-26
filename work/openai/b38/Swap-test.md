# A test on the four Wilson rectangles

**ARGUED · Verdict.** Two methods from family 034 suggest testing the antisymmetric part of a half-box kernel and looking for the *same* compensating measure on exceptional events. I get a negative result for one concrete way of providing that measure. Even a field-dependent choice of individual raw replica exchanges cannot transport appreciable mass on the even boxes at weak coupling. The argument below allows additional arbitrary link replacements on up to a quarter of one spatial slice's link count in a fixed direction. Gauge alignment or general changes of variables fall outside the test. No bound on the Yang–Mills mass gap follows.

**CHECKED · Scope.** The integral identities, estimates and examples below are hand derivations. The linked Lean files verify the stated algebra and a discrete crossing implication. They do not formalize the integrations, analytic inequalities, component construction or continuum theory. I make no priority claim. The team previously tested raw block swaps and moment bounds in `gap-wmix-obstruct-astra62.md` and `gap-band-swap-moment-astra62.md`. The argument here tests a subcoupling of two whole configurations.

## 1. What would suffice

**CHECKED.** Use product Haar probability on links and one factor \(\exp(-\beta W(U_p))\) per geometric plaquette, with \(W(g)=1-\operatorname{Re}\operatorname{tr}(g)/2\). Let \(D\ge4\) be even. At one fixed \(\beta>0\) put \(Z_j=Z_\beta((2D)^j,D^{4-j})\), where the powers count sides. For \(0\le j<4\) take the next undoubled direction as time and put \(m=D/2\). A one-step kernel \(T(x,y)\) integrates the links between two spatial slices, using all time plaquettes of that slab and half the spatial action of each bounding slice. It is real, strictly positive and symmetric by reversal. Composition integrates the intermediate spatial links. Closing the time cycle gives \(\operatorname{Tr} T^D=Z_j\) and \(\operatorname{Tr} T^{2D}=Z_{j+1}\) by direct multiplication of the densities. All kernels here are bounded at each fixed mesh.

Write \(K=T^m/\sqrt{Z_j}\), so \(\int K(x,y)^2\,dx\,dy=1\). Take endpoints \(x,x',y,y'\) with product slice Haar law \(\lambda\) and define
\[
 a=K(x,y)K(x',y'),\qquad b=K(x,y')K(x',y),\qquad F=(a-b)/\sqrt2.
\]
The probability measures \(d\mu=a^2d\lambda,\ d\nu=b^2d\lambda\) are the two-replica endpoint law and its transform by exchanging the terminal slices. Multiplying the four kernels around a cycle gives
\[
 p_j=\int ab\,d\lambda=\operatorname{Tr}K^4=\frac{Z_{j+1}}{Z_j^2},
 \qquad d_j=\|F\|_2^2=1-p_j .
\]
Independently, if \(s_i\) are the singular values of \(K\), then \(\sum s_i^2=1\) and \(d_j=2\sum_{i<k}s_i^2s_k^2\). Thus a large top mode alone is insufficient without a bound on the *total* remaining weight.

**CHECKED.** The logarithms telescope exactly,
\[
 16\log Z_0-\log Z_4=\sum_{j=0}^3 2^{3-j}[-\log(1-d_j)] .
\]
One sufficient budget is \(d_j\le1/1501\) on every shape. Integrating \(1/(1-t)\) up to \(d_j\) bounds each log by \(d_j/(1-d_j)\le1/1500\). The weights sum to 15. This equal allocation is optional. [Deficit.lean](../../../work/openai/b38/Deficit.lean) checks the scalar budget given the log inequality. This is a sufficient test at one mesh. Its uniform validity at admissible meshes is open.

## 2. Two methods and their first failure tests

**CHECKED · Orthogonality.** The [Hodge estimate](../../../tools/hodge-deficit.md) suggests finding \(U,V\) approximating the same \(F\) in exactly orthogonal spaces. For \(\operatorname{Re}\langle U,V\rangle=0\),
\[
 \|F-U\|^2+\|F-V\|^2=\|F\|^2+\|F-U-V\|^2.
\]
A uniform estimate on the two errors from other data would suffice. One readily available orthogonal pair consists of the even and odd spaces for multiplying the links crossing a fixed spatial seam in the first input slice by the central element \(-1\). This involution preserves Haar measure. Taking the two orthogonal projections of \(F\) just gives equality, with no saving.

**CHECKED · Counterexample to the symmetry-only test.** On one spatial slice take \(n\) link-disjoint elementary plaquettes and let \(f_i(x)\) be the sign of their real traces. Under slice Haar these are independent equiprobable signs by multiplication of one link by \(-1\), with ties null. They are gauge invariant and unchanged by the seam operation. For \(0<t<1\) take the positive symmetric kernel
\[
 K_t(x,y)=\prod_{i=1}^n\frac{1+t f_i(x) f_i(y)}{\sqrt{1+t^2}} .
\]
Its squared Hilbert–Schmidt norm is one. Each factor has two singular values \(1,t\) divided by \(\sqrt{1+t^2}\) by orthogonality. Even a positive kernel root of order \(m\) exists by replacing \(t\) in the numerator by \(t^{1/m}\) and taking the denominator's \(m\)-th root. For \(t=1/\sqrt n,\ n\ge2\), every single factor tends to rank one yet
\[
 \operatorname{Tr}K_t^4=\left(\frac{1+t^4}{(1+t^2)^2}\right)^n\longrightarrow e^{-2}.
\]
Here \(F\) is entirely even, so every odd approximant already costs at least \(\|F\|^2\). This example uses a constructed kernel. Its action differs from Wilson's. It shows why a two-test estimate must see the neutral modes and sum the costs over channels.

**CHECKED · Common measure.** In the spirit of [same-set cancellation](../../../tools/same-set-capacity.md), let \(E\) be any event, \(\pi=(\mu+\nu)/2\) and let \(\sigma\) be supported on \(E\) and dominated there by *both* \(\mu\) and \(\nu\). Put \(r=\log(a/b)\). Then
\[
 d_j=\int(1-\operatorname{sech} r)\,d\pi
 \ \le\ \pi(E)-\sigma(E)+\tfrac12\int_{E^c} r^2\,d\pi .
\]
Indeed \(ab\) dominates the density of \(\sigma\), and \(1-\operatorname{sech}r\le r^2/2\) by integrating \(\operatorname{sech}t\tanh t\le t\) for \(t\ge0\). [Deficit.lean](Deficit.lean) checks the first pointwise comparison. Agreement of total masses alone cannot cancel anything on a specified subset, as point masses at two different points show. A possible budget is \(\pi(E)-\sigma(E)\le1/3002\) and \(\int_{E^c}r^2d\pi\le1/1501\).

**ARGUED · A remaining test.** All one-end terms of \(\log K\) cancel in \(r\). With at least two time steps, use the same interior links and interpolate linearly between the log weights of \(x',x\) on one end and \(y',y\) on the other. The two differences \(B_L,B_R\) enter on disjoint sets of action terms. Differentiation of the finite integral gives exactly
\[
 r=\int_0^1\!\int_0^1 \operatorname{Cov}_{s,t}(B_L,B_R)\,ds\,dt
\]
under the normalized interpolated interior law. This identity uses the signed integral before squaring. Bounding individual absolute contributions can grow with the area. The missing step is a nonabelian estimate on this signed response and a compatible bound on the excluded events at all four shapes. The identities apply to abelian groups as well.

## 3. A quantitative obstruction for adaptive raw exchanges

**CHECKED by hand · Statement.** On a torus of time length \(D\) and spatial lengths \(L,L_2,L_3\in\{D,2D\}\), let \(P\) be the law of two independent full periodic Wilson fields at the same \(\beta\ge1\). Let \(\Gamma\) be any positive subprobability on input and output pairs \(U,V\) with both marginals dominated by \(P\). On its support require the spatial slice at time 0 to be preserved and the spatial slice at time \(m\) to be exchanged between replicas. On every link either keep or interchange the two input link values to form the output values, apart from at most \(L L_2 L_3/4\) freely changed links. The choices may depend on the entire input, output or auxiliary randomness. Conditions on the two endpoint slices are exact even at freely changed links.

For \(c=8/(3\pi^3)\), \(0<\varepsilon\le1\) put
\[
 H_\varepsilon=\operatorname{Haar}\{g:W(g)\le\varepsilon\},\quad
 \eta=\min(1,14 H_\varepsilon)^{1/4},\quad
 \rho=\min(1,c^{-4}\beta^6 e^{48-\beta\varepsilon/4}),\quad
 b_*=\sqrt\eta+\sqrt\rho .
\]
When \(b_*\le1\) the transported mass satisfies
\[
 \boxed{\displaystyle
 \|\Gamma\|\ \le\ L_2L_3\,m\,8^{L-1}\,2^L\, b_*^{L/2}.}
\]
Without the free changes one can use just \(m\,8^{L-1} b_*^L\). Taking \(\varepsilon=\beta^{-1/2}\) makes the bounds tend to zero uniformly for even \(D\ge4\), since Haar has no atom at the identity and a polynomial in \(D\) times a vanishing base to power \(D\) tends uniformly to zero. The constants give no useful moderate-coupling threshold.

### Two estimates for a fixed set of faces

**CHECKED · Mixed face.** In one time–space strip with both transverse coordinates fixed, call a face a hit for \(U\) if some nonconstant assignment of its four edges to the two replicas gives \(W\le\varepsilon\). For a specified pattern the product is Haar. Insert independent Haar gauge rotations at the vertices in each replica, permissible by gauge invariance. At a vertex changing replica, a chosen vertex rotation from the first incident edge enters exactly once. Thus the product is Haar even conditional on the original fields before the rotations. On vertex-disjoint faces the rotations can be taken independently. There are \(2^4-2=14\) patterns. The four parity classes of lower left coordinates are vertex-disjoint within each class, including across the periodic seam since the periods are even. Among any \(k\) faces one class contains at least \(k/4\). Hence the probability that every specified face is a hit is at most \(\eta^k\). No independence of adjacent Wilson plaquettes was used.

**CHECKED · Ordinary bad face.** In the same strip call a face bad for \(V\) if its first replica has \(W>\varepsilon\). The probability that \(k\) specified different faces are all bad is at most \(\rho^k\). Here are the details of the reflection estimate.

For one direction of even period \(l=2h\), assign the marked events to slabs of thickness one. Within-slice factors of the ordinary action are split equally between neighboring slabs. An event on a bounding slice is assigned to just one slab. A slab gives a bounded nonnegative kernel \(A_i\) on its two slice configurations. Reversal gives its transpose. The integral is the cyclic product trace. The inequality needed is
\[
 \operatorname{Tr}(A_1\cdots A_l)
 \le\prod_i\left(\operatorname{Tr}((A_i A_i^*)^h)\right)^{1/l}.
\]
For a direct proof divide each nonzero kernel by its factor on the right. Zero factors give zero integrals. Among the finitely many words of length \(l\) in the normalized letters and their transposes choose one maximizing the trace and then the length of a consecutive cyclic run \(A,A^*,A,\ldots\). The maximum is at least one. Cut into equal halves starting at that run. Cauchy–Schwarz on the kernels of the half products bounds the maximum by the geometric mean of the two reflected word traces. Each must therefore attain the maximum. Reflecting the first half makes a run at least twice as long if the run has length below \(h\), and a full alternating word otherwise. Maximality forces a full alternating word, whose trace is one. This proves the inequality. The denominator for the empty marking is unchanged because its kernel is symmetric.

Apply first in time and then in the spatial direction of length \(L\). In these directions a plaquette event lies within one slab and reflection gives precisely its copy in the reflected cell, since reversal and change of starting corner preserve \(W\). For each initially marked time row, reflection fills the time direction. Within the resulting array each marked spatial column fills the spatial direction. Multiplying the roots bounds the original probability by the probability for the entire marked plane raised to power \(k/(DL)\). Next reflect in each transverse direction. The plane lies on a slice, so putting it on the lower boundary of one slab yields copies on every other slice. The corresponding powers are \(1/L_2\) and \(1/L_3\). Thus the original probability is bounded by the probability of a pattern with \(\mathcal V/4\) different bad faces raised to \(k/\mathcal V\), where \(\mathcal V=D L L_2 L_3\).

The unnormalized integral for that pattern is at most \(e^{-\beta\varepsilon\mathcal V/4}\). For the ordinary one-replica partition function, restrict every link to SU(2) angle at most \(\beta^{-1/2}\). Its probability is at least \(c\beta^{-3/2}\) by the radial density \(2\sin^2\theta/\pi\) of the unit three-sphere and \(\sin\theta\ge2\theta/\pi\) on that interval. The plaquette angle is at most \(4\beta^{-1/2}\) by the bi-invariant spherical distance, so \(W\le8/\beta\). Four links and six plaquettes per site give \(Z\ge(c\beta^{-3/2})^{4\mathcal V}e^{-48\mathcal V}\). This proves the claimed \(\rho^k\).

### Why adapting the exchanges does not remove the cost

**CHECKED · Crossing.** For each link use the bit 0 for keep and 1 for exchange. Assign arbitrary bits at changed links consistent with the endpoint rule. In a strip of \(m\) time steps and width \(L\), cut the spatial seam open. The bottom horizontal bits are all 0 and the top ones all 1. Mark every square whose four bits are not all the same. Connect marked squares sharing at least a vertex. Some connected component meets every column.

For a proof give distinct positive labels to the components and label unmarked faces 0. Write \(h(x,t)\) for a horizontal bit and \(c(x,t)\) for the square label. For each label sum
\[
 J_a(x)=\sum_{t=0}^{m-1}\mathbf1_{c(x,t)=a}\big(h(x,t+1)-h(x,t)\big).
\]
Label zero contributes nothing. In neighboring columns use the first nonzero label of the two faces in each row, or zero if neither is marked. When both are marked their labels agree. The difference of their contributions is the vertical difference of \(h(x,t)-h(x+1,t)\) times the selected indicator. Wherever this horizontal difference is nonzero at an interior height, at least one of the two cells just above and one just below are marked. Otherwise two unmarked squares sharing a vertical edge would give equal bits. All the marked cells at that vertex have the same label. Hence the weighted differences telescope, with zero boundary differences. Each \(J_a\) is constant across columns. Since the sum of the fluxes in the first column is one, some positive label has nonzero flux everywhere.

[Crossing.lean](../../../work/openai/b38/Crossing.lean) proves this implication from the explicit local label rules for an arbitrary finite strip. Independently, one can flood unmarked cells from the bottom. A side-connected path of unmarked cells cannot change bit, so it cannot reach the top. Insert a reached ghost row below and an unreached one above. The edges separating the two statuses have even degree at each interior vertex and an odd number of endpoints on each vertical boundary. A chain therefore joins the two sides. On its unreached side are marked cells meeting at least at vertices. This gives the same crossing.

**CHECKED · Counting.** The \(L_2L_3\) strips for the fixed time and spatial directions use disjoint link sets. One contains at most \(L/4\) freely changed links, touching at most \(L/2\) cells. In its crossing component a simple path between the extreme columns has at least \(L\) squares. Take its first \(L\) squares. There are at most \(m8^{L-1}\) choices, starting at the left. On every square untouched by free changes, the output first plaquette uses a mixed assignment of input edges. Therefore either the input is a hit or the output is bad.

For any specified \(r\) untouched squares the mass satisfying these alternatives is at most
\[
 \sum_{s=0}^r\binom rs\sqrt{\eta^s\rho^{r-s}}= b_*^r.
\]
Indeed each choice of the \(s\) hit squares is bounded by the smaller of its two marginal bounds, hence by their geometric mean. There are at most \(2^L\) choices of the untouched subset and \(r\ge L/2\). Union over strips and paths proves the displayed bound. Without changes use one fixed strip and all \(L\) cells.

**ARGUED · Consequence.** A common endpoint submeasure in Section 2 can always be lifted by sampling conditional interiors with the specified endpoints on both sides. The obstruction concerns the extra demand that this lift only exchange raw links with the stated allowance for changes. It excludes a nonvanishing amount of compensation by that mechanism. It leaves open small exceptional mass, gauge-aligned lifts, unrestricted interior resampling and odd side lengths. It gives neither a lower nor an upper bound on the endpoint overlap itself. This distinction matters because marginalization can erase almost all of the microscopic discrepancy.

## 4. Transport the exceptional probability instead

**ARGUED · Third lead.** [One-sided transport](../../../tools/one-sided-transport.md) allows a different test at each coupling. A concrete pilot keeps each finite rectangle fixed and varies the coupling from zero to its required \(\beta\) along a smooth path \(\beta(c)\), \(0\le c\le1\). Use \(P_c\) for the full two-replica law with an independent fair bit selecting ordinary or exchanged terminal observation. Its observed endpoint law is exactly \(\pi_c\). Put \(S\) equal to the two-replica sum of plaquette costs, so the probability score is \(\ell_c=-\beta'(c)(S-\mathbb E_c S)\). With \(r_c\) evaluated on those endpoints, take \(f_c=\eta(r_c^2)\), for smooth nondecreasing \(\eta\) from zero to one on \([1/3002,1/1501]\), constant outside. Then \(f_0=0\). An upper bound of \(1/3002\) on the final expectation suffices for Section 2 with \(E=\{r^2\ge1/1501\}\) and \(\sigma=0\). It pays for the entire tail.

**CHECKED · A sufficient inequality.** At each parameter write \(D_e=I-\mathbb E_c[\cdot\mid\text{all except link }e]\), keeping the observation bit. These are orthogonal projections in \(L^2(P_c)\). Choose any real square-integrable \(g,u_e\) and write \(R=\ell_c-\sum_e D_e u_e\). For positive scalar weights \(w_e\) one has
\[
 \frac{d}{dc}\mathbb E_c f_c
 \le \mathbb E_c\partial_c f_c+\|f_c-g\|_2\|\ell_c\|_2+
 \mathbb E_c[gR]+
 \left(\sum_e w_e\|D_e g\|_2^2\right)^{1/2}
 \left(\sum_e w_e^{-1}\|D_e u_e\|_2^2\right)^{1/2}.
\]
Differentiate the original finite expectation, replace \(f_c\) by \(g\) only in the score pairing, then apply self-adjointness, idempotence and Cauchy–Schwarz. No derivative falls on the witnesses. A measurable upper bound with integral at most \(1/3002\) on each rectangle would close the pilot. The path reparametrization does not erase \(\beta'(c)\). For an endpoint-only \(g\), the first energy has no interior-link terms, so one can restrict the second sum to the same active links before taking Cauchy–Schwarz. The residual pairing still needs control.

**CHECKED · Failure case.** Give two signs \(X,Y\) the simultaneous sign-symmetric law with disagreement probability \(0<\delta<1/2\). At zero tilt by \(\ell=(X+Y)/2\), this is the score of the exponential tilt. Since \(\mathbb E[X\mid Y]=(1-2\delta)Y\), \((D_X+D_Y)\ell=2\delta\ell\). For any exact representation \(\ell=\sum D_eu_e\),
\[
 \sum\|D_eu_e\|^2\ge\frac{1-\delta}{2\delta}.
\]
Pair with \(\ell\), use \(\|\ell\|^2=1-\delta\), and apply Cauchy–Schwarz. Equality holds for \(u_X=u_Y=\ell/(2\delta)\). Even \(g=(1+\ell)/2\) has energy tending to zero, yet its score pairing tends to \(1/2\). Thus small local test energy alone gives no uniform transport. The first unresolved Wilson test is simultaneous control of the active inverse cost, signed residual and explicit parameter derivative. There is no such estimate in this scan.
