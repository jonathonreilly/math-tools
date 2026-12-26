# Four rectangular traces and two tests of a spectral gap

**ARGUED.** I would first test a center shift **after** integrating the interior of a Wilson slab. Its conditional contrast involves a single SU(2) variable even when the cut has many links. A second test uses families of commutator axes for a direct estimate of the full trace. Neither test has passed at the required couplings. The obstruction in §4 concerns a whole class of possible witnesses for the first test.

## 1. Which question to ask

CITED. [Jaffe and Witten, p. 6](https://www.claymath.org/wp-content/uploads/2022/06/yangmills.pdf#page=6) require existence, nontriviality and a positive spectral gap for each compact simple group, with the indicated axiomatic strength. ARGUED. I see no inconsistency in that target. A one-box inequality gets its meaning from the continuum construction and the spectral implication attached to it. The useful question here is which finite-volume loss can be made small **uniformly on the same family and in the same phase**.

CITED from LANE, library/cmtev-skeleton-r1.md, S1a, S1b, S1c, S4, S9–S12. I use the full-trace SU(2) route S1a. Fix one construction witness and refinement, then $r_*>0$. For cofinally many refined periods $P$ and at each such period arbitrarily fine good meshes $a$, take the family's own $\beta>0$ and seek an integer $3\le D\le\min(r_*/a,P/a)$ passing the estimate. The same coupling is used on all rectangles. Each positive link has Haar probability and each geometric face contributes $\exp[-\beta(1-\tfrac12\mathrm{Re\,tr}\,U_p)]$. The unnormalized, untwisted partition functions include all sectors. The extra lower bound on $D$ in §3 or parity in §5 would only be sufficient restrictions.

S10 gives a conditional rate $\log(10/7)/(2r_*)$ under the stated construction, positive transfer and propagation inputs. I did not replay those declarations. S1b at $D=rL^k$ along infinitely many $k$ has a different construction and gives clustering for the smeared plaquette-energy hierarchy through S9. S1c tests a neutral trace at $\lfloor n/512\rfloor$ in a prescribed cube and uses a separate phase argument. Neither is being identified with §3. The same-phase short-distance requirements and the other groups remain separate obligations.

## 2. A budget with no cancellation

CHECKED. Write $Z_j$ for the rectangle with its first $j$ sides doubled from $D$ and the others unchanged. Assume the positive self-adjoint transfer $T_j$ along the next side gives $\operatorname{Tr}T_j^D=Z_j$ and $\operatorname{Tr}T_j^{2D}=Z_{j+1}$ for $0\le j<4$. Write $R_j=Z_{j+1}/Z_j^2$. Then
$$
\Phi=16\log Z_0-\log Z_4=\sum_{j=0}^3 2^{3-j}(-\log R_j).
$$
Each $R_j$ is the sum of the squares of the eigenvalues of $T_j^D$ divided by the square of their sum. Hence $0<R_j\le1$. A large loss in one rectangle cannot be paid by a negative loss in another.

## 3. Center shifts and one-coordinate tests

**CHECKED conditional implication.** Assume $D\ge128$. On each rectangular spatial torus take the raw product of link groups and a symmetric, strictly positive transfer kernel with simple largest eigenvalue $\lambda_0$ and positive $L^2$-unit eigenfunction $\psi$. Let $H=(\mathbb Z/2)^3$ multiply each family of spatial links crossing a chosen coordinate cut by its own common sign. Assume simultaneous $H$-invariance of the kernel. This symmetry is consistent with the Wilson action since each closed elementary face crosses the corresponding cut evenly. The top eigenfunction is invariant by simplicity and positivity.

Put $u=\lfloor D/128\rfloor$, let $K$ be the kernel of $T^u$, and set
$$
M(U,dV)=\frac{K(U,V)\psi(V)}{\lambda_0^u\psi(U)}\,dV,\qquad
d\pi(U)=\psi(U)^2\,dU.
$$
Multiplication by $\psi$ identifies this reversible operator on $L^2(\pi)$ with $T^u/\lambda_0^u$. The action of $H$ is free on raw configurations. A measurable representative of each orbit can be chosen by the least element of a fixed Borel order. Thus the stationary law disintegrates into an orbit law $m$ and uniform signs. The quotient transition $P$ evolves the orbit. At fixed initial and final orbits $x,y$ the shift law is
$$\nu_{xy}(h)=\frac{K(U_x,h U_y)}{\sum_{g\in H}K(U_x,g U_y)}.$$
Only relative signs occur. The stationary endpoint density on the full slices is $L(U,V)=\psi(U)K(U,V)\psi(V)/\lambda_0^u$.

Apply [sector-bridge](../../../tools/sector-bridge.md). It is sufficient on each rectangle to have
$$
\|P-\Pi\|_{2\to2}\le1/2,\qquad \operatorname{Tr}P^2\le512,\qquad
Q_s=E_L\left(\frac{K(U,V)-K(U,sV)}{K(U,V)+K(U,sV)}\right)^2\le1/2
$$
for each of the three generators $s$. Here $\Pi$ projects onto constants. The last display uses the contrast **squared inside** the expectation. Equivalently for computing this contrast, $\psi$ cancels from the ratio of endpoint densities. Its role in sampling $L$ remains. An alternative sufficient condition for the third test is $\int\sqrt{L(U,V)L(U,sV)}\,dU\,dV\ge1/\sqrt2$.

**One coordinate.** Select a link $e_0$ on the cut. Put $g=V_{e_0}$ and $B_e=V_e g^{-1}$ for the other links crossing it. Include all untouched links in $B$. Product Haar becomes $dB\,dg$ by right invariance. The flip fixes $B$ and sends $g$ to $-g$. In the conditional law of $g$ given $(U,B)$ the two competing densities are $p(g)$ and $p(-g)$ and the marginal of $(U,B)$ agrees. Thus $Q_s$ is the average of
$$
\int p(g)\left(\frac{p(g)-p(-g)}{p(g)+p(-g)}\right)^2\,dg .
$$
The signed contrast is odd. For any one-parameter maximal torus, translation by its central element $-1$ kills its Haar average on each coset. A bound for the uniform measure on cosets alone says little under $p$. An arbitrarily narrow peak and its antipode give loss tending to one. ARGUED. Test the integrated ratios for the actual conditional law first. This change eliminates a sum of cut-link costs, while the joint dependence on the cut survives in $B$.

**Budget.** If the three tests pass, every eigenvalue of $M$ off the constant has modulus at most $7/8$ and the squared eigenvalues sum to at most $8\cdot512$. For $t_i=\lambda_i(T)/\lambda_0\in[0,1]$ and $D\ge128u$ this implies
$$
S_j=\sum_{i>0}t_i^D\le 4096(7/8)^{126}<1/3200.
$$
Consequently $R_j=(1+\sum_{i>0}t_i^{2D})/(1+S_j)^2\ge(1+S_j)^{-2}$ and $\Phi\le2\sum_j2^{3-j}S_j<30/3200<1/100$. No independence among spatial links enters.

## 4. Tests that rule out shortcuts

**CHECKED. Fixed rotations fail on the full paths.** Suppose the full slab has an unfixed gauge at all vertices and is the marginal limit of periodic Wilson cylinders as the time period grows. This is the stationary slab above under the usual positive transfer representation. Indeed for fixed spatial size the complementary power divided by its top eigenvalue power converges to $\psi\otimes\psi$ in Hilbert–Schmidt norm when the transfer is Hilbert–Schmidt with simple strictly dominant top eigenvalue. Inserting a bounded slab observable yields a kernel dominated by a multiple of $K$ and permits this limit.

A lower bound on the full path affinity to a path shift would pass to the endpoint affinity by integrating the interior. The [ribbon obstruction](../../../tools/ribbon-overlap.md) proves this approach fails uniformly for all predetermined maps $U_e\mapsto A_eU_eB_e^{-1}$ with identity bottom and flipped top. It uses one winding times time, sign propagation at the vertices, then Haar conjugation at a single corner. The full path affinity tends to zero as $\beta\to\infty$, at any slab depth. The small full-path affinity gives **no upper bound** on endpoint affinity. A field-dependent change that destroys the independent conjugation step or an estimate after integration could still work. The sign-counting antecedent in LANE, library/gap-solve16-astra62.md around (27), concerns pointwise costs for a half-prefix extension with a free top. The obstruction here concerns a different boundary experiment and actual overlap.

**CHECKED. Operator mixing and normalized twists can miss the trace.** [Weighted Markov rank](../../../tools/invariant-rank.md) gives at most one singular value above $\sqrt3/2$ in each charged block when the neutral contraction is at most $1/2$. Even eliminating every charged mode is insufficient. On $N$ points use $P=\Pi+(I-\Pi)/2$ and take the product with independent uniform resampling on $H$. All twists have identical normalized traces at every positive integer time. All charged blocks vanish. With $N-1=2^k$, the excited trace at time $k$ is one and the purity is $(1+2^{-k})/4\le1/2$. The rank and contraction hypotheses survive arbitrarily large $k$. The neutral squared trace in §3 excludes that mechanism when it is large.

**CHECKED.** The [simplex lift](../../../tools/simplex-gram-lift.md) also extends every scalar-feasible value to the eight twists under just the stated aggregate translation caps and positivity, even with entrywise positivity. Actual relations between times or endpoint probabilities add information. ARGUED. Reject a relaxation that can encode no more than those caps.

## 5. Direct test using partially available axes

CHECKED. Let $D$ be even, $D\ge4$. On each rectangle suppose $K=T_j^{D/2}$ has a strictly positive symmetric Hilbert–Schmidt kernel on a finite product of SU(2) links. Here $K$ is a half-period kernel, different from §3. Use the library's slice-affinity.md comparison. Sample two initial slices $U,U'$ independently from the row marginal of the joint density $K(U,V)^2/Z_j$ (pointwise square). Write $A$ for the affinity of their two conditional rows. Squaring and integrating cancels both row normalizations and leaves the four-cycle integral, so $R_j=EA^2$.

Reveal the terminal links in any fixed order. At a prefix let $P,Q$ be its densities under these two rows, $\rho=\sqrt{PQ}$, and $a$ the affinity of the **next** conditional densities $p,q$. Factoring the next density and subtracting successive prefix affinities gives $1-A=\sum_i\int \rho(1-a)$. Integration here is with respect to prefix Haar. Zero-weight prefixes can be ignored.

Use [two-axes](../../../tools/two-axes.md) at each prefix. Write $\bar E$ for the conditional average over retained axes of the two squared torus projection defects there. Their weight of mass $\delta>0$ must be fixed before integrating the two active arguments of the antisymmetric square root. With $c(\delta)=\delta-\delta^2/3$ the sharp inequality gives $2(1-a)\le\bar E/c(\delta)$. Hence
$$
1-R_j\le 2E(1-A)\le C_j=\sum_i E\int \rho\,\frac{\bar E}{c(\delta)} .
$$
If $C_j\le1/1600$ on all rectangles, then $-\log R_j\le(1-R_j)/R_j\le1/1599$ and $\Phi\le15/1599<1/100$.

**ARGUED first test.** It is enough to control the median directional cost. A bound $B$ valid on half the axes only charges $12B/5$ inside the sum. Even a majorant $B/|u\cdot v|$ for a fixed exterior-dependent unit vector $v$ suffices at cost $(24\log2/5)B$ by retaining $|u\cdot v|\ge1/2$. Integrating that majorant over all axes diverges. The actual energies are bounded. Sharpness makes a shrinking retained area expensive. With all axes the reverse bound gives $C_j\le12(1-R_j)$, so reorganizing the estimate alone supplies no smallness.

## 6. Where the argument stops

ARGUED. Commutator moves can realize the SU(2) torus averages. Abelian commutators are the identity. A successful estimate would have to control these actual moves under the changing conditional law, with a summable prefix cost. The center test also makes sense for the order-two subgroup of U(1), so its formal inequalities cannot distinguish the theories. Neither the neutral trace nor the conditional endpoint estimate has been proved for Wilson at fixed physical size. No mass gap or continuum construction is claimed.

CHECKED scope of formal work. The local [axis](../../../work/2026-12-25/b13/Axes.lean), [comparison](../../../work/2026-12-25/b13/Comparisons.lean), [sector](Bridge.lean) and [ribbon](Ribbon.lean) files check scalar, power and sign arguments with Lean's kernel. See axis, comparison, sector and ribbon output for dependencies. Integral disintegration, compact-group representation theory, operator arguments and the applications above are hand arguments. They were not formalized.
