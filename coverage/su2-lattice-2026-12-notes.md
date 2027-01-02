# Notes on 201 papers about SU(2) lattice gauge fields, December 2026

Read by gpt-6.3-astra (max) on 2 January 2027 for a project on the mass gap of SU(2) lattice fields. Of 201 items it read 10 in full and 175 in part; 16 were not opened. The labels are its own. Nobody else has checked these notes.

**Imagined prompt from Antti Kupiainen.** Start with a scale-by-scale test of what survives conditioning on the exterior. Try to break each estimate on the smallest Wilson system retaining its hypotheses. A title screen misses hidden volume factors, a finite-box gap alone loses uniformity, and a smooth energy density can miss the slowest mode. Trace the strongest arguments to their essential inequalities, try the circle and a mixed action, and extract reusable lemmas with constants and counterexamples.

**ARGUED · Choice.** Keep the Clay question. A family of positive gaps at fixed cutoff still needs a nontrivial continuum construction and a lower bound in physical units on its physical states. For the fixed-coupling problem I would minimize the error in (C) below. For rises, ask whether the *energy at a site* carries order-one spectral weight in the invariant sector at heat-bath rates of order the reciprocal volume. This concerns the fast rises specifically. Ruling them out would still allow slower rises at a summable sequence of widths. No result below proves a new order-one interval of couplings.

PROVED identifies a theorem proved in the named paper, scoped to the portion used. CHECKED describes my checks, including new deductions in this note. ARGUED indicates an incomplete audit or proposed use. FAILED identifies a particular broken inference. Numbers link through [the manifest](su2-lattice-2026-12.md). A citation to a local argument states what I used. No claims here depend on the reported numerical starting point.

| Question | Where I would start | What remains |
|---|---|---|
| Can one size pass at fixed coupling? | (A) and (B) below, then §5 | Bound a cut prediction. By (D) local trials have to reach at least order $(\log N)^{1/3}$ at fixed coupling. |
| Could the rise have width of order reciprocal volume? | §§1–3 and 8 | Control spectral weight of a single energy observable, including zero momentum. |
| Which effects distinguish SU(2) from the circle? | §§7–8 and 12 | Two scalar faces, a live pair and two noncommuting axes give real distinctions. Each leaves an obstacle to iteration. |
| How large must the box be? | §§4 and 10 | Every fixed size eventually fails. The width bounds at large coupling are insufficient to continue to all couplings. |
| Can we trust the finite tests? | §§6, 9, 11, 13–15 | Check the volume loss, trace normalization, and which limits the proof takes. |

## The most useful finite-box test I found

**CHECKED · Combining 25687462 §5, 25556016 Lemma 4 and the existing [diagonal path](../tools/diagonal-seam-su2-lattice-2026-12.md) and [Chebyshev filter](../tools/heat-cut-filter.md).** This tests the actual box at **one** coupling. Write $s=2k\ge4,\ N=(2s)^3$ and $p_s=2\log Z_s-\log Z_{2s}$ at that spatial section. On the shorter time torus change only the temporal faces across steps $0,k$, multiplying both couplings by the *same* $t\in[0,1]$. Use normalized Haar and weight $e^{\beta\operatorname{tr}U_p/2}$ per unmodified face, with the ordinary two-dimensional trace. Let $F$ be the centered sum of the $3N$ deficits $1-\operatorname{tr}U_p/2$ across step zero. Split links into eight classes by direction and parity of the root coordinate sum. $B_t$ is one redraw of a uniformly chosen class, with exact Wilson conditionals at that $t$.

For $\beta\ge1$ put $\delta=(\log(192\beta N)/(s-2))^2$. When $\delta<1$,
\[
 \boxed{\displaystyle
 \beta^2\int_0^1\|{\bf1}_{(1-\delta,1]}(B_t)F\|^2_{L^2(\mu_t)}\,dt\le\frac1{32}
 \quad\Longrightarrow\quad p_s<\log(7/6).}                            \tag{A}
\]
This tests one observable at spatial momentum zero, integrated over one parameter. Even arbitrarily slow modes are harmless to this test if they have no overlap with $F$. It would suffice to pass it at one size for each coupling. Section 5 gives the resulting all-larger-box conclusion. I have **not** proved the left side at a new coupling.

Here is the derivation. In 3D the paper's Theorem A(i) uses even $n\ge4$, widths $2n$, $\beta\ge1$, two *independently* weakened steps at $0,n/2$, and rate-one link heat-bath gap on centered gauge invariants at least $\gamma=(11\log(2048\beta^2n^4)/(2(n-2)))^2$, with $\gamma\le1$, for each pair of multipliers. Then $p_n\le1/8$. I checked the cancellation of open traces and the finite propagation proof of Lemmas 5.1 and 5.4. The dimension-dependent flux estimate later in that approach loses its decay in 4D by the paper's Remark 4.7.

The earlier library argument replaces this square of multipliers by a curve. Let $T$ be homogeneous transfer with spatial weights split in halves, $T_t$ change only the crossing weight, and $C_t=T^{(k-1)/2}T_tT^{(k-1)/2}$. Then $\operatorname{Tr}(C_t C_u)$ is the partition function with separate multipliers. Normalize $C_t$ to unit Hilbert–Schmidt norm. Its squared speed is the mixed derivative of the log pairing on the diagonal, hence $\beta^2\operatorname{Cov}_t(S_0,S_k)$, with $S_i$ the uncentered cut deficits. The covariance is nonnegative. The initial normalized operator is a rank-one projector, the final one $T^k/\sqrt{Z_s}$. Their overlap to the fourth power is at most $Z_{2s}/Z_s^2$ and at least $\cos^4 L$ for length $L<\pi/2$.

The library filter already retains the low spectral projection. I use that form and integrate its variance cost along the diagonal. A degree $k-1$ polynomial in $B_t$ normalized at one can be inserted in the cut covariance for free, since the two supports are at link distance at least $k-1$. Keep only updates touching the growing support and move them to the opposite observable. They all fix it. Map $[0,1-\delta]$ onto $[-1,1]$ in the Chebyshev polynomial and divide by its value at one. Its modulus costs at most $2e^{-(s-2)\sqrt\delta}$ there and at most one on the remaining band. Half-period translation preserves $B_t$ and exchanges the cuts. This bounds the covariance by the squared projection in (A) plus $2e^{-(s-2)\sqrt\delta}\operatorname{Var}_t S_0$.

Finally $-\partial_t E_t S_0=\beta(\operatorname{Var}_t S_0+\operatorname{Cov}_t(S_0,S_k))$ and $E_0S_0=3N$ by the free temporal links. Integrating pays just $3N/\beta$ for variance. Thus $L^2$ is at most the left side of (A) plus $1/32$, by Cauchy–Schwarz. $\cos(1/4)\ge31/32$ suffices. For $\delta<1/8$ a uniform single-link gap $\ge48\delta/(1-8\delta)$ on this diagonal would annihilate the projection, but is more than required. The [path calculation](../tools/diagonal-seam-su2-lattice-2026-12.md) gives the general parameters. This result works for U(1) too. A passing box need not pass (A).

### Optimizing the bound with local trials

**CHECKED · A second sufficient condition.** This is the estimate I would try first. Use $s=4q+2,\ q\ge1$, so $k=2q+1$. The two reflection planes through time slices $q+1$ and $3q+2$ exchange the cuts and fix the spatial links of both walls. Condition on those spatial links, denoted by $W$. In the open half containing step zero, including temporal links incident on a wall, take any real trial
\[
 G=\sum_{e\ {\rm in\ that\ half}} (I-P_e)h_e .
\]
Here $P_e$ is the individual link redraw at parameter $t$. Each $h_e$ can see its own half and the walls. Use measurable square-integrable trials in the joint law with $t$ uniform. Write $X=3N-E_1S_0$ for the expected homogeneous sum of the crossing half traces. Define
\[
 {\cal B}(G)=\beta X-\beta^2\int_0^1
 \left(2E_t[S_0G]-E_t[G^2]\right)dt .
\]
Then at any $\beta>0$
\[
 \boxed{ {\cal B}(G)\le1/8 \ \Longrightarrow\ p_s<\log(7/6) .}       \tag{B}
\]
For a trial with bounded spatial range the integrand needs only expectations of local functions, since a term of $G$ pairs to zero with any function ignoring its refreshed link. The accuracy required after summing over the $N$ positions is absolute. No spectral gap or data at a different $\beta$ enter.

**CHECKED · Exact loss.** Put $F=S_0-E_t S_0,\ C_t^*=\operatorname{Cov}_t(S_0,S_k)$. Given $W$ the two halves are independent reflected copies. Thus $C_t^*=\operatorname{Var}_t(E_t[F\mid W])$ and $E_t[G\mid W]=0$. Integration of the mean derivative used in (A) gives the exact identity
\[
 {\cal B}(G)=2\beta^2\int_0^1 C_t^*\,dt+
 \beta^2\int_0^1\|F-E_t[F\mid W]-G\|_2^2\,dt .                    \tag{C}
\]
The last integrand is half the mean square difference of $F-G$ and its reflection. This proves (B) by the same length bound. The infimum really equals the first term. For each $t$ the orthogonal complement of the sum of the redraw ranges consists of functions independent of all the free links, since the finite positive density is equivalent to Haar. The same argument includes $t$ as a conditioning variable. Equivalently one can approximate the optimizer by repeated sweeps, telescoping the single-link changes, with no claim of a useful rate. Even the exact optimum only certifies a sufficient length bound.

**CHECKED · First trial on the Wilson field.** Retain the temporal links across step zero based at even spatial sites. They share no faces, and each crossing face has exactly one such link. Let $r_e$ be the length of its sum of six staples and $m$ as in §1. Take $G$ to be the sum of the incident deficits minus their single-link conditional means for these links. Then $F-G$ is the negative centered version of
$R_t=\sum_{e\ {\rm even}}r_e m(\beta t r_e)$. Orthogonality and the conditional variance give
\[
 {\cal B}(G)=\beta E_1 R_1-\beta^2\int_0^1
   E_t\sum_{e\ {\rm even}} r_e^2 m'(\beta t r_e)\,dt .
\]
The two terms would cancel for an unchanged law of the staples. In fact their difference equals $\beta^2\int(\operatorname{Var}_t R_t+C_t^*)dt$.

**FAILED · A single such redraw at fixed coupling and large size.** Select at least $N/62$ odd temporal links whose spatial sites have disjoint sets of six neighbors. Greedy selection works because each has at most $6\cdot5$ competitors. Given all other links the selected links are independent and $R_t$ is a constant plus a sum of separate functions of them. Let $p_0=e^{-12\beta}$ times the Haar mass of the quaternion chord ball of radius $1/48$ at identity. The conditional probability for a link to be in this ball or its specified negative translate is at least $p_0$ for either choice. For any selected link the other factors in the six neighboring stars involve at most $6\cdot6\cdot3=108$ links. The event that these all lie in the identity ball has probability at least $p_0^{108}$ by successive conditioning. It involves no other selected link.

On this event switching the selected link between the positive and negative caps moves all six lengths from at least $11/2$ to at most $9/2$, by the triangle inequality for each product. Since $m$ is increasing, for $t\ge1/2$ the corresponding sums differ by at least $6m(9\beta/4)$. Use two conditional copies to bound the variance and then sum. Thus
\[
 {\cal B}(G)\ge \frac{18}{62}\beta^2 N p_0^{110}m(9\beta/4)^2 .
\]
This is extensive at every fixed $\beta>0$. This particular trial removes independent link noise but leaves local noise on the other parity. The next useful task is to approximate the **conditional fluctuation in (C)** by sums extending farther from the cut, with squared error bounded after summing over the whole slice. The [trial tool](../tools/cut-redraws.md) gives another finite implementation. The variational identity applies to the circle as well. The six-staple trial would use its circular tilted mean.


### How far must a successful trial reach?

**CHECKED · The failure extends to every bounded-range trial of the following form.** This is a reason to work with growing neighborhoods from the beginning. For a positive oriented link $e$ let its site be its root. Use maximum coordinate distance, periodically. For integer $r\ge1$ allow *arbitrary* $h_e$ supported on links rooted within $r$ of the root of $e$, and only terms with $e$ rooted within $r$ time units of step zero. No space translation symmetry of the trial is required. It may depend on size, $\beta$ and $t$. Let $a=12r+6\le s$, $D=4(4r+1)^4$ and $m(\beta)=I_2(\beta)/I_1(\beta)$. In the geometry of (B) with spatial lengths $2s$,
\[
 \boxed{\displaystyle
 {\cal B}(G)\ \ge\
 \frac{N}{32a^7D}\exp\!\left[-\beta\big(96(4r+1)^3+96(a^3+1)+12+32a\big)\right]\,m(\beta)^{4a}.}      \tag{D}
\]
Thus for **any fixed** $\beta>0$, passing (B) by this class of local trials requires $r\ge c_\beta(\log N)^{1/3}$ eventually. This is a lower bound on range for one certificate. It does not force long physical correlations or rule out a gap. If $a>s$ the asymptotic range requirement is automatic.

**CHECKED · Proof by transfer of local functions.** Average $G$ over all spatial translates. This can only decrease $\mathcal B$ by convexity, and preserves the class since the conditional projections transform with their links. It suffices to treat these translation-invariant sums. Set $U=S_0-G$ at a fixed $t$. Since a link redraw adds at most distance one around its own root, $U$ is a sum of terms of radius $r$, with root times of their supports in $[-2r,2r]$. Write $\mathcal E_s(U)=\sum_i E_t\operatorname{Var}_i U$ for the sum of conditional variances over individual links. Then
\[
 \mathcal E_s(U)\le D\operatorname{Var}_t U .
\]
Color links at root distance at most $2r$ differently, using at most $D$ colors by greedy coloring. Given the other colors the links in one color are independent, and each local summand sees at most one. The conditional variance of the sum is therefore additive over the links of that color. Average and sum over colors.

Reproduce the same functions, including every size-dependent coefficient, by spatial translation on the **periodic $a^4$ cube** with cuts at $0,a/2$. Denote its quantities by stars. Each nonzero $\operatorname{Var}_i U$ is a nonnegative function of the links rooted within $2r$ of $i$. Drop summands ignoring $i$ before taking that variance. All relevant times, even out to $4r$, avoid the second cut in both boxes. No neighborhood wraps onto itself. The local functions agree after relabeling since a single-link conditional integration uses just the incident faces.

Only the **surface** costs in comparing the laws. A face in directions $j,l$ uses roots $x,x+\hat j,x+\hat l$. At most $M=24(4r+1)^3$ faces meet both the root cube of radius $2r$ and its complement. For each direction there are two crossings per intersected line and three choices of the other direction. Conditional on the exterior, retain the common density of the internal faces. Each boundary factor costs at most $e^{2\beta}$ including normalization. Comparing the two laws, integrating and counting spatial translates gives
\[
 \mathcal E_s(U)\ge (N/a^3)e^{-4\beta M}\mathcal E_*(U_*).
\]
For a uniform estimate on the **small** cube, order its $4a^4$ links lexicographically by root and then orientation. Replace the links of a field by those of an independent field in this order. At any step the density of the intermediate pair, with the complementary field retaining all replaced variables, relative to the original pair is bounded by $e^{4\beta M'}$, $M'=24(a^3+1)$. Indeed each complete root prefix intersects each coordinate line in an initial segment. At most $24a^3$ faces straddle such a prefix and at most 24 more meet a partly processed site's four links. All other face weights cancel under the coordinate swap.

Telescope $U_*$ along the replacements and apply Cauchy with cost $4a^4$. Under the original product of the two Gibbs laws the replacement link from the second field is Haar by gauge symmetry. Charging at most $e^{12\beta}$ replaces it by the conditional redraw law of the first. The expected squared change is now twice the corresponding conditional variance. The factor two cancels the two-copy variance factor, giving
\[
 \mathcal E_*(U_*)\ge (4a^4)^{-1}e^{-4\beta M'-12\beta}\operatorname{Var}_* U_* .
\]
On the small cube the innovations are still in a single open half. Thus $\operatorname{Var}_* U_*$ dominates that cube's opposite-cut covariance by prediction from its walls. On the large cube $\mathcal B(G)=\beta^2\int_0^1(\operatorname{Var}_t U+C_t^*)\,dt$. The small integrated covariance times $\beta^2$ is at least $\arccos^2(e^{-p_*/4})$ by the endpoint angle and Cauchy, where $p_*$ compares periods $a,2a$ with this same spatial section.

**CHECKED · Keeping a second eigenvalue without a volume penalty.** In any homogeneous periodic spatial cube of side $\ge4$ the second-to-first physical transfer eigenvalue ratio is at least
$\zeta=e^{-32\beta}m(\beta)^4$.
Normalize the temporal convolution to have norm one. Delete all spatial face weights touching the four links of a single spatial plaquette, at most sixteen faces. Before gauge projection the remaining transfer factors into the four free convolutions and a transfer on the other links. The latter has a gauge-invariant top vector by simplicity of the strictly positive kernel. Its products with the constant and the plaquette character are orthogonal invariant eigenvectors at the top and at $m(\beta)^4$ times the top, by one-link convolution. Projecting therefore keeps both. Restore the deleted half weights on both sides. Test the span multiplied by the inverse half weight and bound the top by the maximum full weight times the truncated top. Min–max costs at most the ratio of maximum to minimum full weight, $e^{32\beta}$.

The largest thermal share at time $a$ is therefore at most $1/(1+\zeta^a)$ and bounds the purity from above. Since $2[1-(1+y)^{-1/4}]\ge y/8$ on $[0,1]$ by integration, $\arccos^2(e^{-p_*/4})\ge\zeta^a/8$. Combining proves (D). The [range tool](../tools/redraw-range.md) records the assumptions. The same proof uses $I_1/I_0$ for the circle.


## 1. A test in the sector that counting momenta discards

**CHECKED · New deduction from the conditional-update methods of 25555955 and 25556016 and the slab in §17 (file of the mass-gap project).** This works at every finite $\beta\ge0$ on an untwisted periodic four-torus. Use positive links with independent Haar reference and density proportional to $\exp(\beta H)$, $H=\sum_p x_p$, $x_p=\tfrac12\operatorname{tr} U_p$. Use the unshifted action throughout. Take time $s=2k\ge4$, spatial periods at least four, $N$ spatial sites and $V=sN$. Write $Z_j$ for the partition function at time length $j$ with this same section. Write $A,B$ for periods $s,2s$. The question uses $N=(2s)^3$ and
\[
 p=2\log Z_s-\log Z_{2s},\qquad l=1/100,\qquad h=\log(7/6).
\]
The one-box implication for $p\le h$ is §4, (9) (file of the mass-gap project), with dyadic propagation at a **fixed** coupling. It uses all three spatial lengths $2s$. The following derivative estimates need no propagation theorem.

Let $P_e$ condition on all links except $e$ in $A$, and $\mathcal H=\sum_e(I-P_e)$, one clock of rate one per link. Write $\Pi_0$ for translation averaging over **all four axes**, and $f$ for the sum of the six positively based half traces at one site, centered in $A$. Define
\[
 M_s(a)=\|{\bf1}_{(0,a]}(\mathcal H)\Pi_0 f\|_2^2,\quad
 D_s=Z_s Z_{3s}/Z_{2s}^2-1,\quad C_\beta=\min(36,6/\beta^2)
\]
with the continuous choice at zero. All norms here are in $A$. For every $a>0$,
\[
 \boxed{\quad |p'|\le 2V\sqrt{D_s}\sqrt{M_s(a)+C_\beta/(Va)},\qquad
 0\le D_s\le e^{p/2}-1 .\quad}                                      \tag{1}
\]
There is **no gap assumption**. In particular no assumption on the number of modes, or on nonzero momenta, is required.

**CHECKED · Likelihood proof.** Let $K_j$ be the kernel of $T^j$ with the spatial weights split in halves and time links integrated. Each temporal crossing factor $e^{\beta u\cdot v}$ is positive semidefinite by the tensor-power series. Multiplying over links, projecting onto vertex-gauge invariants (a commuting Haar average), and sandwiching by the half weights gives a positive operator with symmetric strictly positive kernel. Gluing gives $Z_j=\operatorname{Tr}T^j$ for $j\ge2$. The densities of the pair $(X_0,X_k)$ in the two boxes are $K_k^2/Z_s$ and $K_k K_{3k}/Z_{2s}$, with pointwise products. Thus
\[
 W=\frac{Z_s K_{3k}}{Z_{2s}K_k},\quad E_AW=1,\quad
 E_A(W-1)^2=D_s.
\]
Indeed the square cancels both short kernels and integrates to $Z_{6k}$. In eigenvalue weights $w_i=\lambda_i^s/Z_s$, $1+D_s=\sum w_i^3/(\sum w_i^2)^2\le(\sum w_i^2)^{-1/2}$.

Put $L=(kN)^{-1}\partial_\beta\log K_k$. This is a slab energy density with half spatial weights at the ends. Its mean in either endpoint law is the energy per site there by time translation. Reflection of the other half of $A$ gives $L=E_A(H/V\mid X_0,X_k)$. Differentiating the two partition functions therefore gives the **exact** identities
\[
 \frac{p'}{2V}= E_A[(1-W)L]=E_A[(1-W)\Pi_0 f],\qquad
 \Pi_0 f=(H-E_AH)/V.                                                \tag{2}
\]
This uses the common interior conditional law of a length-$k$ slab. It does not compare two Gibbs densities on different numbers of variables directly. Independently, tracing the differentiated power of $T$ gives the same variance factor $D_s$ as the squared norm of $1-w_i/\sum_j w_j^2$ under the $w_i$ law.

**CHECKED · The [period score](../tools/period-score.md) on the Wilson field.** Each link sees $r$ times a unit projection $X$ of a quaternion, tilted by $t=\beta r$, $0\le r\le6$. Its conditional contribution to $\langle H,\mathcal H H\rangle$ is $r^2\operatorname{Var}_t X$. The bound $\operatorname{Var}_t X\le1/4$ follows from the decreasing coefficient ratio in 25558250 Lemma 2, also derived below. For $t>0$, $Y=t(1-X)$ has density proportional to $e^{-y}\sqrt{y(2t-y)}$ on $(0,2t)$. Integrate the derivative of $y$ times this density, first alone and then against $y-EY$. Both boundary fluxes are zero and the singularity is integrable. With $b(y)=y/[2(2t-y)]$ this gives
\[
 EY=3/2-Eb(Y),\qquad \operatorname{Var}Y=EY-\operatorname{Cov}(Y,b(Y))\le3/2.
\]
The covariance is nonnegative by taking two independent copies. At $r=0$ the contribution vanishes. Summing over $4V$ links gives $\langle\Pi_0 f,\mathcal H\Pi_0 f\rangle\le C_\beta/V$. The only zero modes in this finite positive density are constants by successive removal of dependencies under product Haar. Above $a$ the squared norm costs at most $C_\beta/(Va)$ by spectral integration. Apply Cauchy–Schwarz to (2). This proves (1).

**CHECKED · What to test.** For a completed passage of width $w$ from $l$ to $h$ staying in the band, set
\[
 J_*=4\big[\arctan\sqrt{e^{h/2}-1}-\arctan\sqrt{e^{l/2}-1}\big].
\]
This is the integral of $(e^{p/2}-1)^{-1/2}dp$ between the levels. At some coupling on the passage, simultaneously for all $R>0$,
\[
 M_s(R/V)\ \ge\ \frac{J_*^2}{4(Vw)^2}-\frac{C_\beta}{R}.             \tag{3}
\]
Use the mean value theorem on that primitive, so no monotonicity of $p$ is needed. Thus $Vw\le d$ implies at least $J_*^2/(8d^2)$ of local squared weight at rates $\le R/V$ for $R\ge288d^2/J_*^2$. A lower bound $\lambda$ on the heat-bath gap in just the gauge-invariant, translation-invariant centered sector gives $w\ge J_*\sqrt{\lambda}/(2\sqrt{V\sup C_\beta})$ if it holds throughout the band. Even $V\lambda\to\infty$ suffices for $Vw\to\infty$. More economically it suffices that for every fixed $R$, $M_s(R/V)\to0$ uniformly on the passages. This last condition is equivalent to vanishing variance of the energy density there, by the same spectral split and then $R\to\infty$. The reduction localizes the missing estimate. It does not prove it.

**CHECKED · Return to staples.** Let $g$ be the centered sum of $r_e m(\beta r_e)/4$ over the four outgoing links of a site, $m(t)=E_t X$. There is a second exact identity
\[
 \Pi_0g=(I-\mathcal H/4)\Pi_0 f .
\]
Indeed $(I-P_e)H$ subtracts the conditional mean of the six incident faces, and each face has four incidences. Translations commute with $\mathcal H$. Thus the left side of (3) with $g$ in place of $f$ is at least $(1-R/(4V))^2 M_s(R/V)$ for $R\le4V$. This conclusion involves the observed staple field itself. For the conditional interior statistic $A_k=(4kN)^{-1}\sum_{e\text{ integrated}}E[r_e m(\beta r_e)\mid X_0,X_k]$ of §17 one has $|L-A_k|\le9/(2k)$ by counting the two spatial half layers and the missing fixed edges of temporal faces. Consequently at the same point
\[
 \operatorname{sd}_A(A_k)\ \ge\ J_*/(2Vw)-9/s .
\]
Here (2) first bounds the standard deviation of $L$ from below. Conversely an upper bound $\epsilon$ on that of $A_k$ throughout gives $Vw\ge J_*/[2(\epsilon+9/s)]$. The scale $R/V$ refers to a heat-bath **rate**, distinct from transfer energy.

**FAILED · Separation by this argument alone.** The identities extend to compact U(1) with real parts and the circular one-link mean. The coarse bound $C_\beta=144$ follows just from $|X|\le1$. The Wilson variance calculation used the quaternion density. A mixed plaquette action preserves the likelihood argument whenever the transfer is positive and the differentiated score is used, but generally loses the single linear tilt and hence this staple formula. A collective energy difference can be invisible to every nonzero momentum.


## 2. A one-dimensional obstruction after an exact Wilson transformation

**PROVED · 25556440, Theorems 1–3 and Proposition 5.** On even periodic tori of dimension $d\ge2$, every length $\ge4$, orient links from black to white. Split each face into paths $A,B$ of two links from the same white vertex to the opposite white vertex through the two black corners. Then $x_p=A\cdot B$ in unit quaternions. With independent Gaussian pairs of covariance $\Sigma=\left(\begin{smallmatrix}\alpha&1\\1&\alpha\end{smallmatrix}\right)\otimes I_4$ per face, $\alpha>1$, tilt the joint Haar and Gaussian law by
$\exp(\sqrt\beta\sum_p(\xi_1\cdot A+\xi_2\cdot B))$. Its link marginal is Wilson and conditioned on $\xi$ the black stars are independent. Write $\Lambda_\mu,\Lambda_\zeta$ for optimal variance over gradient-energy constants on gauge-invariant functions of links and of this Gaussian marginal respectively, using unit round and Euclidean metrics. For fixed sufficiently large $\alpha=\alpha_d$ and $\beta\ge1$,
$\beta\Lambda_\mu\le C_d(1+\Lambda_\zeta)$ and $\Lambda_\zeta\le C_d(1+\beta\Lambda_\mu)$. Neither constant is an explicit gap.

**CHECKED.** Completing the square adds $\beta(\alpha+x_p)$ per face. In Prop. 5 the common-rotation quotient near consensus has the grounded graph Laplacian as quadratic cost. Outside, summing tangent Hessians over four ambient directions gives $2(1-q)(2-q)$ per edge of dot product $q$. On the fixed connected star at least one term is bounded below away from consensus. The divergence-free right rotations and conjugation of the weighted derivative give the required positive energy there, with bounded cutoff errors absorbable at large parameter. In §4 the bad-star probability conditional on **any** links is at most $4n e^{-(2n+1)\beta}$, $n=2d(d-1)$, by choosing $\epsilon_0^2\alpha/16\ge2n+1$ and $1/\alpha\le\epsilon_0/2$. Comparing to the original star's conditional mean permits paying $e^{2n\beta}/3$ on the original measure. No maximum over the volume. The gradient estimate uses the two path links' total squared differential 6. In reverse the path map has squared norm at most $4(d-1)$ on velocities. I checked these steps, using standard Poincaré inequalities on convex domains and Gaussian space. For U(1) the Gaussian identity still holds, but the tangent sum becomes $-2q(1-q)$, negative for $0<q<1$. This proof of the comparison is specific to the higher-dimensional spin geometry.

**CHECKED · Trial on the actual first rises.** A simpler singular choice suffices for just the energy. Take **one** standard four-vector $z_p$ per face and tilt by $\sqrt\beta\,z_p\cdot(A+B)$ in the exponent. Only the square completion is used at $\alpha=1$. Given links, the vectors are independent normals with those shifted means. Put $q=V^{-1}\sum_p|z_p|^2$. In 4D
\[
 E(q\mid U)=24+12\beta+2\beta H/V,\qquad
 \operatorname{Var}(q\mid U)=(48+48\beta+8\beta H/V)/V.
\]
These follow by expanding $\|G+m\|^2$ with $24V$ independent standard normal coordinates. In particular a variance of order one in $H/V$ cannot be hidden by the auxiliary noise at fixed positive coupling. At $\beta\ge1$ a Poincaré constant for this marginal, even on **radial functions alone**, must be at least $V\operatorname{Var}(q)/(4Eq)$ by testing $q$. This conclusion does not use the large-$\alpha$ comparison.

There is a sharper qualitative test at **first** hits. In the setting of §§9,16 (file of the mass-gap project), assume ordered upper hits $b_j\uparrow b<\infty$ from the left, the initial passes, and $V_j w_j$ bounded on a subsequence. Here $s_j=16\cdot256^j$. Let $F$ be the infinite-volume log pressure per site, $m=F'_-(b)$ and $\Delta=F'_+(b)-m$. At $b_j$ every subsequential limit of $q$ has an atom at $q_0=24+12b+2bm$ **and** positive mass to its right.

Here is a check of the input to this assertion. Raising sides decreases pressure per site by the power norm inequality. On the band and below its upper edge, (9) of the local one-box note bounds the cube defects at all doublings by $u^2$, $u=(e^{p/2}-1)/(8020/100000)$. Telescoping the cube pressures costs $u^2/15$ per cube in log mass and hence $u^2/30$ for the half volume. Thus
\[
 e^{p/2}\le Z_s e^{-VF}\le C(p)=e^{p/2+u^2/30}.
\]
The common pressure follows by cutting into fixed cubes (surface error per site tends to zero). At lower hits take the unnormalized laws of $H/V-m$ multiplied by $Z_s e^{-VF}$. On any convergent subsequence their limiting Laplace transform at every fixed $t\le0$ lies between 1 and $C(h)$, by shifting the coupling by $t/V$ while below the first hit and using the left pressure derivative. Bounded supports justify passage to limits. Thus no mass is negative and the atom at zero has mass between 1 and $C(l)$. The bounded forward shift to the upper hit reweights by $e^{d x}$ in the limit, $d=\lim Vw$, leaving the atom unchanged. Total mass there is between $e^{h/2}$ and $C(h)$, and $C(l)<e^{h/2}$ since $u(l)<1$ and $l+1/15<h$. After normalization the atom has mass between $1/C(h)$ and $C(l)e^{-h/2}<1$. The noise formula transports this conclusion to $q$.

**CHECKED · Consequence for an explicit integral.** Write $\omega$ for uniform probability on $S^{24V-1}$, and $Z_v(y)$ for the Haar integral over a black star of $\exp(\sum_{p\ni v}y_p\cdot A_{p,v})$, with $A_{p,v}$ its two-link path. The density of $q>0$ up to a constant is
\[
 d_V(q)=q^{12V-1}e^{-Vq/2}
       \int\prod_{v\ {\rm black}} Z_v(\sqrt{\beta Vq}\,\omega)\,d\omega .
\]
At such fast upper hits there cannot be a size-independent finite $K$ such that on $[12,36+24b]$
\[
 d_V((x+y)/2)\ \ge\ e^{-K}\sqrt{d_V(x)d_V(y)}.                     \tag{4}
\]
Indeed the limiting support is inside $[24,24+24b]$. For the normalized density choose points $x_j$ approaching the atom with density tending to infinity (shrink intervals slowly), and $y_j$ a fixed distance to the right with density bounded below (use the positive limiting mass). Iterating (4) at dyadic fractions gives the geometric interpolation bound with penalty at most $2K$ by the recursion $K+K_{\rm old}/2$, and continuity fills the interval. The integral on the middle third would diverge. Even uniform bounded error in **one-dimensional** log concavity would therefore exclude these fast first hits.

**ARGUED · What remains.** The angular integral is the hard part of (4). Independence of black stars before spherical averaging gives no such inequality. The radial obstruction extends to U(1) with 12 in place of 24 for the Gaussian dimension per site, and a shifted testing interval. It uses the exact linear Wilson weight for the specific angular integral. Adding another plaquette interaction leaves a residual weight that need not factor by stars. The two ingredients that might discriminate are the star Hessian sign and the exact factorization. I have no proof of (4). See [the radial test](../tools/wilson-radial-test.md).

## 3. A finite chain that must see the rise

**PROVED · 25555620 §§2–4, Theorems 3–4.** All $\beta\ge1$, $d\ge2$, arbitrary finite sets of live links of the integer lattice or periodic cube of period $\ge3$, any fixed exterior, Wilson faces meeting a live link. The proof extends unchanged to rectangular periods $\ge3$. On each $S^3$ choose a maximal $r$-separated net for $r=1/(22\sqrt{(d-1)\beta})$ in geodesic distance. Use nearest-centre labels with any measurable tie break. At most $41r^{-3}$ cells per link. Write $\pi$ for their exact joint distribution and $G$ for conditional averaging given all labels. In $\mathcal D$ join labels differing on one link whose two centers are at distance $\le3r$, charging the squared difference once times $\pi_i\pi_j/(\pi_i+\pi_j)$. Then
\[
 \|f-Gf\|^2\le2\mathcal H[f],\quad
 \mathcal D[Gf]\le1372\mathcal H[f],\qquad
 (2+1372/\operatorname{gap}\mathcal D)^{-1}\le\operatorname{gap}\mathcal H
 \le\operatorname{gap}(\text{full single-label redraw}).
\]
The first lower bound is at least $\operatorname{gap}(\mathcal D)/2058$.

**CHECKED · Applying it to (1).** Use $f_0=\Pi_0 f$. The two energies and orthogonal variance decomposition imply
\[
 \frac{|p'|^2}{4V^2}\le D_s\left[
 \|{\bf1}_{(0,a]}(\mathcal D)G f_0\|^2+
 (2+1372/a)C_\beta/V\right].
\]
Here $\mathcal D$ in a projection denotes the positive operator of its form. Thus it is enough to bound low-rate weight of **one** centered label observable. With the same net on all links its translation momentum is zero. Gauge invariance of the label chain is unnecessary and generally absent. Even at $\beta=1$ the full label space grows exponentially in volume. Replacing its integrals by action values at the cell centers has no uniform justification. For the circle the same proof works with arc nets, even with the displayed oversized constants.

The crucial summation in Lemma 2 is a column-sum bound for the inverse response matrix, before summing over the link being changed. The mixed oscillation on a merged cell costs at most $25\beta r^2$, because each of the two diameters is at most $5r$. The transfer from pairs of adjacent cells to all edges uses disjoint edge color classes, with at most $343$ colors by packing and Vizing. In place of numerical rounding, $e^x-1\le x/(1-x)$, $\sqrt2\ge7/5$ give $\rho\le125/[3213(d-1)]$, hence $6(d-1)\rho/(1-\rho)\le750/3088<1/4$. The [cell tool](../tools/thermal-cells.md) spells out the argument.


## 4. Every individual Wilson box really crosses, with an explicit upper bound

**CHECKED · Combining 25678277 technical reference p. 14, 25552037 Lemmas 1–3 and 25549767 Lemmas 1–2.** At any fixed integer $s\ge4$, in exactly the geometry of §1 with all spatial periods $2s$,
\[
 \boxed{4(e^{p_s}-1)\ \ge\ 3-36s^2/\beta\qquad(\beta\ge3/2).}        \tag{5}
\]
Thus $p_s>\log(7/6)$ at every $\beta\ge16s^2$. Since $p_s(0)=0$, both levels are actually crossed at finite coupling. This is an upper bound on the coupling at failure of one size. It puts no ceiling on the range covered by allowing larger sizes.

**CHECKED · Lower side of the [rectangle bound](../tools/wrapped-rectangle.md).** In the periodic $(2s)^4$ box let $P_i$ be the **unnormalized** fundamental trace around a straight spatial cycle of direction $i$, based on a time slice. Then $E_B P_i^2\ge1$. Indeed the character square is $1+\chi_{\rm adj}$, and taking $i$ as time realizes the extra loop expectation as a nonnegative trace divided by the partition function. The transfer has one auxiliary adjoint color at the base vertex, with the simultaneous Haar projection on links and color. The temporal convolution commutes with that projection, so the transfer is positive.

For clarity, a rectangle with side lengths $n,m$ up to and including the periods has expected normalized trace $w(n,m)$. With $n$ along the time direction of period $D$, send a scalar slice function to its product with the open path matrix of length $m$ divided by $\sqrt2$, an isometry $J$ for the matrix Hilbert–Schmidt norm. On the two color indices the gauge action is fundamental and dual at the endpoints, including when they coincide. Integrating the time links on that part of the cycle inserts the simultaneous Haar projection on this enlarged space. The resulting transfer $T_c$ is positive by the same commuting projection argument. With $T$ the uncharged transfer,
\[
 w(n,m)=\operatorname{Tr}(T^{D-n}J^* T_c^n J)/Z_D .
\]
This follows by multiplying the two transported path matrices and closing the color indices, producing the normalized trace around the boundary. At exponent zero use the identity, including on null spaces. Inserting both eigenbases gives a positive sum with weights $|\langle v_j,Ju_i\rangle|^2$ multiplying $\lambda_i^{D-n}\nu_j^n$. Cauchy–Schwarz gives discrete log convexity including at the last step. Since $w(0,m)=1$, $w(n,m)\ge w(1,m)^n$. Exchange axes and repeat.

The one-plaquette inequality $w(1,1)\ge1-3/(2\beta)$ follows from the convolution proof in §6. Hence $E_B|1-W|^2=2(1-w(s,2s))\le6s^2/\beta$ for the wrapped rectangle $W$. This is the step that saves a factor of area over squaring a pathwise sum of distances. Its endpoints compare the two windings after conjugating one by the time transport. The trace difference has modulus at most $2|1-W|$ in quaternion norm. By translation invariance,
\[
 E_B P_i(0)P_i(s)=E_B P_i^2-\tfrac12 E_B(P_i(0)-P_i(s))^2
 \ge 1-12s^2/\beta .
\]

**CHECKED · Upper side.** Diagonalize $T$ and the three commuting spatial center seam flips simultaneously. These flips preserve the Haar measure, the plaquettes and the transfer kernel. Multiplication by $P_i$ changes **only** parity $i$. Thus each ordered pair of eigenvectors contributes to at most one of the three correlations and no diagonal pair contributes. For $w_a=\lambda_a^s/Z_s$,
\[
 \sum_i E_B P_i(0)P_i(s)
 =\frac{\sum_{a,b}w_aw_b\sum_i |(P_i)_{ab}|^2}{\sum_a w_a^2}
 \le4\frac{1-\sum_a w_a^2}{\sum_a w_a^2}.
\]
This proves (5), since $3-36/16=3/4>2/3$. The p. 14 argument in the technical reference was for a different cube defect and used the limit of flat connections. The quantitative estimate, periodic color indices and simultaneous parity count above are my application.

**CHECKED · Circle control.** The same strategy works with complex winding characters and conjugate correlations, unit modulus and disjoint parity changes. The one-face bound can use $1-E\cos\theta\le 1/\beta$ in the single-angle tilt. Indeed integration by parts gives $E\cos\theta=\beta E\sin^2\theta$, which alone is insufficient at the negative pole. Instead set $m=I_1/I_0$. It solves $m'=1-m^2-m/\beta$ by the same identity, with $m(1)>0$. At $1-1/\beta$ the right side is $1/\beta\ge1/\beta^2$ for $\beta\ge1$, so comparison works. Normalized circle harmonics increase by the successive-ratio argument including index zero. The analogue of (5) is $e^{p_s}-1\ge3-6s^2/\beta$ for $\beta\ge1$. This method cannot separate phases.

## 5. What one passing box buys at the other end

**PROVED · 25678277 technical reference, pp. 7–11.** For symmetric positive trace arrays on four integer sides at least two (fixed nonnegative spectrum in every direction, finite positive traces at all used powers), write $Q(s)=1-e^{-p_s}$. Theorem 1 gives for example $Q(s)\le 3/50$, $s\ge256$, gap at least $1/(20s)$ on **every** triple $Y_i\ge2s$, with excited relative trace at time $u\ge\max_iY_i$ at most $\exp[-u/(20s)]$. The table gives other choices. The threshold is on $Q$, not $p$. I checked the argument by deriving the following separate row with looser entrance and an elementary certificate, without using the paper's numerical table to draw a conclusion.

**CHECKED · Actual Wilson composition.** On the local hypothesis $p_s\le\log(7/6)$ at integer $s\ge4$, set $S=64s$. At the same coupling the gap on **every** spatial triple $Y_i\ge128s$ is at least $1/(128s)$, and
\[
 \sum_{j>0}(\lambda_j/\lambda_0)^u\le e^{-u/(128s)}
 \qquad (u\ge\max_iY_i).
\]
Indeed (9) of the local note gives $Q(S)\le p_S\le 2(8020/100000)(39/40)^{63}<1/30$. The only local input is this sixfold fixed-coupling step. The [secant calculation](../tools/binary-trace-secants-su2-lattice-2026-12.md) proves that $Q(S)\le1/30$ for $S\ge256$ suffices with rate $1/(2S)$. This includes unequal sides and odd integer target lengths. It does not replace the initial estimate of $p_s$. All the positive-trace arguments in this section work for compact U(1).

**PROVED · 25680650 §3.** For a compact Lie group and continuous positive central inversion-symmetric plaquette weight with nonnegative character coefficients, periodic axes at least two, $d\ge2$, put $x=p_L$ in the analogous $d$-dimensional shape. For $x<\log2$ define
\[
 r=\frac{e^x-1}{1+\sqrt{1-(e^x-1)^2}},\quad Q_2(x)=2\log(1+r^2),\quad
 F_d=Q_2\circ(2\,{\rm id}+Q_2)^{\circ(d-1)} .
\]
Below its unique positive fixed point $x_d$ in the admissible domain, the gap on sides $2^{j+1}L$ is at least $\log(x_d/x)/L$, infinite at zero. CHECKED merging the tail, expanding the four log traces in a transverse doubling, and the increasing positive series for $Q_2(x)/x^2$. The theorem gives $x_{2L}\le F_d(x)$ because the new transverse term rotates into a time doubling. ARGUED §6 Theorem 3 reports $p_2\le0.02254$ through $\beta=0.36$ for 4D SU(2), with gap at least $0.030$ on the dyadic sections. I did not rerun the enumeration or verify the floating arithmetic environment in §7. Its range does not reach the requested band.

**PROVED · repo-one-box §§2–4.** Under permutation symmetry and positive summable transfer spectra at all integer lengths, $d\ge2$, let $U=\log[Z_L/\lambda_0^L]$ on widths $2L$, $Q=4^{d-1}$, $w=QU$, $K=Q[(e^w-1)/w]^2$. For $0<Kw<1$ the dyadic gap is at least $-\log(Kw)/L$. CHECKED the identity from subtracting the bulk limit of $\log\lambda_0(a)/a$ at fixed other widths. Its remainder is nonnegative and decreasing by the excited trace in the rotated axis. Each width expansion costs at most four before time doubling squares the tail. $U\le p_L$ follows from maximum share exceeding purity. The linked update about $0.0099$ is outside this file. Uniformity for arbitrarily large aspect ratios or for thermal times growing arbitrarily slowly does not follow just by taking a dyadic vacuum gap.

**ARGUED · repo-box-v10 §§2–3,7.** Fixed bare coupling, $L\ge256$, $p_L\le0.058$ is claimed sufficient for $\lambda_2/\lambda_1\le e^{-0.01/L}$ on every triple of sides at least $2L$, and excited relative trace $\le e^{-0.01u/L}$ for $u\ge L$, widths in $[2L,2u]$. Its continuum implication uses a selected schedule, admitted physical periods divisible by four beyond a threshold, and a strict limiting supremum below $0.058$ uniformly in a running coupling window $|b-\bar b|\le\epsilon(R_0)$ satisfying Win. The schedule, appendices and continuum assumptions were not certified here. The lattice test in §7 uses $1/46$. Transport by $\kappa\log2$ in bare coupling per doubling, $\kappa>2/(3C_0)$, $C_0=12\pi^2/44$ for SU(2), would yield a passing size $\le2T_0 e^{b/\kappa}$ by induction. Even a proof of $Vw\to\infty$ in §1 supplies no such uniform increment. The physical-scale matching and asymptotic freedom constants are not a circle claim.


## 6. Uniform bounds on marks, angles and charges

**PROVED · 25549767 Lemmas 1–2 and Theorem 3.** In three dimensions with periodic $R\times R$ section, $R\ge3$, $\beta>0$, use deficits $d=1-x$. In this paragraph $T$ omits gauge projection and $Q=T/\|T\|$ or its equivalent ground-state Markov operator. For temporal marks on one step, replacing $e^{-\beta d}$ by $e^{-(1-t)\beta d}$ costs at most $(1-t)^{-3/2}$ per mark in positive operator order, $0<t<1$. For spatial marks the insertion $Q^{1/2}\exp(t\beta\sum d)Q^{1/2}$ costs the same product in **norm**. The paper treats a row and the section. The spatial assertion is a norm bound, with no comparison to a rare endpoint probability.

**CHECKED · Extension.** In four dimensions, rectangular periodic sides $\ge3$, any marks sharing a direction have the bound
\[
 E\exp(\beta\sum t_p d_p)\le\prod_p c_{(1-t_p)\beta}/c_\beta,\qquad
 c_b=2e^{-b}I_1(b)/b,\quad c_0=1,\quad 0\le t_p\le1.
\]
The [operator version](../tools/plaquette-moments-b26-su2-lattice-2026-12.md) retains the norm estimate for spatial marks with a common axis and covers mixed orientations with a fractional cost. The scalar comparison was already in the local library. I checked the spectral comparison by the adjacent Bessel ratios, the Haar projection and the trace root after rotation. In particular $E\beta d_p\le3/2$. For arbitrary distinct faces in 4D Hölder over four directions gives cost $(1-2t_p)^{-3/4}$ for $t_p<1/2$. U(1) has the same normalizer comparison with $c_b=e^{-b}I_0(b)$ and coarse power one by §4. Bounds on many large faces alone cannot couple two nearby energy phases.

**PROVED · 25552327 §§2.1–2.3.** In any $d\ge2$, $\beta>0$, on the lattice or periodic sides $\ge5$ exceeding the rectangle dimensions by more than two, freeze everything outside its edges. With $D=2(d-1)$, take $\kappa=(2d+1)/4$ for one face or $1/\kappa=(n-8)/D+8/(D+1)$ for perimeter $n$ and both sides at least two. For quaternion holonomy $C$ and $u\ge0$,
\[
 |EC|^2\le\frac{\kappa\beta}{\kappa\beta+3},\qquad
 E e^{-u(1-\operatorname{Re}C)}\le(1+u/(\kappa\beta+3))^{-3/2}.
\]
CHECKED the prefix flow, curvature cost and sum of three score inequalities in the [loop tool](../tools/loop-stiffness.md). Thus even given the slab walls each wholly free 4D face has expected deficit at least $2/(3\beta+4)$, by the tangent at zero. The gap between this scale and the unconditional upper bound permits an extensive difference. With one tangent direction the same argument on U(1) has 1 in place of 3. The related 25552222 bounds the density ratio of a length-$n$ simple loop given its exterior by $\exp(4(d-1)\pi^2\beta/n)$ via the same prefix rotation. Near Haar for long contours is compatible with rough local fields.

**PROVED · 25552348 Proposition 3, Theorem 4, Corollary 7.** On a finite loopless spatial graph of maximal degree $\Delta>0$, $N$ sites, periodic time $L\ge1$, continuous positive gauge-invariant spatial density, temporal coupling $\beta>0$, put
\[
 \epsilon_n=\sum_{j\ge2}j^2 [I_j(\Delta\beta)/I_1(\Delta\beta)]^n .
\]
Given all spatial links and any deterministic set of temporal links leaving at least $n\ge1$ free per line, the density of all time holonomies w.r.t. product Haar is between $(1-\epsilon_n)_+^N$ and $(1+\epsilon_n)^N$. Hence $1\le\operatorname{Tr}T^L/Z_L\le(1+\epsilon_L)^N$ without projection in the numerator. CHECKED conditional independence **on a single line given the rest**, subsequent averaging and the trace at identity. For the physical test, $\Delta=6$. Replacing both traces by unprojected ones changes $p$ by a number between $-N\log(1+\epsilon_{2s})$ and $2N\log(1+\epsilon_s)$. At fixed coupling this tends to zero exponentially because $\epsilon_s\le\epsilon_1 (I_2/I_1)^{s-1}$ at $6\beta$. Even a candidate jump at finite coupling can therefore be studied with time links set to one, up to this error in the **levels**. This does not justify differentiating an error bound. The [line estimate](../tools/holonomy-projection.md) gives a separate slope check. U(1) has the Fourier analogue. Static sources are a different sector. In particular the planar electrostatic logarithm of 25551751 uses **two** spatial dimensions. In three spatial dimensions the infrared integral of $|k|^{-2}$ is finite.

**PROVED · 25552037 Theorem 4, 3D only.** At $\beta\ge2$, integers $R\ge1$, all periods $\ge4R+20$, a center twist with bits $b_i$ has $Z_b/Z_0\ge\exp[-C(\beta/R^2+R)\sum_{i:b_i=1}L_i]$ with absolute $C$. CHECKED the rectangle argument and the spreading of a central defect on a transverse disk in Lemmas 1–3. I used the former in §4. The latter requires controlling the cost along the full defect. Even saturating the displayed lower bound would allow the ratio to tend to zero. Circle flux can also be spread. There is no 4D near-equality estimate here.

## 7. Two different local correlation questions

**PROVED · 25690991 Theorem 2.1.** On a periodic three-dimensional torus, all periods even and $\ge4$, $\beta\ge0$, use the untwisted law or the partition-weighted mixture over all eight twists. For two distinct incident faces keep just their signed half traces and condition on all links except the shared link. Let $\rho$ be their conditional maximal correlation, allowing arbitrary square-integrable scalar transformations. For $0<u\le1$ the probability that $1-\rho^2\le u$ lies between absolute positive multiples of $u^{3/2}$. Inverse moments exist exactly below order $3/2$. For compact U(1) the conditional supremum is one. Full holonomies determine each other for either group once the other links are fixed.

**CHECKED · Proof and 4D extension.** I read the whole paper. The rotation test in Proposition 4.1 is sound. In the 3D large-$\beta$ input the largest of three radii controls two transverse commutators, costing order $\delta^4$ after the remaining radial integral. The global power is $3N-1$ for $N$ sites. The reflected copies and twist averaging in Lemma 5.2 matter. I would not infer estimates for each separate twisted ensemble by that step. The cap in §6 is taken at a *second*, opposite, free link.

For untwisted periodic 4D periods $\ge4$, **including odd lengths**, I get the same two-sided law for all $\beta\ge0$. The [rotation tool](../tools/rotation-predictor-su2-lattice-2026-12.md) gives the proof and a six-staple constant. The periodic moment estimate of §6 replaces the need for the global near-flat count. In any slab conditioned on arbitrary walls the same two powers hold on $0\le\beta\le B_0<\infty$ with constants depending on $B_0$ provided the shared edge and the opposite edge in one face remain free. At fixed exterior to both those links the residual axis angle is just a scalar projection of the opposite edge, whose density is comparable to Haar on that bounded interval. This is genuinely different from U(1), where almost coincident multiples of the angle give arbitrarily good harmonic prediction even after a bounded positive tilt.

**FAILED · Direct propagation.** This is an environment probability, with no strict bound uniform in the environment. Other links can be fixed to make the axes identical. A function of an entire slice can also carry a common exterior variable straight through the test. The estimate does not bound the prediction of a sum of staples from two walls. Any iteration needs a decomposition into scalar face observations with controlled reuse of exterior information.

**PROVED · 25558250 Theorem 1.** Here two *distinct links* are free and share one plaquette. After an orthogonal change the density on two unit 3-spheres is proportional to $\exp(\beta X\cdot Y+\alpha\cdot X+\gamma\cdot Y)$ with arbitrary fields, $\beta\ge0$. One has $\rho^2\le\beta/(1+\beta)$ for maximal correlation of the two **vectors**. The theorem needs no favorable environment, dimension or volume. This applies on the 4D tori in §1.

**CHECKED · Sharpening at order one.** Retaining the Bessel ratio in the proof gives
\[
 \rho^2\le b/(1+b),\qquad b=\beta I_2(\beta)/I_1(\beta)\le\min(\beta,\beta^2/4).
\]
At $\beta=1$ this is at most $1/5$. The [pair tool](../tools/two-live-links.md) proves the strengthening and records the fiber calculation. I checked the entire paper. A circle counterexample uses $\alpha=-\gamma=2\beta a e$, $0<a<1$. Up to a constant the weight is $\exp[-2\beta|(X-Y)/2-ae|^2]$. The two circle maximizers have the same nonzero transverse sign within each pair, with opposite signs between maximizers. The mismatch set including zero signs has a strict exponential penalty by compactness. Reflection centers the sign. Thus $1-\rho^2$ can be exponentially small. Such fields can be made at parallel adjacent links with the joining links set to one, and five remaining unit staples at each link summing to the desired fields divided by $\beta$ on a sufficiently large lattice. The opposite parallel links providing these staples are distinct.

**FAILED · Sum of worst cases.** Each link has 18 neighbors. Even with zero fields at $\beta=1$ the linear coordinate correlation is $I_2(1)/I_1(1)>1/8$, using $I_2(1)\ge1/8$ and $I_1(1)\le e^{1/4}/2<1$. Zero fields can be realized by canceling the five unit staples on each side. Thus a uniform pair coefficient times 18 cannot pass the absolute row test in 25556016 Proposition 8. Keeping actual fields, signs and directions matters. Neither local separation above singles out Wilson against all other SU(2) actions.


**CHECKED · A stronger obstruction using 25555952.** The paper's Proposition 1 makes a conditional score on a 3D cross of five parallel links. In Theorems 2 and 5 it uses asymmetric tetrahedral fields and a saddle for a Langevin upper bound. I checked the factorization and the Rayleigh test, and use a separate symmetric choice. In 4D with periods $\ge6$, for one fixed exterior and every $\beta\ge1$, the **single-link heat-bath gap** on these five links is at most $C\beta^{15/2}e^{-3\beta/8192}$. The [explicit construction](../tools/five-link-barrier.md) cancels the extra pair of staples. Its score is $\sum_{j=1}^4(x+3v_j)\cdot y_j$ with the $v_j$ a regular tetrahedron in the imaginary subspace. At the two maxima $\sum\operatorname{Re}y_j=\pm4/\sqrt{10}$. One redraw cannot change its sign without one endpoint in the strip of absolute value $\le1$, where a direct concavity estimate gives the displayed action penalty. This uses a designed exterior. I claim neither a bottleneck for the periodic law nor positivity of the extra faces. U(1) already has a two-link obstruction.

**PROVED · 25558363 Corollary 5.** In every $d\ge4$ and all periods $\ge4$, for every $\beta>0$ a $-I$ face can be a strict local minimum of the negative log weight as a function of its four links with everything else held, Hessian $\ge\beta(2d-7)I$. CHECKED copying each link on its own neighboring faces makes the $2d-3$ outside contributions per edge positive. The offending face costs at most four by Cauchy. This also works on U(1). It blocks the automatic stability exclusion used in several 3D papers, including the well decomposition of 25553261.

**ARGUED · Field-dependent alternatives.** In 25552049 Theorem 1 and Corollary 3, for round $S^d$, $d\ge2$, a finite graph with orthogonal pair transport, couplings $\beta J_{ij}\ge0$ and fields $\beta h_i$, $\beta>0$, put $A_i=|h_i|-\sum J_{ij}>0$. The gap is at least $1-\lambda_{\max}((J_{ij}/\sqrt{A_i A_j}))$. I checked how the differentiated one-spin expectations use the tilted-sphere gap, taking that input as given. For a Wilson pair with both outside sums of length five it gives $\rho\le1/4$. Even this costs too much in the absolute sum. The hypothesis is not uniform and excludes the small-field example.

In 25555443 Theorem 7 and Corollary 8, on periodic sides $\ge3$, let $h_e=I-P_e$, $E=\mathcal H[f]>0$, $T$ the sum of squared projections of $h_e f$ onto linear coordinates transverse to each conditional tilt. For adjacent pairs call the environment good if both exterior field lengths are $\ge2+\epsilon$, and the extreme singular correlations from the quadratic expansion at the maximizing pair satisfy $\rho_{\max}\le r<1,\ \rho_{\min}\ge\rho_{\max}^2+\eta$. Let $B$ sum both squared innovations on each bad pair. For fixed positive margins and sufficiently large $\beta$, in 4D
\[
 T/E\ge(1-18r^2-\|\mathcal Hf\|^2/E-B/E-C\beta^{-1/2})/[18(r-r^2)] .
\]
CHECKED the summation of two-projection estimates, subject to the paper's uniform local asymptotics. As good pairs approach the flat pair, $r\to1/6$, giving $1/5$ in the successive limits if the two relative errors vanish. The required smallness concerns innovations **weighted by their squares**. A small bad-set probability for the field does not supply it. Neither the three transverse coordinates nor this limit transfers verbatim to the circle.

## 8. How much of a slow mode can hide on exceptional fields?

**PROVED · 25551775 Theorem 1, Corollary 4.** The [cycle criterion](../tools/heat-bath-cycles.md) puts the bottom of essential spectrum at **4** in the finite gauge-invariant sector of §1 for every coupling, even for arbitrary bounded strictly positive densities bounded away from zero with the symmetry. On all functions it is 1. CHECKED the smoothing of update words with a forest left untouched, the avoidance probability and the high-character sequence. U(1) works. In particular (3) for $R/V<4$ concerns a finite-dimensional space of genuine eigenfunctions, possibly with unbounded dimension as $s$ grows. There is no positive lower bound on the first one from this argument.

**PROVED · 25555998 Theorem 1.** For any finite product with a probability law, unit-rate coordinate redraws, $m$ selected coordinates, $0\le\phi_e\le1$ with $P_e\phi_e\le q<1$, let $N=\sum\phi_e$, and let $K_i$ bound its change under a change of coordinate $i$. For $0<q<\theta_0<\theta_1<\theta_2<1$ put $I(t)=(\sqrt{t(1-q)}-\sqrt{(1-t)q})^2$. If
\[
 \lambda+2\sum_i\sinh^2(aK_i/2)\le m I(\theta_0),\qquad a\ge0,
\]
then **every** unit $u$ in the spectral space $[0,\lambda]$ has
\[
 E[|u|^2{\bf1}_{N\ge m\theta_2}]\le
 \frac{\theta_1}{\theta_1-\theta_0}e^{-2a(\theta_2-\theta_1)m}.        \tag{6}
\]
CHECKED the Legendre transform, jump identity and maximization on the whole low space in the [localization tool](../tools/defect-localization-su2-lattice-2026-12.md). In Corollary 8 for an even torus select one direction on the even transverse sublattice, $m=V/2$. For $\phi_e={\bf1}_{\beta r_e(1-X_e)>b}$, $b>0$, the gamma tail of shape $3/2$ and rate one works as $q$ by the decreasing density ratio. For $\theta>q$ below one, conditioning on $N<\theta m$ moves low min–max values below $cV$ by at most $Ce^{-cV}$ on sufficiently large tori, with constants depending only on $d,b,\theta$. I checked the site estimate. The reverse spectral comparison also needs the other selected indicators to ignore each selected coordinate. I use only (6).

**CHECKED · Apply to the staples in §1.** In either sign take **all** $4V$ links, $\phi_e=1/2\pm r_e(X_e-m(\beta r_e))/24$, with zero residual for a vanishing field. Here $q=1/2$, $K_i\le19$ and $N-2V=\pm\mathcal H H/24$. For fixed $0<\delta<12$, take $\theta_2=1/2+\delta/24$ and split the intervening interval into thirds. For any fixed $R$ at large enough $V$ one can choose $a>0$ independent of volume for $\lambda=R/V$. Thus under **every** normalized squared slow mode the probability that $H/V$ and $\sum_e r_e m(\beta r_e)/(4V)$ differ by at least $\delta$ is exponentially small. Indeed their difference is $\mathcal H H/(4V)$. This version of staple replacement even allows the mode to be chosen after seeing the rare set. It still allows two distinct, self-consistent means. The bounded-score argument works for U(1) too.

**PROVED · 25556424 Theorem 1.** For periodic SU(2), $d\ge2$, $\beta\ge1$, integer $3\le L\le\min L_i$, and arbitrary square-integrable site fields $X(U,x)\in\mathbb R^3$, with counting measure in space, define $A$ by the form $\sum_{x,i} E|X(U,x)-\operatorname{Ad}_{U_{xi}} X(U,x+\hat i)|^2$. Then
\[
 \|X\|^2\le 6^{d+1}\big((128d\beta+2L^2) A[X]+L^{-d}\mathcal H[X]\big). \tag{7}
\]
CHECKED the full lower bound, including disjoint private links, the transverse small ball and the bad-box summation in the [adjoint tool](../tools/adjoint-refresh.md). A constant nonzero generator violates (7) for the circle since its adjoint is trivial. This is a genuine nonabelian effect. The covariant Green and low-eigenvalue estimates in 25556403, 25550941, 25551654 and 25552788 address this type of operator, with different choices of averaging and test field. They do not supply the missing upper bound on covariant variation of a scalar mode.

**CHECKED · Stronger use of the small ball.** At **each** site use two adjacent faces in the same plane with a common corner and private edges chosen by translation, periods $\ge4$. With imaginary based holonomies $a,b$ put $\pi^2=\min_{|n|=1}(|a\times n|^2+|b\times n|^2)$. For $\rho^2=1/(256\beta)$ in 4D, $\pi^2<\rho^2$ implies one of $|a\times\hat b|^2,|b\times\hat a|^2$ is below $2\rho^2$, outside null sets. For each family separately the private edge map is injective and the conditional probability is at most $1/32$. Apply (6) twice with $m=V$, $\theta_2=1/8$, $\theta_0=1/16,\theta_1=3/32$. One changed edge can affect at most eight tests in each translated motif. Thus the chance under any squared slow mode that more than a quarter of sites fail the two-axis test is at most $6e^{-aV/16}$ whenever $R/V+8V\sinh^2(4a)\le V I(1/16)$. This excludes almost everywhere abelian alignment even for a mode selected by (3).

**FAILED · Scalar leap.** Substitute $X=u n/\sqrt V$ for such a scalar unit mode and a fixed unit axis. Then $A[X]\ge(1-6^5 R/(VL^4))/(6^5(512\beta+2L^2))$. This is compatible with the scalar mode being arbitrarily slow. A proof would need to turn the scalar into a vector with *small* covariant cost, which neither (6) nor (7) does.


**CHECKED · Testing a real convexity proposal.** In 25552780 Theorems 1–3 the domain is a small Coulomb chart $\partial^* a=0,\ \|a\|_{\ell^d}<\epsilon$, links written as exponentials, gauge transformations supported at the interior sites. For a compact semisimple group, $d\ge3$, cube side $n\ge2$, trivial boundary, $\beta\ge0$, the negative log density there has Hessian at least $c(\beta\|dv\|_2^2+\|v\|_2^2)$ on transverse variations. Constants depend on the group and dimension. I checked the useful sign in the Jacobian proof. On transverse variations the derivative of the normalized Faddeev–Popov matrix at zero is symmetric, since the divergence term vanishes and the reversed edge changes sign twice. The square enters with a minus in log determinant. Its second derivative trace has the same favorable sign by the diagonal of a projection, and the Haar factor contributes one twelfth of the negative Killing norm with the favorable sign. I did not verify the full chart and nonlinear estimates. For U(1) this Jacobian curvature vanishes.

The chart itself is too small on large windows. On the actual 4D torus take $m$ distinct positive 12-faces in a fixed region and select the first edge of each. Count $\phi_e={\bf1}_{d_p\le1/(100\beta)}$ for $\beta\ge1$. Each conditional probability is at most $(1+3\beta)2/(100\beta)\le2/25$ by the transverse small ball in (7), and $K_i\le2$. If a gauge has round logarithms with $\sum |a_e|^4\le\epsilon^4$ on the region's edges, then
\[
 \sum_p d_p^2\le\tfrac14\sum_p(\sum_{e\in p}|a_e|)^4\le32\epsilon^4.
\]
At most $320000\beta^2\epsilon^4$ of the $m$ faces can miss the test. Thus when $m\ge640000\beta^2\epsilon^4$, the **union over all such gauges** has squared slow-mode mass at most $2 e^{-am/4}$ by (6) with $\theta_0=3/16,\theta_1=3/8,\theta_2=1/2$ and $R/V+8m\sinh^2(a)\le m I(3/16)$. Only $4m$ edges can change the count. For growing $m$ a fixed positive $a$ works. This tests a necessary condition even without boundary restrictions on the gauge. A proof using many small patches would still need to price their joints.

**ARGUED · Related results, with the operator specified.** For fixed $\beta$, 25556418 gives typical bottom of the *static* adjoint Laplacian of order $(\log\log V/\log V)^{2/d}$ on even tori of periods at least $\log V$, $d\ge2$. Taking an infimum over localized fields defeats a uniform static bound. In contrast 25556403 controls the sum beyond distance $r$ of mean squared adjoint Green entries from one site by $C\beta^{2-d/2}e^{-cr/\sqrt\beta}$ for $r\ge\sqrt\beta,\ \beta\ge1$, periodic cubes of side at least $\mu^{-1/2}$ for resolvent mass $\mu>0$, $d\ge3$. In 25552028 the **walk-averaged** adjoint transport conditioned on one exit $w$ has expected squared norm $\le C e^{-c|u-w|/\sqrt{1+\beta}}$ from $u$ in a box of sides $\ge C\sqrt{1+\beta}$ in dimension at least three, even with held exterior. I checked the statements and the distinction between path averaging and squaring. For U(1) adjoint transport is identity. The fundamental resolvent of 25552788 instead bounds the full mean squared column in 4D by $C\log(2+\beta)$ on sufficiently large tori depending on mass and coupling. A circle fundamental charge is also nontrivial. None of these estimates is a statement about propagation of gauge-invariant singlets.

## 9. Heat bath to transfer, and which limit is meant

Throughout this section use the rate-one normalization of §1. The transfer gap is measured above the vacuum in lattice time units. The mechanisms here also work with compact U(1) Wilson transfer unless a round SU(2) gradient is specified.

**PROVED · 25556016 Theorem 6.** Fix $\beta\ge0$ and take any weak limit as all even torus periods $\ge4$ tend to infinity. A lower bound $\lambda>0$ on the single-link heat-bath gap throughout the sequence gives transfer gap
\[
 m\ge-\log(1-\sqrt{\lambda/[6(\lambda+6)]}).
\]
The invariant sector suffices for invariant observables since the predictions and redraws respect the symmetry. The paper uses the real trace of a finite-dimensional unitary representation on a compact metrizable group, so use half our coupling for its unnormalized SU(2) trace. CHECKED the class comparison and nested predictions in [the half-space tool](../tools/half-space-prediction.md). The proof can use an infinite-volume heat-bath gap directly. It does not give the finite-box uniformity without a finite-section argument.

**PROVED · 25555955 Theorem 4 and Corollary 5, 25556016 Proposition 9.** Fix the spatial torus first, even sides $\ge4$. Let $E_i=\log(\lambda_0/\lambda_i)$ be positive finite transfer energies ordered with multiplicity, $h_L$ the heat-bath gap on time circle $L$. Then
\[
 \limsup_{L\to\infty}\frac{h_L}{h_L+6}\le6(1-\operatorname{sech} E_1).
\]
For $0<|\theta|\le\pi/2$ in the time momentum grid, let $x=6(1-\operatorname{sech}(E_n)\cos\theta)+o_L(1)$ with a common error for these momenta at fixed section and $n$. If $x<1$ there are at least $n$ spectral dimensions through $6x/(1-x)$ in that momentum. CHECKED the two-sided predictor and the periodic correction in [the two-neighbor test](../tools/two-neighbour-rayleigh-su2-lattice-2026-12.md). A uniform $\lambda$ for arbitrarily long times on **each** such section thus gives
\[
 E_1\ge\operatorname{arcosh}\!\left(1/[1-\lambda/(6(\lambda+6))]\right).
\]
The bound survives taking the spatial limit afterwards. The finite-time error need not be small at $L=s$ as the widths grow. This is why a statement about the first transfer energy cannot simply be substituted for the thermal trace in (1).

**PROVED · 25556008 Theorems 4 and 6.** For a periodic limit with all periods $\ge4$ tending to infinity, $W_s$ open in the spatial momentum torus, take $W=\{\theta:2\theta_i\ne0\text{ for all four }i,\ 2\theta_{\rm sp}\in W_s\}$ modulo $2\pi$. If along a subsequence the number of momenta in $W$ supporting any finite-volume heat-bath spectrum below $\lambda>0$ is $o(V)$, the limiting joint transfer measure gives no weight to
\[
 0<E<\tfrac18\operatorname{arsinh}(\sqrt\lambda/18),\quad
 2k\in W_s,\quad 2k_i\ne0\text{ for each spatial }i .
\]
CHECKED the mechanism. Invert the product of third differences on a compact subset of $W$. Positivity in each coordinate makes a separated correlation a mixture of powers, so differencing both ends gives a bound of order distance to power $-6$ along the largest coordinate. Summability in 4D gives $O(1/V)$ weight per momentum. A strict form surplus must occupy a positive fraction. The sweep through eight classes preserves translations by two. Each link has 18 possible interfering neighbors, giving energy after the sweep at most $18^2$ times lost norm squared. The Chebyshev filter then has contraction exponent $2\operatorname{arsinh}(\sqrt\lambda/18)$ per polynomial degree and the doubled sweep costs 16 layers. This counting argument annihilates the entire witness of (3). Theorem 5 of 25552237 gives the related bound $6\max(|1-z|,|1-\rho z|)^2$ on the infimum of the class form at even-time frequency $z$ on the innovation image when the squared transfer has spectrum in $[\rho,1)$, $0<\rho<1$. I checked its statement. Its innovation space also removes time invariants. The analogous 3D results 25552311 and 25552461 are less directly useful here.

**PROVED · 25556016 Proposition 7 and 25553266 Corollary 9.** With $\mathcal A$ the nonnegative round Langevin generator and Wilson normalization of §1,
\[
 \mathcal A/(\mathcal A+18\beta)\le\mathcal H\le C_4\,\mathcal A/(1+\beta)
\]
for periodic 4D cubes of side $\ge4$ at $\beta>0$ (the partner argument extends to rectangles). I checked the mixed Hessian sum for the lower bound and the assignment of a free parallel partner one step away for the upper, taking the two-spin comparison in the latter as input. The assignment still works with whole directions held. Arbitrary isolated free links may have zero field, losing the $\beta$ gain. ARGUED 25552566 Theorem 2 and Corollary 3 give the same comparison on rectangular periods $\ge4$ or any infinite Gibbs state, $d\ge2$, replacing 18 by $6(d-1)$ and $C_4$ by $C_d$. On common reducing subspaces the inequalities pass to spectral bottoms by monotonicity. In infinite volume the common kernel includes all tail-measurable functions. I checked this use, without certifying essential self-adjointness. The sharper asymptotic comparison 25555254 Theorem 1 gives for each fixed $\epsilon>0$ heat-bath min–max values at least $\min(c,(1-\epsilon)\lambda_k(\mathcal A)/(6\beta))-e^{-c\sqrt\beta}$ at sufficiently large $\beta$ with at most $e^{c\sqrt\beta}$ variables. It loses on exponentially slow tunneling and does not cover arbitrary sizes at fixed coupling. The upper comparison's sphere-pair input does not automatically transfer to the circle.

**CHECKED · Low-rate consequence for §1.** The first form inequality implies for a unit vector $u$ in the slow space at $\beta>0$,
$\|{\bf1}_{(b,\infty)}(\mathcal A)u\|^2\le(1+18\beta/b)R/V$.
This compares overlaps without assuming commuting generators. Taking $b=K\beta/V$ costs $R/V+18R/K$. The gradient of an unrestricted heat-bath vector can have infinite norm. Projecting first avoids using a nonexistent unbounded-form estimate.


## 10. What the high-coupling asymptotics say about a rise

**PROVED · 25553273 Theorems 1–2.** For a compact connected Lie group of dimension $\nu$ and smooth central nonnegative deficit vanishing only at identity with positive Hessian there, dimension $d\ge2$, periodic lengths $\ge\beta^{1/(2d+3)}$, sufficiently large $\beta$, write $Z^-$ for the integral of the negative deficit exponential. Uniformly for $t$ in any fixed compact subinterval of $(0,\infty)$,
\[
 V^{-1}\log[Z^-(t\beta)/Z^-(\beta)]
 =-\tfrac12(d-1)\nu\log t+O(\beta^{-1/(2d+3)}\log\beta).
\]
The constants depend on the action, group, dimension and interval. CHECKED the short-strip maximum link bound after tree gauge, the nonlinear comparison in Lemma 5 and both sides of Proposition 6. Blocks of side $M=\lfloor\beta^{1/(2d+3)}\rfloor$ have relative quadratic error $O(\sqrt{M^{2d+1}\log\beta/\beta})$ on the retained energy range. Restrict crossing links and the cotree coordinates of boundary faces to radius $\beta^{-1/2}$ for the lower bound. The principal Gaussian covariance on the boundary has eigenvalues between a fixed positive number and $CM^d$ after scaling, so the logarithmic price is $O(M^{d-1}\log\beta)$ per block. The determinant cancels in the ratio. U(1) has the same result with $\nu=1$.

**CHECKED · Apply [temperature secants](../tools/pressure-secants.md) without differentiating the error.** For a completed band ending at $b\to\infty$, (5) gives $s\ge\sqrt b/4$ and $V=8s^4\ge b^2/32$. In particular the period hypothesis holds eventually in **both** boxes. At every $\beta\in[b/2,b]$ on the band the two secants at $1\pm\sqrt{\eta}$, $\eta=\beta^{-1/11}\log\beta$, trap the mean $\beta(6-H/V)$ within $O(\sqrt{\eta})$ of $9/2$. Subtract the two energy means and use (2). The leading terms cancel. Therefore
\[
 \boxed{Vw\ \ge\ c b^{1+1/22}/\sqrt{\log b}}\qquad (b\text{ sufficiently large}). \tag{8}
\]
If $w>b/2$ this is automatic. This estimate uses no assumption about a jump. At bounded $b$ the errors need not shrink with volume. Even at large $b$ the estimate is compatible with a summable sequence of widths.

**ARGUED · Sharper conditional version.** In 25678277, file 05, Proposition MS1, use a faithful real orthogonal realization (realify the SU(2) doublet). For four periodic axes of lengths $\ge128\lfloor\sqrt\beta/(\log\beta)^{12}\rfloor$ eventually at large $\beta$, any two faces $p,q$, $h=1+$ periodic maximum distance of their bases, and $P=d_1\Delta^{-1}d_1^*$ the infinite lattice curl projection at a nearest lift, the assertion for $E_p=\beta d_p$ is
\[
 E E_p=\nu/4+O((\log\beta)^C/\beta),\qquad
 \operatorname{Cov}(E_p,E_q)=\nu P_{pq}^2/2+
 O((\log\beta)^C(\beta^{-1}h^{-4}+\beta^{-2})).
\]
Here $\nu$ is group dimension. I checked the final subtraction and color contractions on pp. 20–21, including the mixed term controlled by $2\beta^{-3/2}h^{-2}\le\beta^{-1}h^{-4}+\beta^{-2}$. The multiscale approximation and its upstream estimates were not audited to that precision. **If its first line is valid**, the preceding same-box comparison gives $Vw\ge c b^2/(\log b)^C$, already without using covariance. The second line gives another check. Since $P$ is an orthogonal projection, its squared entries per row sum to at most one on distinct lifts. Summing the error gives
\[
 \operatorname{Var}(H/V)\le C(\log\beta)^C
 \left[(1+\beta^{-1}\log s)/(\beta^2 V)+\beta^{-4}\right].
\]
The additive floor survives arbitrary large volume at fixed coupling. This includes U(1). It cannot prove disappearance of the limiting jump.

**ARGUED · Fixed volume is singular.** In 25548773 Theorem 5(b) on each fixed 4D periodic SU(2) torus the paper claims $Z^-(\beta)=\beta^{-(9V-3)/2}(C_4\log\beta+O(1))$ with $C_4>0$ depending on the torus, and convergence of the four wraps to uniform central tuples. This uses a borderline radial integral for commuting holonomies. I checked the exponent in the consequence, without auditing its uniform stationary-phase expansion near the singular locus. It would give $p_s=\tfrac32\log\beta+\log\log\beta+O_s(1)$, consistent with (5). The actual argument for (5) avoids this asymptotic. U(1) has continuous toron angles and no such concentration on a finite center.

**ARGUED · Other pressure statements.** Theorems 1–2 of 25556393 for fixed arbitrary surface links on a cube of side $n$ give, for $\beta\ge1$, expected interior deficit $\le D_{\min}+ C n^d\log(2+\beta/n)/\beta$ where $D_{\min}\le Cn^{d-1}$. In 25556485 Theorem 1 for compact connected groups the negative-deficit log integral per cell after adding $\beta D_{\min}/V$ equals $-\nu(d-1)\log\beta/2+C_0+O((\log\beta)^2\min(n,\beta)^{-1/(3d+15)})$ on boxes with least side $n$ and arbitrary held surface, or periodic boxes, when both parameters are sufficiently large. The leading term is insensitive to walls after subtracting the minimum. This does not bound derivatives for two walls to $o(1)$ at fixed $\beta$. Both mechanisms include U(1).

## 11. Exterior data and physical observables

**PROVED · 25678277 file 04, (ST8)–(ST9).** On a periodic physical cube of period $P$ divisible by four, $t>0$ even, $P>2t$, mesh fitting the positions and fine enough to stay inside the two half-slabs, let $Y$ be half the sum over the four sign choices of the normalized real trace in plane 23 minus that in plane 01. It is centered by exchange of the planes. On the two walls at time $0,P/2$ record all spatial links. For $F_j=E[Y(t/2,j,0,0)\mid\text{walls}]$, $D=EF_0^2>0$, the ratio $g(j)=EF_0F_j/D$ equals the Wilson correlation at separation $(t,j,0,0)$ divided by that at $(t,0,0,0)$. Group both walls into unit strips by the first spatial midpoint coordinate. Reveal them in the same independent cyclically invariant random order for all $j$. Let $p_i$ be the mean square prediction increment for $F_0$ from strip $i$ divided by $D$. Then
\[
 \sum_i p_i=1,\quad \max_i p_i-1/P
 \le\tfrac12\sum_i|p_i-p_{i-1}|\le\sqrt{1-g(1)^2}.
\]
CHECKED conditional reflection of the two open halves, orthogonality for the **common** order, and the shift inequality in [the strip tool](../tools/strip-variance.md). No assumption on conditioning stability is needed. U(1) obeys this finite statement.

**FAILED · Substitution in (2).** A spatially invariant score has equal strip energies under this randomization, so $\max p_i=1/P$. Furthermore on the symmetric long cube the plane-exchange odd $Y$ has zero covariance with the total action exactly. A small exterior prediction of $Y$ need not imply a small exterior prediction of scalar energy.

**ARGUED · Conditional physical conclusion of file 04.** First take the matched mesh limit, then the chosen periods to infinity, then even $t\to\infty$. Write $g_t$ for the first two limits, $m_*$ for the infimum of phase gaps. The paper derives
\[
 m_*\le b=\lim t(1-g_t(1)^2)\le2m_*,
 \quad g_t(\lfloor\sqrt t\rfloor)\longrightarrow e^{-b/2}.
\]
I read this file in full. Besides a single scalar matching the two separated pairs, it needs smooth covariant separated correlations, a symmetric stress tensor with translation Ward identity, total positive-time words, a unique vacuum and nonempty complement per phase, joint spectral cone, bounded slab insertion and composition with the stated uniformity in spatial diameter, and continuous phase correlations with full-support averaging. These are hypotheses. I followed the divergence-free stress cutoff and the spectral optimization at the nearer face. The last shift limit follows by integrating the decreasing logarithmic slope of a positive Laplace transform over $\sqrt{t^2+j^2}-t$. A single finite reading bounds this slope from above. Adding a tiny weight arbitrarily close to zero changes the edge while preserving any finite list of positive-tolerance readings. No Wilson large-time separation estimate or verification of the underlying continuum construction was obtained.

The companion files require the **same** matched trajectory and analytic inputs, not an arbitrary existence theorem. Their conclusions are conditional here.

| File and statement | Scope, check and limitation |
|---|---|
| 08, (HT1)–(HT2) | At mesh $h$, for fixed $c>0$, finite $q\ge1$, $\beta^c\le t\le h^{-1}$ lattice steps, the $L^q$ norm of the exterior prediction of $Y$ outside the open cube is bounded by $\beta^{-1}t^{-4+o(1)}$ and a separated pair by $\beta^{-2}t^{-8+o(1)}$. The projected error after stress calibration is $h^{3/8-o(1)}$ at fixed positive physical separation up to one. I checked the final disjoint conditioning, not the multiscale input. |
| 09, (PD1) | With one scalar for all sites, $R=c_{N,p}Y-X$ for the registered stress mark $X$. Fixed-order physical lattice differences at pairwise physical distances at least $r>0$, fixed arity, with $j>0$ residual factors give correlations $O_\epsilon(h^{3j/8-\epsilon})$, and $O(1)$ at $j=0$. I checked the quantifiers. No estimate uniform in arity, derivative order or shrinking separation. |
| 10, (CA1) | For $V_{ij}$ half the sum of deficits over signed orientations, $D_h=V_{02}+V_{03}-V_{12}-V_{13}$, take $H_h(w)=E D_h(w)D_h(0)$. With calibration from its two- and three-point data (CA6), $-3c_h^2H_h(t(e_0+e_1)/\sqrt2)/4$ converges in the ordered limits to the phase average of three reflected momentum-density returns. I checked what needs matching. No positive lower spectral edge follows from calibration. |

All three concern compact connected simple groups on the selected construction. I would carry the finite reflection identities to U(1), without importing any of their trajectory or continuum hypotheses.

**PROVED · 25552433 Corollary 5, useful part in any dimension.** On the short periodic box of §1 let $I$ be the mutual information of the two opposite spatial slices. Their joint density is $K_k^2/Z_s$. Its affinity with the product of the marginals is a matrix element of $T^k/\sqrt{Z_s}$ between unit vectors given by square roots of the marginals. Jensen puts the affinity above $e^{-I/2}$. Thus $Z_s/\lambda_0^s\le e^I$ and **$p_s\le2I$**. This proof works in 4D and for U(1). The mutual information of *all* variables in both slices is needed. The existing [swap-affinity entry](../tools/swap-affinity.md) gives the more direct estimate from approximate reconstruction.

**ARGUED · Theorems 2–3 of 25552433.** On 3D periodic even lengths $M_1,M_2,t\ge4$ take $\beta$ sufficiently large, pitch $2\le K\le\beta^{1/50}$ dividing both $M_i\ge2K$. Take $K^6\le L<t/4$, grid histories as above of radius $L$ at times $0,t/2$, and their gauge orbits $H_0,H_1$. For absolute $c>0$ let $\delta=4M_1M_2 K^{-2}\exp(-c\lfloor L/K^6\rfloor)\le1/2$. Then the paper bounds $I$ by $I(H_0;H_1)+2\delta(12\beta M_1M_2t+2\log(1/\delta)+1)$. I checked the entropy and trace use, without verifying the four-copy exchange estimate in every grid cell. A 4D extension needs separating spatial surfaces, since a 3D spatial region is not separated by a one-dimensional grid. The information between those surfaces would remain to be bounded.


**PROVED · 25552072 Theorem 1 and Corollary 2.** On a periodic SU(2) cube of side $N$ in $d\ge2$, $\beta\ge1$, fix $K>0$ and an $R^d$ box, $R\ge R_0$, $N\ge R+C(\log R)^{1/d}$. Given all edges not touching the box, two adaptive rounds of $\le CR^d$ real quaternion traces of length $\le C(\log R)^{1/d}$ recover all edges up to gauge in the box except with probability $R^{-K}$ or less. On the good set with same exterior and same reference choices, trace errors $\eta\le c\beta^{-3/2}$ cost at most $C\beta\eta$ in link norm. For the record $\mathcal S$, $E\operatorname{Var}(f\mid\mathcal S)\le2\mathcal H_{\rm near}[f]+R^{-K}\operatorname{Var}f$ for invariant $f$, with near edges in the logarithmic enlargement. Constants depend on $d,K$. CHECKED the orthogonal frame comparison, recovery of the center signs from cycles and exceptional-cell variance summation. A normalized slow vector on that cube of rate $\le a$ therefore has unexplained weight at most $2a+R^{-K}$. The cost is a volume's worth of local measurements. The corner-wall problem would require eliminating the interior data. A circle has no three independent imaginary axes. Real traces alone also admit conjugation ambiguity at trivial exterior.


## 12. Further tests of the missing hypotheses

**ARGUED · 25556497 Theorem 1 and Corollary 8.** For the law proportional to $\exp\beta(\operatorname{Re}(x_1\cdots x_n)+\sum a_i\cdot x_i)$ on unit quaternions, $n\ge2$, $\beta\ge0$, $0<a_0\le|a_i|\le A$, the round Poincaré constant is bounded and the rate-one gap is at least $c/(1+\beta)$, constants depending on $n,a_0,A$. For a Wilson box or torus in dimension $\ge3$ with sides $\ge4$, arbitrary held links, condition on everything outside separated free squares (no face touches two different squares in links). Keep just squares for which all four exterior sums have length $\ge a_0$. CHECKED their simultaneous redraw costs at most $C_{d,a_0}(1+\beta)$ times the sum of individual redraw energies, by tensorization given the exterior. The single-loop theorem additionally needs uniform estimates at degenerate maxima, not audited here. Exactly zero fields permit a product substitution. Arbitrarily small nonzero fields are a separate case. The opposed-field circle example in §7 rules out the corresponding general word theorem. The five-link cross is not a single word.

**PROVED · 25553215 Theorem 1.** In a finite product of compact Lie groups with density proportional to $e^{\beta S}$, $\beta>0$, $S$ twice continuously differentiable with absolute directional second derivatives $\le\Lambda$ along unit invariant flows, partition coordinates into $m$ classes. For fixed unit Lie algebra direction $x$, let $K$ sum the redraw residuals of each class intersected with $\operatorname{supp}x$. Then as forms for $r>0$,
\[
 {\bf1}_{|\partial_x S|\ge r}\le
 \frac{2^{m+4}m e^{\Lambda/2}}{(1-e^{-\Lambda})^2}K+
 \max(4,e^{2\Lambda})e^{-\beta r^2/(8\Lambda)} .
\]
CHECKED the ordering of the translations and the geometric sum in [the force tool](../tools/force-event.md). On even 4D tori of periods at least four use $m=8,\Lambda=24$ and $K\le\mathcal H$. The tail applies under each squared mode in (3), including for a collective direction chosen in advance. It does not control the supremum over directions depending on all links. U(1) also satisfies it.

**PROVED · 25553275 Theorem 3, Corollary 5 and Proposition 6.** On a periodic $d$-cube, $d\ge2$, compact matrix Lie group with normalized real trace Wilson action, $\beta\ge1$, fix a finite link block $B$ with its incident neighbors, diameter less than half the period. Let $K$ be any compact set of these local configurations disjoint from those with zero derivative in $B$ and negative semidefinite Hessian of the score there. The count of translates in $K$ under any unit squared function $|v|^2$ has expectation $\le C(V e^{-c\beta}+\mathcal H[v])$, constants depending on group, block, $d,K$. CHECKED the choice of increasing direction, the uniform finite subcover and summing the conditional costs. A linear or quadratic increase of the score yields an integrated translation cost of order $\beta^{-1/2}$ or better. The heat-bath comparison after resolvent smoothing costs the reciprocal order. The compact set must exclude weakly stable points, including the four-link example in §7.

For seven free spins with end spins fixed to one and eight nearest-neighbor dot products, the equally spaced full turn is trapped on the circle. The paper bounds the exit quotient for winding one with all steps $<\pi/2$ in magnitude by $C\beta^{7/2}e^{-0.18\beta}$. I checked the energy barrier expression $1+7(1-\cos(3\pi/14))-(8-4\sqrt2)$, without relying on its decimal evaluation. On the quaternion sphere bending transversely with amplitudes $\sin(j\pi/8)$ has score second derivative $8(\cos(\pi/8)-\cos(\pi/4))>0$. Thus this particular twist escapes at order one by the theorem. This is a different pinned model from the cross in §7.

**ARGUED · 25552219 Theorems 1–2.** For periodic $d\ge3$, least period $N\ge8$, $\beta\ge1$, $v$ in the Langevin spectral interval $[0,\beta]$, take $D=\|\nabla v\|^2$. Let $w_y$ be supported within fixed maximum distance $\rho\ge1$ of $y$, at each point a sum of gradient components on links there multiplied by local matrices of norm $\le1$. Use the unnormalized adjoint Laplacian $Q$ of §8, allowing arbitrary orthogonal transports of this range in one fixed direction. For $1/N\le h\le1$ and $K\ge0$,
\[
 \sum_y E\langle w_y,{\bf1}_{[0,h]}(Q) w_y\rangle
 \le C_{d,\rho,K}D h^{d/2}\min(1,(\beta h)^K).
\]
I checked the even-walk-power reduction and summation. The once-traversed links estimate for dependent sources is additional input. When $N\ge\beta^2$, replacing the projection by $(Q+\alpha)^{-2}$ at $\alpha\ge N^{-q}$ in 4D costs at most $C_{\rho,q}D\log(2+\beta)$ for fixed $q>0$. This can be used after the Langevin projection in §9. The missing cross terms for $\sum_y w_y$ are exactly what one needs to track for a coherent slow variation. A trivial circle adjoint cannot provide the low-frequency suppression.


**PROVED · 25552030 Theorems 1–2.** For a finite chain of Euclidean blocks with a smooth nearest-neighbor potential of Hessian between $mI,MI$, $0<m<M$, on a neighborhood of all space or a bounded closed coordinate box, add any smooth convex potentials within blocks. For smooth bounded-gradient functions on layers through $i$ and from $j>i$ respectively, the covariance in absolute value is at most
\[
 \frac{e^{-a(j-i)}\|\nabla f\|_2\|\nabla g\|_2}
 {m-(M-m)(\cosh a-1)/2},\quad 0\le a<\operatorname{arcosh}((M+m)/(M-m)).
\]
CHECKED the alternating-sign conjugation and the gradient resolvent step in [the chain tool](../tools/convex-chain.md). This is group independent. **FAILED** for the joint Gaussian coordinates in §2 at $\beta\ge2$. At zero, every path on a star is Haar with covariance $I/4$ and pairs of paths are orthogonal by integrating a link belonging to just one. There are two stars per face. The negative log Hessian there is $(1-\beta/2)I$. On the circle it is $(1-\beta)I$. This test leaves (4) open.

**ARGUED · Theorem 4 of the same paper.** On a periodic $N^2\times P$ 3D SU(2) lattice with $\beta$ sufficiently large, $N,P\le\beta^\nu$, $q\mid N$, $2\le q\le\min(N/2,\beta^\alpha)$, $0<\alpha<1/8$, use disjoint time windows of half-length $L\ge C q\log(2q)\log\beta$ around two slices. Record all spatial links on the square grid of pitch $q$ and temporal links above its vertices within those windows. For any $k,\nu\ge1$ the two histories with two separate reconstruction kernels give forward relative entropy error $\le\beta^{-k}$ for the joint histories and slices. The constants depend on $\alpha,k,\nu$. I checked the quantifiers and the chain input. The good-coordinate and exception estimates are additional obligations. This would still leave the dependence between the recorded histories. Neither a fourth-dimensional version nor a circle version follows from the chain estimate alone.

**PROVED · 25694870 Theorem 1.1.** With exactly **one time step**, $\beta\ge1$, $d\ge2$ spatial dimensions and periodic transverse lengths $\ge4$, the spatial transfer restricted to odd parity under $V_x\mapsto V_x^{-1}$ for all temporal links has norm at most $\lambda_0 e^{-c_d/\beta}$. In a periodic limit, separated local observables supported in opposite half-spaces at distance $r$ along that axis, at least one odd, have absolute covariance at most $e^{-c_d r/\beta}\|f\|_2\|g\|_2$. With $L=8d+8$, $a=2^{-14}\sqrt{3/(d+1)}$, $\rho=[2(L+9/4)]^{-8}$, $c_d=a^2\rho/[78(1+3\rho)]$. CHECKED the mechanism in §§2–3. The closed path factor $1+\operatorname{Tr}\operatorname{Ad}(g)=4(\operatorname{Re}g)^2$ is nonnegative. Three detours of equal occupation numbers supply a mixture with adjoint rotations about two potentially different axes. The conditional scalar small-ball bound and an exponential tilt on the occupation numbers give many useful boxes. For U(1) every rotation here is the identity. Time periods $s,2s$ and the even energy score each fall outside the conclusion.

**PROVED · 25551751 Corollary 2.** For two static SU(2) charges of the same dimension $n\ge2$ at distance $r$ on a periodic spatial rectangle with both periods at least $\min(r,\beta^{1/4})$, the vacuum-subtracted charged energy after the long-time limit obeys
$E\ge(1-o(1))(n^2-1)\min(\log r,\tfrac14\log\beta)/(2\pi\beta)$
as both $r,\beta\to\infty$. CHECKED the substitution of $R=\min(\lfloor r/2\rfloor,\lfloor\beta^{1/4}/\log\beta\rfloor)$ in Theorem 1. Parallel transport on a comb cancels the first-order effect of the background. The logarithm is planar, as for the circle. Even in that dimension the energy of imposed charges is a different observable from the singlet gap.

**ARGUED · 25551648 Theorem 1.** On finitely many SU(2) variables with density $\exp(\sum_a\gamma_a\operatorname{Re}W_a)$ up to normalization, allow fixed letters and inverses. Each variable occurs at most once per word and each word has one designated private variable occurring nowhere else. If $L$ bounds variable count in each word, $D$ bounds word count for each remaining variable and $|\gamma_a|\le\gamma$, the rate-one gap is at least
$[1+\pi^2\sqrt e\max(1,L-1)(D+1)^2(1+D\gamma)]^{-1}$.
Replacing each private variable by its word makes a product measure for both groups. I checked this step and the counting obstruction, without certifying the entire comparison of shared-coordinate moves. The full 4D torus would require $6V$ different private links out of $4V$ available. Cutting just a boundary cannot fix this.

**ARGUED · Other coercivity claims.** Three useful distinctions in the adjoint problem of §8 follow. The first two lose the distinguishing effect in U(1). The last uses the curvature of a three-sphere.

- In 25551654 Theorem 5 take a box of side $4n+4$ in a periodic $d$-cube of length at least $4n+6$, $d,n\ge2$, $\beta\ge1$. Select $n$ edges along a line mutually separated and at distance at least three from the complement, each with an incident square in the box. Condition on everything else. The adjoint Neumann ground eigenvalue obeys $\Pr(\beta\lambda<s\mid\text{rest})\le C_{d,n}s^{n-1}$. I checked the tree reduction leaving the selected edges free. The gain comes from the need for one common axis.
- In 25550941 Theorem 1 put $X=\nabla f$ in left coordinates, $D=\|X\|^2>0,\ \Lambda=\|\mathcal A f\|^2/D$, for smooth $f$ on a periodic $d$-torus, $d\ge2,\ \beta\ge1$, periods at least $C_d(\beta+\Lambda)^{1/d}$. The sum of ordinary adjoint variations of each component of $X$ is at least $c_d D/(\beta+(\beta+\Lambda)^{2/d})$. Checked the direction and size hypothesis. A lower bound alone does not exclude slow $f$.
- In 25555603 Theorem 1 on a periodic $d$-cube of side $\ge2$, $d\ge2,\ \beta>0$, the identity for a smooth configuration one-form $\xi$ is
$E(G+B)+(\|d\xi\|^2+\|\delta_\mu\xi\|^2)/\beta=E K+(\|\nabla\xi\|^2+2\|\xi\|^2)/\beta$.
The [formulas for the three forms](../tools/midpoint-curvature.md) matter. $G$ transports halfway around each plaquette. I checked the sign by inserting the Wilson Hessian into the weighted Bochner identity. For a gradient of an invariant function the exterior derivative and gauge divergence vanish. Its spatial curl and the full second derivative still occur on the expensive side. The $+2$ on that side cannot be moved to help a lower bound on the scalar gap.

**ARGUED · Small windows.** The following range checks use the paper statements. I did not replay their proof packages. None extends to the band's starting value.

| Paper | 4D periodic SU(2) consequence and restriction |
|---|---|
| 25556022 Theorem 7 | Sides $\ge3$, $0\le\beta<3/16$. Round gradient gap on invariants $\ge3-16\beta$, entropy of $f^2$ at most $2/(3-16\beta)$ times gradient energy. Uses the nonabelian bracket correction. |
| 25550843 Theorem 1.3 | Finite sets, arbitrary boundary, periodic sides $\ge2$. The paper uses $2\beta_{\rm paper}\operatorname{Tr}$, so $\beta=4\beta_{\rm paper}$. Its ungauged log-Sobolev rate in the paper's metric is $\ge1-9\lvert\beta\rvert$ for $\lvert\beta\rvert<1/9$. Its geodesic Wasserstein heat-bath contraction needs $\lvert\beta\rvert<4/(18\sqrt2)$. Sphere-specific constants. |
| 25550816 Theorem 1 | Normalized trace, SU($k$), $k\ge2$, spatial cube side $\ge2$, $0<\beta\le\log(393/392)/4$. Transfer gap $\ge\log 2$. Swap and cluster bounds have circle analogues. The paper's report of a Lean proof was not used as a local kernel check. |


## 13. Reducing the cost of a finite calculation

**PROVED · 25552438 Proposition 1, Theorem 3.** Use the spatial half-weight transfer in $d\ge2$ spatial dimensions on a periodic even cube of side $M\ge4$, $\beta>0$. On a set $B$ of spatial links no two in one face let $\Pi$ require that all their Peter–Weyl dimensions are at least $D_e\ge1$, respectively. Put
\[
 P_D(a)=\inf_{\theta>0} e^{2a(\cosh\theta-1)}
             \frac{D\sinh(2\theta)}{\sinh(2D\theta)}.
\]
For even $t\ge2$ the trace fraction $\operatorname{Tr}(\Pi T^t)/Z_t$ is at most $\prod_{e\in B}P_{D_e}(d\beta)$. For any unit vector with energies in $[0,E]$ the probability costs at most this product times $e^{2E}$. CHECKED the positive majorant of the complex rotation, the axis average by Schur's lemma and the Hilbert–Schmidt column argument. U(1) uses integer frequencies with right and left exponential weights.

**CHECKED · Actual cutoff for the box test.** Take $d=3$, $M=2s$, $s$ even. Project every spatial link to dimensions $<D$ by $P$, and use $PTP$ on this space at *each* step. If $\epsilon=3N P_D(3\beta)<1$, the compressed defect $p_s^{(D)}$ satisfies
\[
 |p_s^{(D)}-p_s|\le-2s\log(1-\epsilon).                            \tag{9}
\]
In fact for $t=s,2s$,
$\operatorname{Tr}(PTP)^t/Z_t\in[(1-\epsilon)^t,1]$.
The lower bound uses $T^{1/2}PT^{1/2}$, Jensen in the $T$ eigenbasis and then Jensen under its thermal weights. The log losses in the difference have opposite signs. See [the cutoff tool](../tools/spatial-spin-cutoff.md). At $\beta=1$ one can even fix $\theta=1$ and make $D$ logarithmic in $s$ for fixed absolute accuracy. Keeping $D$ labels per link still costs an exponential tensor dimension. I have not bounded the next contraction or evaluated a new box.

**PROVED · 25551650 Theorems 1 and 3.** This companion already gives a compression theorem with a linear loss. In fact the thermal part with $P_D$ above applies on any periodic spatial cube of side $\ge3$, every integer $t\ge2$, including odd. Write $t=m+m'$ with both powers positive. The two analytically shifted kernels in the Hilbert–Schmidt pairing are dominated separately by the original kernels times the same exponential. Average over axes as before. The author uses $\tau$ given by the expression inside the infimum at $\theta=\operatorname{arsinh}(D/(d\beta))$ for dimensions $\ge D$, $D\ge2$ integer. The trace loss is at most $t dN\tau$ by a convex tangent. For $2s dN\tau<1$ the defect loss is at most $-\log(1-2s dN\tau)$. I checked the unequal powers and the tangent. Equation (9) strengthens the tangent by retaining the full power.

**PROVED · 25550083 Lemma 1 and Theorem 4.** With the **electric half weights outside** instead, use a finite graph, any bounded real gauge-invariant magnetic potential, convolution weights $e^{-\lambda_e(1-x)}$ with $\lambda_e\ge1$, all integer times $\ge1$ and the vacuum. For any set of links the joint upper tail is bounded by the product of
$C(1+D_e^2/\lambda_e)^{3/2}\exp[-J_{D_e}(\lambda_e)]$,
$J_D(a)=a-\sqrt{a^2+D^2}+D\operatorname{arsinh}(D/a)$,
for thresholds $D_e\ge1$ with absolute $C$. CHECKED the comparison and optimization, taking the scalar Bessel bounds in Lemma 2 as inputs. For integer thresholds one may skip the asymptotic constant. Increase one electric factor to any $b_e\ge\lambda_e$ and charge $w_{D_e}(\lambda_e)/w_{D_e}(b_e)$ per tested link, $w_j(a)=2e^{-a}I_j(a)/a$. The trace outside that factor has nonnegative label weights. Its kernel pairing decreases pointwise upon increasing the coupling. The Bessel ratio decreases in the label by the adjacent-ratio comparison. These bounds can replace $\epsilon$ in the same Jensen argument with the appropriate split. For $1\ll D/\sqrt\beta\ll\sqrt\beta$ the leading exponent per link on the 4D isotropic box becomes $D^2/(2\beta)$ instead of $D^2/(3\beta)$. The uncompressed nonzero spectra agree. The compressed matrices need not. The kernel comparison carries to the circle with integer Fourier weights.

**ARGUED · 25551867 Theorem 6 and Corollary 8.** For the magnetic half weights outside, $d\ge2$ spatial, $M\ge3,\ t\ge2$ or vacuum, $K\ge1$, $c=3\cdot10^7$, $\beta\ge cK^2$, put $\nu=e^{-cK^2}$. Select the first-direction links with second coordinate $0,2,\ldots,2\lfloor M/2\rfloor-2$, a set of $n\ge N/3$ links. With probability at least $1-4e^{-\nu n}$ more than $\nu n$ carry dimensions $>K\sqrt\beta$. I checked the scale choice $K^2=(\log n)/(2c)$ for large $n$. The proof needs a one-link uncertainty estimate and its tensor power in addition to the tails of §6. This is an obstruction to retention of thermal weight by a fixed multiple of $\sqrt\beta$, with no automatic converse error for a log ratio. The uncertainty argument is general. The small-ball exponents use SU(2).

**PROVED · 25552325 Theorem 3, Corollary 6.** For the infinite-time reflection Hilbert space of a periodic Wilson limit in spacetime dimension $n\ge2$, $\beta>0$, take a bounded function $f$ of $m\ge1$ links in nonnegative time. Projecting each variable to dimensions $\le D$ changes its vector through energy $r\ge0$ by at most $\epsilon\in(0,\|f\|_\infty]$ for $D\ge C_n(\sqrt{\beta Q}+Q)$, $Q=m\log(2+\beta+m)+r+\log(\|f\|_\infty/\epsilon)$. CHECKED that one translation keeps the reflected spread links disjoint. Conditional averaging of their matrix entries costs $I_d(2(n-1)\beta)/I_1(2(n-1)\beta)$ per label $d$, and on the energy interval the step is inverted at cost $e^r$. Circle harmonics work too. A local plaquette is already a low polynomial. The result does not truncate an extensive thermal density.


**PROVED · 25550006 Theorems 3 and 5.** Spatial periods $\ge2$, $d\ge2$, $N$ spatial sites. Use deficits for the spatial action, Haar projection, temporal convolutions normalized by $c=(\int e^{-\beta(1-x)}dg)^{-1}$. At $\beta>0$ the physical trace $\operatorname{Tr}T^t\le c^d$ for $t\ge1$. For $\beta\ge1$ the top-normalized trace is at most $c^d e^{s_d N}$ with $s_d=(3d/2)\log(4.02d)$, and entropy at $t>1$ at most $t(s_d N+d\log c)/(t-1)$. CHECKED the powers. The tree in the gauge integral saves $N-1$ factors. Triangular elimination of $(d-1)(N-1)$ spatial plaquettes leaves exactly $d$. The product trial function at $2d\beta$ and convexity of log trace give the second step. I did not certify the decimal in its scalar Bessel bound. In the geometry of (A) even the logarithm still costs order $s^3$. For U(1) the tree argument and a group-dependent entropy analogue apply.

**ARGUED · 25551853 Theorem 1.** In the same normalization, spatial periodic $d$-cube side $M\ge(\log\beta)^2$, $d\ge2$, $\epsilon\in(0,1]$, $\beta$ sufficiently large depending on $d,\epsilon$, integers $t\ge\lceil C_d/\epsilon\rceil$. Let $W$ multiply by $\beta$ times spatial deficit, $H_e$ be minus log normalized temporal convolution, $G$ gauge projection and $F=e^{-W/2}e^{-H_e/2}G$. For $(X,T)=(W,FF^*)$ or $(H_e,F^*F)$, top eigenvalue $\lambda$,
\[
 \operatorname{Tr}\big[{\bf1}_{|X-e_dN|\ge\epsilon N}T^t\big]
 \le\lambda^t e^{-c_d\epsilon^2N},\qquad e_d=3d(d-1)/(2(d+1)).
\]
I checked that $e_3=9/4$ and the two different placements of the measurement. The theorem does not place both sharp projections in one classical law. Its threshold can depend on the shell width. It gives no vanishing shell width in the fixed-coupling problem. The color factor three would change for U(1).

**ARGUED · 25555970 Theorems 1–2 and Corollary 3.** On the same periodic cubes, for any fixed finite pattern and bounded test continuous except on a Gaussian null set, average its value over all translates. The electric test uses dimensions divided by $\sqrt\beta$ in the electric split. The magnetic test uses $\sqrt\beta$ times the imaginary plaquette parts transported on fixed paths to a common base, invariant under common rotation, in the magnetic split. For any fixed tolerance the exceptional thermal trace is at most $e^{-cN}\lambda^t$ for sufficiently large $\beta$ and $t\ge t_0$, $M\ge(\log\beta)^2$. Constants may depend on dimension, test, paths and tolerance. Targets are lengths of three independent color components of a Gaussian field of covariance $u(D^*D)$ for electric labels, vectors of covariance $u(DD^*)$ for magnetic, $D$ the lattice curl, $u(v)=\sqrt{v/(4+v)}$. I checked the integral giving this square root from Lemma 9 and the change to arbitrary unit vectors through energy $cN/(2t_0)$ with exceptional probability $\le e^{-cN/2}$ by domination by the thermal operator. This is weak-coupling information for fixed tolerances. It does not supply the needed thermal trace bound. Color dimension changes for U(1).

**ARGUED · Two single blocking steps.** With a fixed integer factor $q\ge2$, let $V$ here count coarse sites, $L$ be the least coarse period and $W$ the negative log integral at **fixed** straight length-$q$ link products. The two claims use periodic boxes. I checked the size losses and the subtraction, without certifying the uniform chart estimates.

- For a connected closed subgroup of a unitary group with deficit $\kappa\operatorname{Re}\operatorname{Tr}(1-U)$, $\kappa>0,\ d\ge2$, 25552562 Theorem 1 gives $|W'(U')-k W(U)|\le CkV(e^{-c\beta}+\beta e^{-cL})$ on a degree-$k$ periodic repetition of any field with maximal plaquette distance from identity $\le\eta_0$. For flat fields the same bound with $k=1$ holds for $|W(U)-W(1)|$. Constants and minimum $L,\beta$ depend on group, metric, $d,q$. U(1) is included. Doubling the period in the integral of $e^{-W}$ introduces independent coarse variables, with no repetition constraint.
- For SU(2), $\kappa=1/2,\ d=4$, 25552578 Theorem 2 and Corollary 3 retain the classical $\beta q^2$ coarse action plus curvature terms of radius $R=\lceil C_1\log\beta\rceil$, orders $0\le j\le4$, degrees $D\ge2$ with $j+D/2\le5$ and coefficients scaled by $\beta^{1-j}$. For time doubling take $\ell=\log\beta+\log(2V)$ and the **same** cutoff on both coarse integrals, maximal face distance $\le C_2\sqrt{\ell/\beta}$. For $L\ge2R+6$, $\log(2V)\le\sqrt\beta$, $\beta$ sufficiently large, the error in $p$ is $\le C(\log\beta)^C\ell^{11/2}V\beta^{-9/2}+C\beta^{-5}$. The square root in the cutoff is read using (7)–(9), where the text extraction loses the radical. The exponent in (30) independently fixes the same scaling. Constants depend on $q$. At $V=O(\beta^4)$ this vanishes. No bound on the remaining coarse ratio, or permission to iterate the same theorem with that new action, follows. The stated integral theorem is SU(2)-specific.

**PROVED · 25552440 Theorem 1.** For a stationary, reversible, site-reflection-positive window from $-n$ to $n$ in a separable metric space, the probability of connecting Borel sets $A,B$ at distance $D>0$ in $1\le t\le2n$ steps all of length $\le\epsilon$ is bounded by
$3\sqrt{\Pr(A)\Pr(B)}\exp[-D^2(1/t-1/(2n))/(2\epsilon^2)]$.
CHECKED the compressed moment operator and the tail beyond the unit interval in [the window tool](../tools/reflection-window.md). Applies to either group. For the wrapped paths of §4 the direct log-convexity argument already controls the mean squared displacement without cutting the step lengths. For rare separated sets this estimate can use their actual masses. It only supplies an upper bound on motion.


## 14. Bulk changes and checks that fail

**PROVED · 25680017 Lemma 5.1 and Theorem 5.3 (34).** On $\mathbb Z^4$ with pure adjoint exponent $c\sum_p|\operatorname{Tr}U_p|^2$ the thermodynamic log integral per site satisfies
$0\le f(c;n)\le3\log(1/(1-2c))$ for SU($n$), $n\ge2$, $0\le c<1/2$. CHECKED the ceiling. The single-face balanced moment is unchanged by adjoining a scalar phase, so the U($n$) Schur decomposition bounds its order-$k$ moment by the full symmetric-group sum $k!$. Partition the six orientation pairs into the two trees $01,12,23$ and $02,03,13$. Cauchy doubles the parameter. In an open box peel the leaf directions successively, integrating from the free end along their parent direction. The density of retained faces is three in either tree. The boundary loss disappears per site. This proof uses no assumption about smoothness at the transition.

**CHECKED · Wilson application.** With $z(a)=\int e^{a\operatorname{Re}g}dg$ on unit quaternions, this gives $F(\beta)\le3\log z(2\beta)$ for the pressure in §2. For an actual periodic 4D box with least period $L\ge3$ I get
\[
 V^{-1}\log Z\le (6/a)\log z(a\beta),\qquad a=2/(1-1/L).
\]
Randomize the two trees and delete a uniformly positioned layer for each parent sweep to cut that periodic direction. Thin the surviving faces in direction of parent length $L_i$ with retention $(1-1/L)/(1-1/L_i)$. Each face is retained with probability $1/a$. Jensen on the log integral and the same peeling give the bound. It applies also to U(1). The [tool](../tools/direction-trees.md) allows unequal face weights. The bound has an extensive error on subtraction and cannot exclude a kink.

**ARGUED · What is bracketed.** Theorem 5.3's proposed brackets $[1/2,1.621289]$ on $\mathbb Z^4$ and $[11/32,1.197563]$ on $D_4$ concern nonanalyticity of a **large-rank** limit after division by $n^2$, at zero fundamental coupling. The additional bounds using a one-link rate function reduce the proposed upper endpoints to $0.941911,0.712161$. I did not certify those constants or the $D_4$ analysis. A failure of real analyticity would still not imply a discontinuity in the first derivative. For SU(2) the paper's mixed weight has exponent $\beta_F x+\beta_A x^2$. Its Corollary 3.2 curvature window at $\beta_A=0$ ends at $\beta_F=1/12$ and the stated $\sqrt2$ improvement requires $\beta_A/(2\beta_F)=1/(8\sqrt2)$. This changes the action. Negative adjoint Fourier coefficients also require a new positivity check. For U(1) the modulus squared of the defining character is constant.

**FAILED · Reviews 111–112, B3, under the ordinary character convention.** The nine faces, twelve internal links and four interior vertices of a planar $3\times3$ disk give
\[
 \int\prod_{p=1}^9\chi_d(U_p)\prod_{e\ {\rm int}}dU_e
 =d^{-8}\chi_d(U_\partial).
\]
Here $d$ is representation dimension, $\chi_d$ its ordinary trace, boundary links held, coherent orientations. Each internal contraction produces $1/d$ **and** every closed interior index sum returns $d$. Equivalently gauge away a forest rooted on the boundary and integrate eight separating edges by character convolution. Thus if the face coefficient multiplying $\chi_d$ is $\rho$, the coefficient on $\chi_d$ is $\rho^9/d^8$, not the printed $\rho^9/d^{12}$. If $\rho$ instead multiplies $\chi_d/d$ and the output is in the same basis, it is $\rho^9/d^{16}$. A different definition needs an explicit conversion. This check concerns the displayed inference from link count. I have not inferred the convention of uninspected scripts.

**CHECKED · Independent integration.** For $d=2$ at identity boundary the unit-character-coefficient integral is $1/128$. The internal-link-only rule would give $1/2048$. In the exact program (work file, not in this library) every internal quaternion occurs homogeneously twice, so the four positive coordinate quaternions integrate each monomial exactly by $E u_i u_j=\delta_{ij}/4$. A row sum uses only integer products and sums, with one final division. It also gives $2,1/4$ for sides one and two. [The disk tool](../tools/character-disk.md) records the general formula. In U(1) all dimensions are one and this error is invisible.

Review 112 correctly restores the coupling of an expansion in $\operatorname{Tr}U$ to $\beta/2$, and counts at least $\lceil(A-1)/5\rceil$ shared links for a connected area-$A$ animal, since a link can join at most six faces. Such incidences need not each give character orthogonality for an arbitrary branched surface. The relative polymer remainder needed by 111 is also missing, as 112 itself notes. I would not use the departure bounds.

**CHECKED · Reviews 113–116.** These are useful audit warnings. In 113 a failing control must also be run on the unchanged input to test whether failure was forced. In 114 positivity after a stochastic map requires that conditioning a positive-half observable back to the fine field leaves it on that half, with reflected counterpart. A product of factors alone does not ensure this. In 115 even-moment log convexity holds by Cauchy for every positive measure, hence cannot test a proposed geometric-mean factor absent from the computation. In 116 solving the same distortion on both sides gives $c M\epsilon < M(1-\sigma\beta)/(\sigma\beta M+m)$ for nonnegative parameters with $M=192,m=3$, strictly below 64 for $\sigma\beta>0$. These tests are group independent. I checked the logic, without rerunning the cited repositories.

**ARGUED · repo-review72 pp. 1–2 and final comparison.** For 4D SU(2), $0\le\beta\le17/50$, periodic sizes compatible with its type system (in particular all sides multiples of eight), the stated candidate rate-one gap exceeds $1/1648$. A separate signed time weighting gives candidate transfer gap at least $\log(11/10)$ for spatial lengths divisible by eight. Both depend on conditional score estimates. I checked how the signed tilt and geometry enter. A row calculation alone cannot check the analytic majorization. No proof replay here and no order-one consequence. The score constants use quaternion moments.


## 15. What was verified

**CHECKED · Scope.** [Coverage](su2-lattice-2026-12.md) follows the manifest, including six separate files of 25678277 identified here by their file numbers. The reading ledger (work file, not in this library) gives the local source and SHA-256 for each opened item by one-based row. Input hashes (work file, not in this library) identify the local references and manifest. The pinned repository files used in addition to the two text collections are recorded in the retrieval log (work file, not in this library). Nine title exclusions had no local body. I did not try to fetch those unrelated works. The other title exclusions were deliberate.

**CHECKED · Lean 4.8.0.** I ran each local file through the kernel with one worker and a 320 MB Lean memory limit. The final axiom reports contain no proof placeholders. The quantified statements below are for finite lists with integer entries, or arithmetic with denominators cleared. The reports identify uses of propositional extensionality, choice and quotient soundness.

| Source and log | Exact scope |
|---|---|
| Checks.lean (work file, not in this library) · log (work file, not in this library) | For arbitrary lists of natural numbers, square of the sum of cubes at most cube of the sum of squares. Integer Taylor, rectangle, cell and rotation budgets. |
| Seams.lean (work file, not in this library) · log (work file, not in this library) | Class-gap threshold conversion, variance charge, mean-square inequality for finite lists of naturals, and entrance arithmetic. |
| Variational.lean (work file, not in this library) · log (work file, not in this library) | The residual identity and inequality in finite signed inner products assuming equal residual norms and the supplied opposite pairing. |
| Path.lean (work file, not in this library) · log (work file, not in this library) | The telescoping squared-difference bound on an arbitrary finite replacement path and the paired-face cost from the indicated face bounds and cancellation on unsplit faces. |

The local source files import only Init. To replay, run Lean 4.8.0 with arguments `-j1` and `-M320` on each file separately. The archive hash (work file, not in this library) identifies the local compiler download. Earlier failed elaborations are preserved in the first arithmetic run (work file, not in this library), cut run (work file, not in this library), trial run (work file, not in this library) and path run (work file, not in this library). The timing wrapper (work file, not in this library) could not query system timing information. It was omitted from the final checks.

**CHECKED · Independent finite controls.** Exact arithmetic (work file, not in this library) and its log (work file, not in this library) cover the character disks, the endpoint likelihood and derivative on two small positive cyclic chains, and opposite-cut speed at periods 4, 6 and 8. The derivative has opposite signs on the two chains. These chains test algebra only. Incidence enumeration (work file, not in this library) and its log (work file, not in this library) count boundary faces and the maximum split over every lexicographic prefix on the periodic 18 and 30 cubes in (D). The number of spatial weights deleted for the isolated square is 13 in both. The proof only uses 16. The general counting proof is by hand.

**ARGUED · Remaining obligations.** The analytic inequalities, probability spaces, operator limits and gauge-theory applications here are hand arguments. I have not formalized them in Lean, replayed the papers' software or the local one-box certificates, established the reported $0.935$ endpoint independently, or verified the continuum construction. I found no basis to assert the requested uniform gap at a new coupling. The cleanest next calculation at one fixed coupling is to produce an explicit trial in (B) with a certified value. Equation (D) gives a reason to allow its range to grow. For the homogeneous rise the more targeted missing estimate is the projection in (3), whose disappearance alone would still not prove continuation through all couplings.

