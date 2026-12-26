# A test for cancellation between two replica responses

**ARGUED · Decision.** Try the paired estimate in §3 before attempting a small bound on each of the two responses. It uses a partial cancellation which is invisible in an absolute covariance bound. The proof here is a reduction. I have no estimate of the required strength for the weak-coupling Wilson family.

## 1. What problem this tests

**CITED.** [Jaffe and Witten, §4](https://www.claymath.org/wp-content/uploads/2022/06/yangmills.pdf#page=6) require existence and a spectral gap in a nontrivial four-dimensional theory for each compact simple gauge group. Their description ties the fields and short-distance correlations to Yang–Mills. I see no defect that justifies changing that problem. The precision of the perturbative matching needs to be specified in a proof. An isolated first mass shell is unnecessary.

**CITED from the record, not replayed.** LANE, `cmtev-skeleton-r1.md` §§0–1. For the full-field October route S1a fix one construction and refinement. Choose one physical upper bound $r$ before the cutoffs. Seek cofinally many refined periods $P$, and at each arbitrarily fine good meshes $N$, with one integer $3\le D\le\min(r/a_N,P/a_N)$ and the same positive $\beta_{N,P}$ in all boxes. S10 also needs its construction and propagation hypotheses. The separate S1b criterion is for fixed $L,M,g_0,r$ on that construction's own sequence $D=rL^k$, for infinitely many $k$. Its S9 application covers a scalar hierarchy. Matching the leading growth of $\beta$ does not identify these two families. A gap for one hierarchy would still leave the other local fields, ultraviolet agreement in the same phase and the other groups to handle.

**ARGUED.** I would start with the full-field route at SU(2). It specifies which fields require a gap and forces one to count all transfer states with multiplicity. A fixed-size pressure estimate is sufficient for one step of this argument. Other approaches to a gap need not use it. LANE, `gap-obstruction-inventory.md` §8 distinguishes a control model from an exclusion theorem. A calculation that treats SU(2) and U(1) identically needs a separating estimate before it can settle this application. The algebra below deliberately isolates where that input is missing.

## 2. The two seams and their Gram matrix

**CITED provenance.** LANE, `cmtei-signedseams-astra62.md` row 2272 equations (1)–(3), and `cmtej-replica-response.md` row 2288 §3 already contain the replica identity, corner angles and the diagonal sign. The first paper behind this scan's application, [2612.08100v1, Lemma 3.1](https://hexagonmath.org/2612.08100v1), estimates a mixed derivative for two deleted regions. The second, [2612.08012v1, Appendix C.2](https://hexagonmath.org/2612.08012v1), removes a disconnected pair through a parity decomposition. The involution used below swaps replicas. It is distinct from Ising spin flip.

**CHECKED by hand.** Work on a rectangle with time length $D\ge3$ and periodic transverse lattice $\Sigma$. Use Haar probability on positive links, weight $\exp[-\beta(1-\operatorname{Re\,tr}(U_p)/2)]$ once per geometric plaquette. Take two copies and two marked time steps $0,h$ with $h=\lfloor D/2\rfloor$. For transverse edge $e=xy$ let $B^b_e=(H^b_x)^{-1}U^b_e H^b_y$ be the transported lower spatial link, $C^b_e$ the upper link and $H^b$ the temporal links on that step. All are unit quaternions, and the dot product is the real part of the relative unit quaternion. The change in log weight when the two arriving sheets are exchanged is
$$J=-\beta\sum_{e\subset\Sigma}(B^0_e-B^1_e)\cdot(C^0_e-C^1_e).$$
With the original unnormalized product weight $W$ set $Z(s,t)=\int W e^{sJ_0+tJ_h}$. The same temporal link is integrated jointly at all incident edges. Since $|J|\le 4\beta |E(\Sigma)|$,
$$C(s,t)=\partial_s\partial_t\log Z(s,t)=\operatorname{Cov}_{s,t}(J_0,J_h).$$
One exchanged cut makes a circle of twice the period, two return to two independent circles by relabeling the intervening sheets. Thus $Z(0,0)=Z(D,\Sigma)^2$ and $Z(0,1)=Z(2D,\Sigma)$, where a spatial lattice as the second argument denotes the ordinary partition.

Here is a direct check of the operator representation, including odd $D$. Before the temporal integrations the marked kernel between slices $X,Y$ is a common positive constant times
$$K_s(X,Y)=\exp\!\left(\beta\sum_{e,b}X^b_e\cdot((1-s)Y^b_e+sY^{1-b}_e)\right).$$
The temporal Haar integrals average the lower slice by its two independent gauge groups, giving an orthogonal projection $\Pi$ on the left. Each following layer has the same left projection. The spatial half-weight $M^{1/2}$ commutes with it. Thus one may insert a right projection at every step in the cyclic product using $\Pi^2=\Pi$, without assuming $K_s$ is invariant under independent gauges. Include the temporal constants in $K_s$. Put $S_s=M^{1/2}\Pi K_s\Pi M^{1/2}$ and $\mathcal T=S_0$. These operators are symmetric. $\mathcal T\ge0$ by expanding the exponential of a dot product as a positive series of tensor powers. Let $\mathcal S$ exchange sheets. It commutes with $\mathcal T$ and $S_s$, and $S_{1-s}=S_s\mathcal S$. With $X_*=\mathcal T^{h-1}$ and $Y_*=\mathcal T^{D-h-1}$, use the identity on the invariant space for exponent zero. Then
$$ V_s=X_*^{1/2}S_sY_*^{1/2},\qquad
 Z(s,t)=\operatorname{Tr}(S_sX_*S_tY_*)=\langle V_s,V_t\rangle_{\rm HS}.$$
Indeed expand $\operatorname{Tr}(V_s^*V_t)$ and cycle the bounded factors. The marked kernels are Hilbert–Schmidt on a compact probability space, so the two-factor trace is legitimate. This proves symmetry in $s,t$ without requiring $X_*=Y_*$. Right multiplication by $\mathcal S$ is an orthogonal involution $S$ with $V_{1-s}=SV_s$. Positivity of $S_s$ away from the endpoints is unnecessary.

## 3. A finite test using paired rectangles

**CHECKED by hand with partial kernel verification.** Normalize $u(s)=V_s/\|V_s\|$. Let
$$p(s)^2=\langle u(s),Su(s)\rangle=\frac{Z(s,1-s)}{Z(s,s)}>0,\qquad x(s)=\|(I-S)u(s)/2\|.$$
Then $p^2+2x^2=1$, $x(1/2)=0$ and $p(0)^2=Z(2D,\Sigma)/Z(D,\Sigma)^2$. The endpoint observation by itself merely changes variables. The test uses neighboring points and discards the common even component of their motion.

On a step $I=[s,t]\subset[0,1/2]$ traversed from $t$ to $s$, put
$$ D_I=\int_{I\times I} C,\qquad E_I=\int_{I\times(1-I)}C,\qquad 1-I=[1-t,1-s]. $$
The fundamental theorem of calculus, symmetry and simultaneous reflection give
$$ a=e^{-D_I/2}=\langle u(s),u(t)\rangle,\qquad
 b=e^{E_I/2}=\frac{\langle u(s),Su(t)\rangle}{p(s)p(t)}.$$
In particular $0<a\le1$. The sign of $E_I$ is unrestricted. In the second formula the corner numerator is $Z(s,1-t)^2$ before taking the square root. This fixes the sign of the reflected integral.

Put $x=x(s),y=x(t),p=p(s),q=p(t)$. Cauchy applied **only to the odd parts** gives
$$a-bpq\le 2xy,\qquad pq\le (p^2+q^2)/2=1-x^2-y^2.$$
For any $\delta\ge (b-a)_+$ this implies
$$a(x^2+y^2)-2xy\le\delta.\tag{1}$$
If $y\le V$, propagate to $x\le U$ using
$$V\le aU,\qquad a(U^2+V^2)-2UV\ge\delta,\qquad U,V\ge0.\tag{2}$$
For $x>U$ subtract the quadratic at $(U,V)$ from that at $(x,y)$. The difference is
$$(x-U)(a(x+U)-2V)+(V-y)(2x-a(V+y))>0,$$
contradicting (1). The first factor pair is strictly positive and the other contribution nonnegative.

**An explicit sufficient input.** For each of the four lattice shapes below let $I_1=[1/4,1/2]$, $I_2=[0,1/4]$, $D_i=D_{I_i}$, $L_i=D_{I_i}+E_{I_i}$. The following three bounds suffice.
$$
L_1\le2\log(1+1/19600),\qquad
D_2\le2\log(5/4),\qquad L_2\le2\log(1+1/24500).\tag{3}
$$
There is **no bound on $D_1$ alone**. The starting vector is fixed by $S$, so on the first step $b/a=1/p(1/4)=e^{L_1/2}$. Hence $x(1/4)^2=(1-p(1/4)^2)/2\le1-p(1/4)\le1/19600$. This first test is exactly a reflected loss at the intermediate cut. It has to be estimated, even if the even part cancels perfectly.

On the second step $a\ge4/5$ and $b-a=a(e^{L_2/2}-1)\le1/24500$. Apply (2) with $V=1/140,U=1/56$. The quadratic at $a=4/5$ is exactly $1/24500$. Since $3002/56^2<1$, the loss $1-p(0)^2\le1/1501$. With $r=p(0)^2$ the inequality $-r\log r\le1-r$ gives $-\log r\le1/1500$.

**CHECKED by hand · Trade-off.** If the outer overlap $a=e^{-D_2/2}$ is small, a different sufficient pair is
$$e^{L_1/2}-1\le e^{-D_2}/50176,\qquad e^{L_2/2}-1\le 1/6272.$$
Take $U=1/56,V=aU/4$. Then the first bound gives $x(1/4)\le V$ and $a(U^2+V^2)-2UV\ge aU^2/2$ pays the second. The price for a vanishing overlap is a correspondingly smaller first loss.

Let $F_i$ be log partition with $i$ axes doubled from $D$ at the same bare coupling, $i=0,\dots,4$. Take each next undoubled direction as time. All four costs $A_i=2F_i-F_{i+1}$ equal their own $-\log r$. The exact cancellation
$$16F_0-F_4=8A_0+4A_1+2A_2+A_3\le15/1500=1/100$$
has no volume multiplier. The covariance hypotheses (3) still contain the entire transverse sum.

**What is checked in Lean.** [Seam.lean](../../../work/2026-12-26/b04/Seam.lean) proves (1) from the scalar identities and inequalities, (2), iteration along any finite list, the conversion from a log upper bound to the one-direction threshold and the four-direction arithmetic over an ordered commutative ring. [FirstStep.lean](../../../work/2026-12-26/b04/FirstStep.lean) checks the improved first step and [SeamNumbers.lean](../../../work/2026-12-26/b04/SeamNumbers.lean) checks the outer rational margin and the original symmetric budget. See scalar log, first step log and margin log. The analytic arguments, group integrals, Hilbert-space identities, log estimate, trade-off and Wilson input (3) are outside these files. No mass gap or Wilson bound is kernel-certified here.

## 4. Controls and the first experiment

**CHECKED · A strict gain over charging the entire motion.** In $\mathbb R^3$ let $S$ negate the last coordinate. At $1/2,1/4,0$ respectively use
$$ u_0=(1,0,0),\quad u_1=(12/13,5/13,0),\quad u_2=(\sqrt{1-\epsilon^2},0,\epsilon),\qquad\epsilon=1/280.$$
Reflect the other half. All Gram entries are positive. One can interpolate each segment with a smooth increasing parameter flat at both ends and normalize. Both adjacent $a$ exceed $4/5$. The first $b=a$. On the second,
$$b/a-1=(1-2\epsilon^2)^{-1/2}-1\le2\epsilon^2/(1-2\epsilon^2)=1/39199.$$
Thus (3) holds, although the first diagonal cost alone is $2\log(13/12)>1/1500$. Even motion can dominate an unpaired estimate. This is a Gram example, with no claim that it is Wilson data.

**CHECKED · A sharp warning about the number of sites.** Tensor $m$ independent copies of that path and let $S$ act on all factors. The ratio at the endpoint becomes $(1-2\epsilon^2)^m$ and each rectangle integral is multiplied by $m$. Taking $\epsilon=m^{-1/2}$ for large $m$ gives a vanishing local odd component but total cost tending to 2. A small per-site test cannot replace a uniform full-cut estimate. Taking a path entirely in the fixed subspace instead gives $b=a$ at every step even if $a$ is tiny. Thus (3) is sufficient only. A failed diagonal threshold can call for a finer partition.

**ARGUED · What to attempt and when to stop.** For a transverse torus of volume $V$, write $J=\sum_x j_x$ grouping the three outgoing edges at $x$. Translation invariance turns the paired sum into
$$D_I+E_I=V\int_{I\times I}\sum_z\left[\operatorname{Cov}_{s,t}(j_0(0),j_h(z))+\operatorname{Cov}_{s,1-t}(j_0(0),j_h(z))\right]\,ds\,dt.$$
Here the subscript on $j$ specifies the time step. The covariances include the actual tilted measures and their means. Work on this paired, signed, zero-spatial-momentum quantity before taking absolute values. Sufficient upper bounds per translate are $2\log(1+1/19600)/V$ on the first interval and $2\log(1+1/24500)/V$ on the second. Only the second diagonal integral needs a separate order-one estimate for the whole cut. Start with the first interval from the symmetric seam. Large positive paired response there rules out this two-step budget even if separate local observables decay. Direct evaluation of the endpoint ratios would already use the unknown partition functions. A useful proof must control the paired response by other means. No power of $V$ has yet been gained for Wilson. The same reduction holds for compact U(1), so the missing estimate must discriminate between the two models.

For the other candidates, the [heat filter](../../../tools/shifted-heat-filter.md) can isolate a finite energy window only after a later trace is controlled. The [parity subtraction](../../../tools/parity-subtraction.md) needs spectral thresholds. I would not use either to infer the first uniform gap. The [sorting test](../../../tools/entropy-sorting.md) fails already as a factorwise inequality for an SU(2) plaquette with a traceless fixed remainder. That specific failure does not preclude ordering after a different block integration.
