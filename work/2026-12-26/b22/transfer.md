# What survives a change of model?

## A local obstruction to importing the double-current proof

**CHECKED by hand, with a small Lean certificate below.** On the SU(2) Wilson lattice, condition on every link modulo its center. Choose lifts \(V_e\), write \(U_e=s_e V_e\) with \(s_e=\pm1\), and put \(x_p=\tfrac12\mathrm{Re\,tr} V_p\). The conditional sign law has density proportional to
\[
 \prod_p \exp(\beta x_p\prod_{e\subset\partial p}s_e).
\]
To get a ferromagnetic plaquette law by changing lifts one would need every new \(x_p\ge0\). The product of their signs over a cube with no zero trace is lift-invariant because each edge occurs twice. This is the elementary parity consistency test of [the overview, item 16](https://doi.org/10.5281/zenodo.25651706) applied to the positivity premise of [the current comparison, §§2–3](https://doi.org/10.5281/zenodo.25651779).

On the bottom of a spatial cube take both positively oriented x-links equal to \(A=(5+12i)/13\), both y-links equal to \(B=(5+12j)/13\) in unit quaternions. Take all other edges to be the identity. The bottom holonomy is \(ABA^{-1}B^{-1}\). Its real part is \(1-2(12/13)^4=-12911/28561\). The top has real part one and the four sides \(5/13\). This also follows by comparing \(AB\) and \(BA\) as unit four-vectors. Their difference has only a k-component, of size \(288/169\). Thus one face stays negative in the sense that at least one must be negative in every lift. The strict inequalities persist on an open set of positive finite-volume Wilson probability at every finite positive coupling. Put the remaining links near the identity on any periodic box with side at least three.

**CHECKED in Lean 4.37.1.** [Cube.lean](../../../work/2026-12-26/b22/Cube.lean) computes unnormalized quaternion norm squares and face numerators with denominator \(13^4\), then proves odd parity for every assignment of twelve Boolean edge flips. Kernel output records the axioms. The SU(2) interpretation, passage to open sets and statistical mechanics here are hand arguments. No downloaded program was executed.

**CHECKED consequence.** In the conditional high-temperature expansion, summing over signs retains sets of plaquettes of even incidence at each link. The six faces alone are such a set, with coefficient \(\prod_{p\in\partial c}\tanh(\beta x_p)<0\). In the ungrouped doubled expansion the pair (cube, empty) has negative weight as well. Even squaring the partition function does not make this representation termwise positive. Furthermore \(e^{-2\beta x}\) is strictly convex on the trace interval for \(\beta>0\), so the affine two-point sign identity in the Ising proof cannot hold as a function of the whole trace. The chosen bottom commutator would be trivial for commuting links. This observation makes no general claim about the sign of Abelian cubes.

## A scale-sensitive test

**CHECKED.** With Haar probability per link and one plaquette per coordinate pair, let \(\bar x_D\) be the average normalized plaquette trace in expectation on the \(D^4\) torus. For fixed \(D\ge3\), differentiation of the finite integrals gives
\[
 \Phi'_D(\beta)=96D^4(\bar x_D-\bar x_{2D}),\qquad \Phi_D(0)=0.
\]
In particular an upper bound of \(1/(9600D^4)\) on the *signed integral* of that difference up to the required coupling suffices. This is a bookkeeping identity, no weakening of the problem. Separate order-volume variances do not supply it.

**ARGUED.** First test a grouped or integrated two-replica formula on a single cube, then on two cubes sharing a face. Require the regrouping to preserve the inserted observable and reveal exactly which factors remain signed. To exploit the [parity cancellation](../../../tools/parity-covariance.md), ask for a matched response of both volumes leaving a summable *difference* after the common local terms cancel. Reject a residual estimated separately on each plaquette with a fixed per-plaquette error. A massless comparison challenges a proof only after matching hypotheses and scale. This test has not produced a uniform Wilson estimate. Nothing here rules out averaging over the lifts' base variables or a different positive representation.

## Try the signed parts on two cuts of a periodic slab

**CHECKED by hand, conditional on the transfer representation.** In a rectangle of current side \(D\) along one axis let \(T\) denote a real symmetric transfer operator with a nonnegative half-period kernel and the periodic trace identities. For even \(D\) use \(M=T^{D/2}/\sqrt{\mathrm{Tr}\,T^D}\). With \(Z_i\) the partition function after doubling the first \(i\) axes, this step has
\[
 B_i=\mathrm{Tr}\, M^4=Z_{i+1}/Z_i^2,\qquad
 16\log Z_0-\log Z_4=\sum_{i=0}^3 2^{3-i}(-\log B_i).
\]
The joint law of opposite slices has density \(M(x,y)^2\). A pair of cuts, one inside each arc from \(x\) to \(y\), separates them in the local Gibbs representation. Include all variables needed for conditional independence. Under fixed \(x\), sample their **joint** wall law, then draw \(y\) from its conditional kernel. This is the mixture in [the residual bound](../../../tools/residual-wall.md), inspired by [weak-field Ising, pp. 7 and 9](https://doi.org/10.5281/zenodo.25651325). The trace/affinity identity is also used by the existing library's label-purity and independent-boundaries entries. The new step here is to couple the positive and negative residual wall laws and square their common mass factor before integrating the output error.

For each pair of starts and densities \(p,q\), write \(J=\frac12\int(p-q)^2/(p+q)\). Then
\[
 J\le 1-F^2\le 2J,\qquad F=\int\sqrt{pq}.
\]
Indeed \(F\) averages \(\sqrt{1-((p-q)/(p+q))^2}\) under the mixture. Jensen gives the lower bound and rationalizing the square-root difference gives the upper. Thus the loss from the output denominator is at most two. The uncontrolled loss is earlier. For \(d>0\), the *unclipped* proposed cost exceeds \(2J\) by exactly
\[
 d^2 \int \frac{\mathrm{Var}_{\gamma}(K_w(y)-K_{w'}(y))}{p(y)+q(y)}\,dy .
\]
This identifies what must be small for a usable estimate. It is an upper bound even with unoptimized couplings. A large variance rejects that coupling, without rejecting the desired trace estimate. An upper bound \(1/1501\) on each averaged clipped cost gives \(-\log B_i\le(1-B_i)/B_i\le1/1500\), which suffices since the weights sum to 15.

**CHECKED toy case.** Take uniform signs and transition densities \(1+a xw,\ 1+bwy\) with \(0<a,b<1\), all relative to uniform measure. The resulting symmetric kernel \(M(x,y)=\sqrt{1+abxy}\) has squared norm one. The opposite-start case has \(d=a\), deterministic residuals \(+,-\) in the appropriate order and cost \(2a^2b^2\). Equal starts cost zero. Averaging gives at most \(a^2 b^2\). Directly \(F=\sqrt{1-a^2 b^2}\) for opposite starts, so the exact loss is \(a^2 b^2/2\). A bound using only the shared output mass gives \(1-F^2\le 2\mathrm{TV}(p,q)\), costing \(ab\) on average. At \(a=b=1/8\) the quadratic test passes the rectangle budget and the linear one fails.

**CHECKED failure under unnecessary wall data.** Append to the wall a perfect copy of \(x\) that the output ignores. Now the wall laws for opposite starts are disjoint, \(d=1\). Even an optimal coupling of their first signs disagrees with probability \(a\). The unclipped averaged cost rises to \(ab^2\), losing a factor \(1/a\). For small \(b\) clipping does nothing. Delete the copy before taking residuals. On gauge slices, test integration over redundant frames first. This example is group-blind and offers no selective Wilson input.

**CHECKED scope.** [Residual.lean](../../../work/2026-12-26/b22/Residual.lean) and its axiom log verify integer identities for rationalization, a two-point variance, affinity loss, cleared budgets, dyadic weights and the toy threshold in Lean 4.37.1. The probability, analytic and operator statements above are hand derivations. The auxiliary even-side assumption restricts this test, especially for odd refinement factors. The construction must still supply appropriate sides and couplings, positivity and the downstream spectral implication. No limit has been taken here.

**CHECKED further in Lean.** [Wall.lean](../../../work/2026-12-26/b22/Wall.lean) proves the unclipped pair inequality for positive linear sums on all functions over a linearly ordered commutative ring. Let \(E\) have total mass one, \(S\) sum over outputs, and \(a,b\ge0\) have \(S(a^2)=S(b^2)=1\). At each output assume \(a^2-b^2=dEf\) and \((a^2+b^2)c=d^2 E(f^2)\) with \(c\ge0\). The kernel checks \(1-S(ab)^2\le S(c)\), including the zero-denominator case. Axiom report. This covers the algebra for finite probabilities with \(a=\sqrt p,\ b=\sqrt q\), given the two identities. Constructing the Jordan laws, justifying integration for general kernels and the operator interpretation remain hand arguments.

## Which wall should be coupled?

**CHECKED counterexample even with distinct output kernels.** Take uniform signs \(x,y\). For \(x=+\) choose either wall label \(+\) or \(-\) equally, with output densities \(1\pm t y\), \(0<t<1\). For \(x=-\) always choose a third label with density one. Both rows equal one, so the true loss vanishes. The opposite-start price is \(t^2/2\) and the averaged price is \(t^2/4\). Couple after averaging the two symmetric labels and it vanishes. In general one may average on an orbit if the conditional law on the orbit used for that averaging is common to both starts. A transformation that also moves the fixed start needs its own justification.

**CHECKED repair for product growth.** Use the library's slice-affinity identity. Reveal \(y\) in finitely many blocks. With a common prefix \(s\) let \(P_{<j},Q_{<j}\) be its two densities. Update the wall laws separately by conditioning on \(s\), then keep just a statistic of the wall sufficient for the next common output kernel given \(s\). Compute the residual cost \(C_j(s)\) in the card for that **one block**, without clipping at one. Assume measurable chosen couplings. With zero integrand off common support,
\[
 1-F^2\le\sum_j \int\sqrt{P_{<j}(s)Q_{<j}(s)}
                  \min\{2,C_j(s)\}\,ds .
\]
Indeed the affinity decrement from one prefix length to the next is the integral with the same weight of \(1-F_{j|s}\). Twice this conditional deficit is at most \(C_j(s)\) by the pointwise square-root argument and at most two trivially. Telescope, use \(1-F^2\le2(1-F)\), then optionally clip the sum at one. Ignoring the prefix in the posterior or dropping wall coordinates that change the kernel would break the proof.

**CHECKED separation.** Take \(n\ge2\) independent copies of the binary example, \(a=1/n,\ b=1/2\). The exact loss is
\[
 1-(1-a^2 b^2/2)^n\le 1/(8n).
\]
For any distinct starts the residual mass \(d\ge a\) by projection to a differing bit. Every pair from the Jordan residuals has distinct wall words. With \(k\ge1\) their Hamming distance, their output density inner product is \((1+b^2)^{n-k}(1-b^2)^k\) by sign averaging, and each squared norm is \((1+b^2)^n\). Hence their squared distance is at least \(4b^2(1+b^2)^{n-1}\). The output denominator is at most \(2(1+ab)^n\). The whole-wall price before clipping is at least
\[
 \frac{(5/4)^{n-1}}{2n^2(1+1/(2n))^n}.
\]
At \(n=512\) this exceeds one, so **every** coupling yields the clipped average \(1-2^{-512}\). In contrast, for the next bit retain just its wall bit. Independence preserves its law on conditioning. Its price is \(2a^2 b^2\) on unequal start bits and zero otherwise. Prefix weights integrate to at most one, so the average total is at most \(na^2 b^2=1/2048<1/1501\). This example shows the cost of the order of conditioning even when there is no irrelevant label in the original wall.

**CHECKED scope.** [Product.lean](../../../work/2026-12-26/b22/Product.lean) verifies the single-bit product identity, the separation inequality from a bound on the remaining cross product, telescoping given the decrement bounds, and the cleared numerical comparison at 512. Axiom report. Factorization and the probabilistic interpretation are by hand.

**ARGUED compression test.** On a pair of adjacent Wilson cells, condition on the already exposed loop variables. Integrate the unrevealed links before deciding which boundary variables suffice for the next loop. Compare two walls that agree on the proposed statistic but differ by a remaining holonomy. Different next-loop laws disprove that exact compression. For approximate compression add the two endpoint errors by the triangle inequality in square-root density norm before squaring. Even exact compression needs a summable cost over all reveals on the construction's trajectory. Nothing about the independent signs supplies this or distinguishes a massive theory from a massless one.

## An order that reveals a full Wilson slice

**CHECKED local reduction.** The [two-coordinate calculation](../../../tools/staple-trace.md) gives an exact answer to the single-loop compression test above. For two isolated adjacent plaquettes with exterior holonomy \(C\), orient the common variable so their holonomies are \(U\) and \(U^{-1}C\). This uses a Haar-preserving left or right translation. Here \(H=1+C,\ q=1\), so \(h=1+\mathrm{Re}\,C,\ z=\beta(1-(\mathrm{Re}\,C)^2)\). The exterior trace is necessary and sufficient. At \(C=-1\) the shared variable is Haar, while at \(C=1\) its trace has the positive tilt \(e^{2\beta t}\). A concrete boundary of six directed transports is \(A,B,1,A^{-1},B^{-1},1\). Taking \(A=B=i\) or \(A=i,B=j\) preserves each individual real part but changes the commutator from \(1\) to \(-1\). A commuting group cannot realize this particular pair. Additional incident faces in four dimensions change the required statistic to the two coordinates in the card.

**CHECKED conditional on the Wilson slice representation.** Take the full spatial links of the later slice and a distinct fixed starting slice. Work in the original gauge-invariant probability measure. Choose a deterministic spanning tree within the later slice. For each common prefix the following constructions apply separately under either start.

1. Reveal the tree first. The tree labels are jointly Haar under either start since site gauge transformations on this slice act transitively on a tree and leave the start untouched. Invariance gives the unique uniform law, equivalently generated from independent Haar transforms at the nonroot vertices. Use the exact zero affinity loss.
2. Reveal a chord. Let \(q\) be the tree transport with the same endpoints. Transforming by an arbitrary rotation at the root and its tree transports at the other vertices preserves the tree. It conjugates \(Uq^{-1}\) at its base by an arbitrary element. Thus the conditional orientation given its real part is common and uniform. The scalar density in the card, mixed under the posterior exterior, suffices for the **full** chord in the affinity comparison. The same conjugation also preserves \((h,z)\). This uses the symmetry after averaging the exterior.
3. Reveal all remaining links one by one. Earlier chords may break that symmetry. Given all links except the next one, the prefix and start are fixed and the next law depends only on its six-staple sum \(H\). Use the full-link bound, retaining the direction in the common frame. With \(N\) sites there are \(3N\) spatial links, \(N-1\) tree edges and \(2N+1\) chords, so the procedure misses no variables.

**ARGUED sufficient test.** For each start and common prefix, project the conditional exterior law onto the indicated coordinates. Compare its two versions by matching the common mass and coupling the normalized residuals. For each residual pair let \(B\) denote the squared-distance **upper bound** from the card. With mass \(d\), use \(d E B\), or the smaller of this and the justified quadratic price from the card. Sum these conditional costs with the geometric prefix weights, average over independent starts and require at most \(1/1501\) for each rectangle. This uses only the short-period law of each rectangle. The remaining input is quantitative transport of these posterior distributions on the correct trajectory. Uniformity of the scalar comparison on \(R\ge\rho,\ z\le L\) does not imply uniformity of the average. The full-link angular term has a factor of \(\beta\). No bounds on the exceptional sets, correlations or sum have been obtained.

**CHECKED scope.** [TraceLaw.lean](../../../work/2026-12-26/b22/TraceLaw.lean) and its axiom report cover selected scalar deductions in the card. The Haar integrals, differentiations, gauge conditioning and reveal construction are hand arguments. In particular, the distinct commutator example supplies a diagnostic for an insufficient statistic. It supplies no decay estimate.

**CHECKED numerical cross-check.** In the \(t\) coordinate, [the calculation](../../../work/2026-12-26/b22/moments.py) integrates the projected density with a 2048-part angular grid. Independently the even Haar moments of a coordinate on the three-sphere are the Catalan numbers divided by \(4^m\) at order \(2m\), by the elementary sine integral. This gives the radial normalizer \(\sum_m y^m/(4^m m!(m+1)!)\), \(y=(\beta h)^2+\beta z\). Differentiate in \(\beta h\) at fixed transverse component. On eight inputs the two computations of the normalizer (relative error) and first two trace moments (absolute errors) differed by at most \(1.4\,10^{-15}\). This tests the projection formula in floating point. It gives no rigorous error bound or trajectory information.
