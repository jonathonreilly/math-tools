# A Wilson test for complementary switches

**ARGUED · Scope.** [Family 152](../../../tools/complementary-switch.md) suggests keeping both outputs of a join and controlling the Jacobian of the pair. The [replica switch](../../../tools/replica-switch.md) below uses this idea with the Gibbs weight included. The conclusions here are local derivations. No paper in the batch claims these Wilson bounds.

**CHECKED by hand · Main negative result.** Fix a spatial spanning tree, the same in every time slice. Even after removing the gauge frames, every fixed pattern of link exchanges between two copies that keeps one slice and swaps the opposite one has full-history affinity at most
\[
 \left(\frac{399}{400}\right)^{(2V+1)/26}
\]
for every \(\beta\ge400\), uniformly in the spatial volume \(V\) in sites. This also excludes a choice among \(\exp(o(V))\) such patterns from giving high overlap as \(V\to\infty\). The estimate is on the proposed transport. Projecting to the two endpoint slices can increase affinity. **It gives no upper bound on the physical partition ratio.**

## 1. Exact target for one rectangle

**CHECKED by hand.** Use periodic SU(2) links, product Haar probability, and the action \(\beta\sum_p f(U_p)\) with \(f(u)=1-\frac12\operatorname{Re}\operatorname{tr}u\). Let the time length be even \(D\ge4\) and all spatial sides at least four. For the two end slices \(x,y\) at separation \(D/2\), let \(M(x,y)\) integrate the Boltzmann factors in one half, including half of the spatial action at each end. Time reflection with temporal links reversed makes \(M\) symmetric. Independent half interiors and multiplication of the half weights give
\[
 Z_D=\int M^2,\qquad p_1(x,y)=M(x,y)^2/Z_D .
\]
The subscript varies only the time length at the current spatial shape and coupling. Put \(p=p_1(x,y)p_1(x',y')\), \(s(x,y,x',y')=(x,y',x',y)\), \(q=p\circ s\). With \(A(P,Q)=\int\sqrt{dP\,dQ}\),
\[
 P=A(p,q)=\frac{\int M(x,y)M(x',y')M(x,y')M(x',y)}{Z_D^2}
   =\frac{Z_{2D}}{Z_D^2}.
\]
The four factors form the periodic cycle \(x,y,x',y'\). This is the existing library's endpoint pairing identity, recovered by gluing.

Let \(Z_i\) have \(i\) sides doubled, in a fixed order, all at the same coupling. Rotate time to the next short side for each step. Then \(P_i=Z_{i+1}/Z_i^2\) and
\[
 16\log Z_0-\log Z_4=\sum_{i=0}^3 2^{3-i}(-\log P_i).
\]
A sufficient allocation is \(1-P_i\le1/1501\) for every step. Indeed \(-\log(1-t)\le t/(1-t)\), and the coefficients sum to 15. Nonuniform allocations work with the displayed weighted sum.

## 2. What a proposed join has to pay

**CHECKED by hand.** Let \(\mu\) be the law of two independent full short histories, \(S\) their total action and \(E\) their four endpoints. Suppose \(\Phi:G\to G\) is an involution modulo null sets exchanging the endpoints as \(E\Phi=sE\). Require nonsingular changes of variables in both directions, for example piecewise smooth bijective branches with absolute Haar Jacobian \(J>0\). Set
\[
 r=J\exp(S-S\circ\Phi),\qquad B_\Phi=\int_G\sqrt r\,d\mu.
\]
Projection and domination by the full endpoint laws give \(P\ge B_\Phi\). The [comparison proof](../../../tools/replica-switch.md) yields
\[
 1-B_\Phi=\mu(G^c)+\int_G(1-\operatorname{sech}(\tfrac12\log r))\,d\mu
 \le\mu(G^c)+\tfrac18\int_G(\log J+S-S\circ\Phi)^2d\mu .
\]
Thus errors in log density enter quadratically. A factor-two pushforward bound as in the source has insufficient precision. Large costs may be capped at one in the integrand.

**CHECKED by hand · Sharpness and circularity.** For a full switch with pushed law \(\nu\), disintegrate by endpoint \(e\). Then
\[
 P-B_\Phi=\int\sqrt{p(e)q(e)}\,\bigl(1-A(\mu_e,\nu_e)\bigr)\,de .
\]
An exact conditional transport attains equality \(P=B_\Phi\). For example, in product angular charts off null sets the conditional interior densities are positive. Sequential conditional distribution functions turn the hidden coordinates at \(e\) into uniform independent numbers. Invert the same construction at \(se\). The inverse uses the original coordinates at \(e\), so this is an involution. Its density ratio is just \(q(e)/p(e)\). This existence argument already uses normalized bridge laws. It does not estimate them. The open task is to make the cost small by a construction with independent estimates.

## 3. A single uncorrected staple rules out high overlap

**CHECKED by hand.** Suppose on \(G\) a specified link \(u\) of the swapped slice in copy one is replaced by the corresponding link \(u'\) from copy two. Suppose the oriented product \(K\) of the other three links in an adjacent temporal plaquette is unchanged. Write \(F=f(uK)\). By local gauge invariance the single link \(u'\) is Haar under the unconditioned second law and independent of \(K\). For Haar SU(2), identified with uniform unit quaternions, the angle to the identity has density \(2\sin^2\theta/\pi\) on \([0,\pi]\). Hence
\[
 \mathbb E_{\rm Haar} f^{-1}
 =\frac2\pi\int_0^\pi (1+\cos\theta)\,d\theta=2.
\]
Here \(f^{-1}\) means the reciprocal. Cauchy–Schwarz and the involution give
\[
 B_\Phi^2\le\mathbb E_\mu F\int_G r/F\,d\mu
 =\mathbb E_\mu F\int_G 1/(F\circ\Phi)\,d\mu
 \le 2\mathbb E_\mu F.
\]
The last step enlarges the integral of \(1/f(u'K)\) to the unrestricted product law. No conditional Haar assertion on \(G\) is needed.

For any \(\epsilon>0\), choose a fixed identity neighborhood of Haar mass \(c_\epsilon>0\) making every plaquette cost at most \(\epsilon\) if all four links lie in it. On one box let \(N_l,N_p\) count links and plaquettes, \(N_l/N_p=2/3\). Nonnegativity of relative entropy against product Haar and restriction to this neighborhood give
\[
 \beta\,\mathbb E\sum_p f(U_p)\le-\log Z_D
 \le\beta\epsilon N_p+N_l\log(1/c_\epsilon).
\]
By translations each of six orientations contributes a constant expectation per site, so \(\mathbb E F\le6\epsilon+4\log(1/c_\epsilon)/\beta\). First increase \(\beta\), then decrease \(\epsilon\). This proves uniform vanishing of this lifted overlap even on good domains. The literal opposite-slice swap fails. Section 4 tests a repair which transports the gauge frames.

## 4. Exponential loss after transporting the gauge frames

**CHECKED by hand · Allowed maps.** In each time slice use the same rooted spatial spanning tree. Set the root gauge to one. Recursively set \(g_b=g_a U_{ab}\) along oriented tree edges away from the root, using inverse links for reverse travel. Apply \(U_{ab}\mapsto g_a U_{ab} g_b^{-1}\) to all links, including temporal ones. Keep the \(g\)'s as coordinates. The tree links become identity. Recursion preserves product Haar on tree variables by conditional translation and inversion. Given the tree variables, the remaining changes are left and right translations. The gauge-invariant action depends only on the remaining links, so the frames are independent Haar coordinates and can be exchanged freely.

In these coordinates let \(\Phi\) swap copies on any fixed subset of the remaining link positions. Allow independent fixed choices on the frame coordinates as well. Require that at time zero every spatial coordinate be kept and at time \(D/2\) every spatial coordinate be exchanged, including frames, so the original endpoints obey the required swap. There is no shape or connectivity condition on the subset in between. Such a permutation is an involution with Jacobian one. Write \(Q=\Phi_*\mu\).

### A local comparison on the three-sphere

**CHECKED by hand.** On two independent Haar unit quaternions \(u,v\) as reference, compare the following densities
\[
 p_*(u,v)\propto \exp\{\beta(u\cdot v+a\cdot u+b\cdot v)\},\qquad
 q_*(u,v)\propto \exp\{\beta(c\cdot u+d\cdot v)\}.
\]
Assume \(|a|,|b|\le5\), with \(c,d\) arbitrary. All vectors are real four-vectors. Uniformly in these fields, for every \(\beta\ge400\),
\[
 A(p_*,q_*)\le \sqrt{399/400}.
\]

To see this, choose a unit vector \(e\) perpendicular to \(a,b,c\). Test the sign \(H=\operatorname{sgn}(e\cdot u)\operatorname{sgn}(e\cdot v)\), defined arbitrarily on the null equators. Its \(q_*\)-mean is zero by reflecting \(u\). Under \(p_*\), write
\[
 u=\sigma x e+\sqrt{1-x^2}\,\omega,\qquad
 v=\tau y e+\sqrt{1-y^2}\,\zeta
\]
with \(x,y\in[0,1]\), signs \(\sigma,\tau\) and unit \(\omega,\zeta\perp e\). At fixed magnitudes and directions the two signs have weights proportional to \(\exp(\beta\sigma\tau xy)\). The conditional mean of \(H\) is \(\tanh(\beta xy)\).

Sum out both signs. Given \(y,\omega,\zeta\), the density of \(x\) is proportional to
\[
 \sqrt{1-x^2}\,\exp(\beta A_0\sqrt{1-x^2})\cosh(\beta xy),\qquad
 A_0=\omega\cdot(a+\sqrt{1-y^2}\,\zeta)\le6.
\]
The square-root factor is the one-coordinate density on \(S^3\), obtained by writing \(x=|\cos\theta|\) in the angle density above. The ratio to the probability density
\[
 w_\beta(x)\propto\sqrt{1-x^2}\exp(6\beta(\sqrt{1-x^2}-1))
\]
is increasing in \(x\). An increasing density ratio raises the mean of every increasing function, by integrating the product of their differences against two independent baseline draws. The same argument holds for \(y\) given \(x\) and the directions. Apply the first bound conditional on \(y\) and the directions, then use the second for the marginal of \(y\) by averaging. Thus
\[
 \mathbb E_{p_*}H\ge \mathbb E\tanh(\beta XY),\qquad X,Y\ \text{independent with density }w_\beta.
\]

Here is an explicit estimate for the last expectation. Rescale by \(z=\sqrt\beta x\), drop the constant Jacobian and call the new unnormalized weight \(W(z)\), zero beyond \(\sqrt\beta\). Set \(g(z)=e^{-3z^2}\) on the nonnegative half-line. Then
\[
 0\le g(z)-W(z)\le g(z)\,(z^2+3z^4)/\beta .
\]
Indeed for \(s=\sqrt{1-z^2/\beta}\) one has \(W/g=s\exp[-3z^4/(\beta(1+s)^2)]\). Use \(1-s\le z^2/\beta\) and \(1-e^{-t}\le t\) for \(t\ge0\). Beyond the support the upper bound holds since \(z^2/\beta\ge1\). The normalized \(g\)-moments of orders two and four are \(1/6,1/12\), so the relative mass lost is at most \(5/(12\beta)\). For two draws it is at most \(5/(6\beta)\). Since the test lies in \([0,1]\) and \(\int W\le\int g\), replacing both normalized \(W\)'s by normalized \(g\)'s in a lower bound costs at most this latter amount.

For independent standard normals \(G_1,G_2\) this gives
\[
 \mathbb E_{p_*}H
 \ge \mathbb E\tanh(|G_1G_2|/6)-\frac5{6\beta}
 \ge \frac{1}{3\pi}-\frac{1}{81\pi}-\frac5{6\beta}
 > \frac{91}{891}-\frac1{480}>\frac1{10}
 \qquad(\beta\ge400).
\]
Indeed \(\tanh t\ge t-t^3/3\) for \(t\ge0\) by differentiation and \(\tanh t\le t\). Gaussian integration gives \(\mathbb E|G|=\sqrt{2/\pi}\) and \(\mathbb E|G|^3=2\sqrt{2/\pi}\). For the rational bound use \(22/7-\pi=\int_0^1 x^4(1-x)^4/(1+x^2)\,dx>0\) by polynomial division. Finally Cauchy–Schwarz on \(H(\sqrt{p_*}-\sqrt{q_*})(\sqrt{p_*}+\sqrt{q_*})\) gives \(1/10\le 2\sqrt{1-A^2}\), as required. The direction may be chosen separately at each fixed exterior because only a uniform scalar bound is used.

### Finding many independent conditional tests

**CHECKED by hand.** A spatial slice has \(3V-(V-1)=2V+1\) nontree edges. For each, the exchange indicator changes at two successive times somewhere between time zero and time \(D/2\). Pick one such transition per edge. Select at least \((2V+1)/13\) edges no two of which share a spatial plaquette, ignoring time. Greedy selection removes at most the chosen edge and three others on each of its four spatial plaquettes.

For each selected edge keep its two consecutive spatial link variables at the transition in copy one. Condition on every other coordinate in both copies. The conditional densities under both laws factor across these pairs. Indeed a temporal plaquette contains only one spatial edge position at two times, and the selected positions never share a spatial plaquette. The same incidence restriction holds after permuting replica labels.

* Under \(\mu\) each pair shares one temporal plaquette. Its normalized real trace is \(u\cdot Rv\) for an orthogonal map \(R\) fixed by the exterior, since left and right multiplication of unit quaternions preserve their Euclidean norm and \(\frac12\operatorname{Re}\operatorname{tr}(uv^{-1})=u\cdot v\). Absorb \(R\) into \(v\) in both laws. Each of the five other plaquettes at either link contributes a linear functional of norm one. This gives \(p_*\).
* Under \(Q\) the selected pair occurs in different replicas of the original action, since the exchange indicators differ. Every remaining term involving a selected variable is linear in that one variable. This gives \(q_*\).

Conditional affinities multiply. The integral of the geometric mean of the exterior densities is at most one by Cauchy–Schwarz. This proves the bound at the top. It also applies to a good-domain restriction of any such map. If an involution on a good domain selects among \(N\) fixed patterns according to the input, split the overlap integral into its measurable branches. Each branch contributes at most the unrestricted affinity for that pattern by positivity and Haar invariance on the branch. Thus the upper bound is multiplied by at most \(N\).

**CHECKED by hand.** The bound survives fixed orthogonal transformations of individual quaternion coordinates after a fixed pattern of exchanges, provided the endpoint conditions are retained. These preserve Haar, and substituting an orthogonal image in a linear term leaves it linear. Apply the bound to the pushed law of each full bijection. For an involutive good-domain selection the same branch estimate holds by change of variables.

**ARGUED · Boundary of the obstruction.** This tests a common tree through time, including a whole slab exchanged in one piece. It does not cover a smooth redistribution of the two link values, a large random family with additional auxiliary variables, or operations depending continuously on the neighboring fields. An exponentially small affinity of a particular lift is compatible with endpoint affinity close to one. The only SU(2)-specific ingredient of the local sign test is the sphere of unit quaternions with a direction perpendicular to three fields. Lack of this argument for U(1) gives no positive evidence of a gap for SU(2).

## 5. Verification scope

**CHECKED · Lean.** [Switch.lean](../../../work/openai/b16/Switch.lean) uses integer square-root weights \((a,b)\) on finite rows. Group rows by endpoint. In a group \(L=\sum a^2,R=\sum b^2\). If \(L>0\) and charge \(c\ge\sum(a-b)^2\), the kernel bounds \(\max(L+R-c,0)^2\) by \(4LR\) and totals the minorants under the \(1/1501\) budget. The two-event theorem bounds overlap when a set and its complement are rare under opposite laws. The sign theorem bounds squared overlap by \(399/400\) of squared mass for a sign expectation difference of at least \(1/10\) and equal masses. The kernel also checks the rational correction \(91/891-1/480\) and multiplication of the squared-affinity bounds over any finite list. See the axiom output. These results formalize finite inequalities. The passage to Haar integrals, choice of sign, packing and Gibbs estimates are hand arguments. No spectral implication, continuum construction or Wilson upper bound on the pressure defect has been kernel-checked here.
