# Which cancellations survive a change of periodic box?

**CHECKED by hand, with the integer estimates checked in Lean.** Let $D\ge8$ be an integer and use the four-dimensional periodic Wilson action for $\mathrm{SU}(2)$ at common coupling $\beta>0$. There is an explicit set $U$ of base plaquettes with the following two properties. Here $\Delta(S)$ is the difference of log partition functions retaining precisely $S$ and all its lifts, and $d(S)$ its inclusion–exclusion coefficient, defined below.

* For $\beta\ge124$, the **positive** coefficients on subsets of $U$ sum to at least $4(4/3)^N$, where $N\ge 2D^4/81$. As $D,\beta\to\infty$ the lower exponential rate per $D^4$ is at least $(\log 2)/8$.
* For every $S\subseteq U$, if $\beta\le D$, then
  $$
  0\le\Delta(S)=\sum_{A\subseteq S}d(A)\le
  B:=16\frac{q^{A_0-N}}{1-q^{A_0-N}}\le 1/100,\qquad
  q=\frac{2\beta}{2\beta+3}.
  $$
  Here $A_0\ge4N$. In particular the signed sum on $U$ itself is small even as both signs have exponentially large mass. Adding any **one or two** exterior faces and their lifts leaves $\Delta(S)$ unchanged. Three can change it.

**ARGUED — scope.** The open estimate concerns the set of **all** plaquettes. There is no monotonicity step from $U$ to that set here. The missing step is control of the aggregate response when exterior faces share links. The argument below works also for a photon diagnostic and cannot by itself distinguish the nonabelian theory.

**CITED — provenance.** The team's `gap-council-comb-astra.md`, row 1133 §§2–4, already gives the projected-support identity, Haar calculation for a square torus, a thin winding tube yielding growth exponential in $D$, and a common Bernoulli mask on the cover. Its all-support comparison remains open. The construction below changes the geometry to obtain volume-order growth, then sums a whole interval of supports and tests the exterior. I make no priority claim. The prompts for this test were [centering on the full pattern](../../../tools/pattern-centering.md), [retaining unreached interactions](../../../tools/rooted-forest-stop.md) and [keeping private coordinates private](../../../tools/first-defect-replay.md). The kinetic papers make no claim about this lattice model.

## 1. A finite expansion with a direct test for zero

**CHECKED.** Give every positive link normalized Haar measure. A plaquette with holonomy $g$ has action $s(g)=1-\operatorname{Re}\operatorname{tr}(g)/2$ and factor $w(g)=e^{-\beta s(g)}$. Let $\mathcal P$ be the base plaquettes and $\pi$ the coordinatewise covering map from side $2D$ to side $D$. For $S\subseteq\mathcal P$ put
$$
 \Delta(S)=16\log Z_D(S)-\log Z_{2D}(\pi^{-1} S),\qquad
 d(S)=\sum_{T\subseteq S}(-1)^{|S|-|T|}\Delta(T).
$$
Unused links integrate to one. Finite inversion gives $\Phi_D=\Delta(\mathcal P)=\sum_S d(S)$. It keeps the entire Wilson factor and sums all lift choices over each projected support.

A support disconnected in the graph of plaquettes joined across common links has $d(S)=0$ by log additivity. Label the sheets by $(\mathbb Z/2)^4$. Each face-to-link incidence has an offset, read by lifting the oriented face from a chosen corner and recording which copy of the base link it uses. If every cycle in the bipartite incidence graph has zero total offset, integrate offsets along a spanning forest. The resulting sheet relabellings at faces and links identify every submask with sixteen disjoint copies. Thus $d(S)=0$. Keeping just the forest and ignoring the consistency test on its unused edges would predict zero for the tori below.

Also, a link used by just one selected face integrates that face to the constant $c=\int w\,dg$ on the base and to $c^{16}$ upstairs. This works in every submask containing the face. Pairing the two choices of that face gives $d(S)=0$. A strip one cell wide winding around the box passes the nontrivial lift test but vanishes by this exposed-link test.

## 2. A folded torus with independent disks

**CHECKED.** Use coordinates $(x,y)$ and $(z,t)$ in two separate copies of the square lattice modulo $D$. Write
$$
 n=2\lfloor D/4\rfloor,\quad m=\lfloor D/2\rfloor,\quad
 L=n(D-1)+D,\quad Q=2m^2,\quad
 A_0=2QL,\qquad N=n(m-1)Q.
$$

1. Make a simple cycle $\gamma$ on the $n$ rows $y=0,2,\ldots,2(n-1)$. Traverse $x=0$ to $D-1$ without using the horizontal seam, then the next row backwards, alternating. Join consecutive ends in increasing $y$ and close the last end to the first through the vertical seam at $x=0$. All gaps between rows are at least two. The length is $L$ and the winding is $(0,1)$.
2. In $(z,t)$ make a simple contractible cycle $\eta$ through the $(2m)^2=2Q$ vertices of the nonwrapping grid from 0 to $2m-1$ on each axis. Start at $(0,0)$, snake through columns $1,\ldots,2m-1$ row by row, enter column zero at the top and descend to the start. Alternate edges of this cycle form a matching of $Q$ edges.
3. The product $\gamma\times\eta$ is an embedded square torus of area $A_0$. In each horizontal row of $\gamma$ select the $m-1$ edges with $x$ intervals $[1,2],[3,4],\ldots,[2m-3,2m-2]$. Pair each such edge with each matching edge in $\eta$. The resulting $N$ faces are the bases of disjoint unit cubes obtained by extruding one step in $+y$. Each cube meets the torus just in its base. Indeed, the first-plane rectangles avoid the joining columns $0,D-1$ and stop short of the next row. Different rectangles are disjoint even at vertices, as are different matching edges.
4. Let $U$ contain the base torus and all five other faces of each cube. At each slot choose the base alone or replace it by the five-face disk. This gives $2^N$ distinct embedded tori $S_J$, indexed by the set $J$ of replacements. A base face records its bit. The area is $A=A_0+4|J|$. Replacing a disk across a cube preserves the two winding generators. The image on sheet labels has order two, so each full inverse image consists of eight tori of area $2A$. The base torus has zero ambient two-dimensional homology class because $\eta$ bounds, despite the nontrivial sheet change.

The count gives $N/D^4\to1/8$, $A_0/D^4\to1/2$. For the finite estimates $D\le3n$, $D\le3(m-1)$, $2n(m-1)\le L\le4n(m-1)$ suffice. Thus $81N\ge2D^4$ and $4N\le A_0\le8N$.

## 3. The full contribution of one torus

**CHECKED.** Every nonempty proper subset of faces has an exposed link by connectedness of the dual graph. Peel to the empty set. All proper subsets therefore have zero defect, so $d(S_J)=\Delta(S_J)$. This does not apply to $U$ where the base and cap may both occur.

Use probability-normalized $f=w/c$. For degree $k\ge1$ let $\chi_k$ denote the character of the $(k-1)$st symmetric power of the fundamental representation, with $\chi_1=1$. Write
$$
 f=\sum_{k\ge1} k r_k\chi_k,\qquad r_1=1,\qquad r_k=\frac1k\int f\chi_k\,dg.
$$
CITED standard inputs are the $\mathrm{SU}(2)$ character formula, class measure and Schur orthogonality. Nonnegativity follows by expanding the exponential in tensor powers of the fundamental character. Replacing characters by degrees sums the majorant at the identity, justifying integration. Also $r_k\le1$ by the character bound. On any consistently oriented closed square torus with possibly different such central weights $f_a$, integrating a shared link forces equal labels, pairs the matrix indices and costs $1/k$. The faces contribute $k$ each and the indices close once per vertex. Euler characteristic zero leaves precisely
$$
 Q_{\rm surf}=\sum_{k\ge1}\prod_{a} r_{k,a}.
$$
Scalar normalizations cancel across the cover. In the identical-weight case write $Q(A)=\sum_k r_k^A$. With $r=r_2$,
$$
 d(S_J)=16\log Q(A)-8\log Q(2A)
 \ge8\log(1+r^A)\ge4r^A>0 .
$$
Thus deleting cycle constraints would miss even the sign of a nonzero term.

**CHECKED — multiplier bounds.** For $I_k$ the $k$th Fourier coefficient of $e^{\beta\cos\theta}$, the angle density $2\sin^2\theta/\pi$ on $[0,\pi]$ and $\chi_k=\sin(k\theta)/\sin\theta$ give $r_k=I_k/I_1$. Indeed integration by parts gives $I_{k-1}-I_{k+1}=2kI_k/\beta$. To bound the successive ratios use
$$
 I_k=\frac{(\beta/2)^k}{\sqrt\pi\,\Gamma(k+1/2)}
 \int_{-1}^1 e^{\beta x}(1-x^2)^{k-1/2}\,dx,\quad k\ge0.
$$
Expanding the exponential, odd moments vanish and the $2h$th moment of the unweighted factor is $\mathrm B(h+1/2,k+1/2)$. This yields the Fourier series coefficients $(\beta/2)^{2h+k}/(h!(h+k)!)$ summed over $h\ge0$. Under the normalized integrand the ratio $u=I_{k+1}/I_k$ equals $\beta E(1-x^2)/(2k+1)=E x$ by integration by parts. Since $1-x^2\le2(1-x)$,
$$
 0<u\le\frac{2\beta}{2\beta+2k+1},\qquad
 r_k\le q^{k-1}\quad(k\ge1).
$$
In the other direction $I_1=4I_2/\beta+I_3\le(1+4/\beta)I_2$, hence $r\ge\beta/(\beta+4)$.

For $\beta\ge124$, $r\ge31/32$. Summing the $2^N$ tori alone gives
$$
 \sum_{S\subseteq U}\max(d(S),0)
 \ge4\cdot2^N r^{A_0+4N}\ge4[2(31/32)^{12}]^N\ge4(4/3)^N.
$$
As both parameters diverge, $r\to1$ gives the stated rate. Even a single area, $|J|=\lfloor N/2\rfloor$, keeps at least $2^N/(N+1)$ choices by the ratio of successive binomial coefficients. The full defect satisfies $|\Phi_D|\le192\beta D^4$ directly from $0\le s\le2$. The next step locates cancellation already inside $U$.

## 4. Sum over masks before taking magnitudes

**CHECKED.** Fix any $S\subseteq U$. The four rim links of a cap belong to the underlying torus. All its other links occur only in this cap. If some cap face is missing, repeatedly remove a face adjacent to a missing face across an internal edge. This works because the internal dual graph of the five faces is connected. Each removal pays only a scalar. A complete cap integrates at fixed rim holonomy $g$ to the fivefold group convolution $f^{*5}(g)$, up to a scalar. For example, fix the four links joining the four new vertices to the rim by separate gauge changes at those vertices. Integrating the four top edges one after another glues the four sides to the top by convolution. No other factor uses these internal links. The same procedure applies upstairs.

At each slot the effective factor on the original torus is therefore absent, $f$, $f^{*5}$, or the pointwise product $f\,f^{*5}$ when **both** alternatives are present. Omitting the last possibility loses the cancellation. If any effective face is absent, peeling gives $\Delta(S)=0$. Otherwise normalize every effective factor to mass one. Its multipliers lie in $[0,1]$. Convolution takes fifth powers, products decompose by tensor multiplicities, and normalization and the character bound give the upper limit. Write $p_k$ for the product of the normalized multipliers of degree $k$ over one torus. At least $A_0-N$ unchanged faces still have factor $f$. Hence
$$
 p_1=1,\quad 0\le p_k\le q^{(k-1)(A_0-N)},\qquad
 \Delta(S)=16\log\sum_k p_k-8\log\sum_k p_k^2 .
$$
The second sum is between 1 and the first. The geometric series and $\log(1+u)\le u$ give $0\le\Delta(S)\le B$. For $\beta\le D$,
$$
 q^D=(1+3/(2\beta))^{-D}\le(1+3D/(2\beta))^{-1}\le1/2 .
$$
With $F=A_0-N$, the count gives $2^{\lfloor F/D\rfloor}\ge1601$, so $B\le16/1600$. In fact $B$ decays exponentially in $D^3$ or faster under this hypothesis. For $124\le\beta\le D$ the **negative** mass inside $U$ is at least $4(4/3)^N-B$.

This also bounds the response to a common Bernoulli mask on $U$ lifted to every sheet. For occupation probability $t$ the expectation is $\sum_{S\subseteq U}t^{|S|}d(S)$. Differentiating one bit at a time gives a sum of $|U|$ differences of conditional means, each of magnitude at most $B$. Thus the signed derivative is bounded by $|U|B$ uniformly through $t=1$. The argument requires no comparison of two positive terms of exponentially large numerical size.

## 5. Where this stops

**CHECKED — exterior singletons.** Every plaquette outside $U$ has a link outside the link set of $U$. To verify this, let $X$ be $\gamma$ with the three detour edges around each selected horizontal edge adjoined. At each vertex of $\eta$ the first-plane edges of $U$ are exactly $X$, since the selected matching covers all vertices. Across a matching edge, the available second-direction links project to all vertices of $X$. Across any other edge of $\eta$ they project only to vertices of $\gamma$.

* A second-plane plaquette would require a four-cycle inside the single longer cycle $\eta$.
* A first-plane unit square in $X$ must use a shifted horizontal edge because the main rows are separated. The vertical legs at its two interior endpoints go only back to its own row. This square is a cap side in $U$.
* A mixed square over a matching edge uses an edge of $X$, and all these faces are present. Over another edge of $\eta$ both first-plane endpoints must lie on $\gamma$. Every detour edge has at least one endpoint off $\gamma$, leaving only the original torus.

For $p\notin U$ the missing link is thus free in every $S\subseteq U$. Haar integration gives $\Delta(S\cup\{p\})=\Delta(S)$.

**CHECKED — pairs.** Distinct plaquettes share at most one link. If neither of two exterior faces can be peeled off, both must have just the same one missing link and all six other links must be present in $U$. Such a link would admit two different three-edge detours around unit squares in the link set of $U$. Here is why that is impossible.

* For a missing first-plane link, a mixed detour would put its parallel copy in $X$ and both second-plane endpoints of the displacement on $\eta$. The link would already be present. Two first-plane detours would make a simple six-cycle in $X$. Each added three-edge path has two internal vertices of degree two. A simple cycle using that path either closes on its base edge, giving length four, or projects after shortening the paths to the entire cycle $\gamma$, of length $L>6$.
* For a missing second-plane link, two second-plane detours would likewise give a six-cycle in $\eta$. A mixed detour requires the projected link to lie on $\eta$, which precludes a second-plane detour since $\eta$ has no four-cycle. Moreover the first-plane location must be in $X\setminus\gamma$ and the projected edge must be unmatched, since matched edges are available throughout $X$. To find a parallel copy of the unmatched edge one must step to $\gamma$. Each off-cycle vertex of $X$ has exactly one neighbor in $\gamma$ along $X$.

Thus one face peels, followed by the other. In any larger set the same argument removes any link-connected exterior component of size at most two, regardless of the retained interior.

**CHECKED — three is sharp for arbitrary interior masks.** At the turn joining the first two rows of $\eta$, the last horizontal step, the join and the first return step form three sides of a unit square $R$. The fourth edge $e$ is absent from $\eta$. Take any edge $a$ of $\gamma$. Delete the three faces $a\times(\partial R\setminus e)$ from the unmodified product torus, interpreting the difference as an edge set. Call the remainder $S$. It peels to zero defect. Add $a\times e$ and the two copies of $R$ at the ends of $a$. All three are exterior. This swaps the two three-face disks on the boundary of the cube $a\times R$. Their common rim is a simple hexagon, and the replacing disk meets the remainder only on it since the fourth edge was absent. The restored surface is again a torus with the same winding and area $A_0$. Its defect is at least $4r^{A_0}>0$. This shows the first possible interaction, without asserting a sign on the fully occupied interior.

**ARGUED — the next estimate.** For $T\subseteq\mathcal P\setminus U$ keep the entire interior sum
$$
 c_U(T)=\sum_{A\subseteq U}d(A\cup T)
       =\sum_{J\subseteq T}(-1)^{|T|-|J|}\Delta(U\cup J).
$$
The identity follows by inversion. The term at $\varnothing$ is controlled. Every $T$ with a link-connected exterior component of size one or two has $c_U(T)=0$, by summing over that component last. The full sum is $\Phi_D$. For a Bernoulli exterior of density $t$ let $H_D(t)=\sum_T t^{|T|}c_U(T)$. Then $H'_D(0)=H''_D(0)=0$. The precise signed budget still needed is
$$
 \int_0^1 H'_D(t)\,dt\le1/100-\Delta(U).
$$
This is an equivalent formulation at this box. It supplies no bound across the regime of large occupied components. Test an extension of cap integration first on the three-face replacement above. The three faces can couple through their common internal links even when every one- and two-face test vanishes. More generally, outside fields touching internal cap links destroy the fixed-rim calculation. The [replay rule](../../../tools/first-defect-replay.md) would require a bound uniform in the exposed past or a signed substitute.

**CHECKED — abelian control.** For $\mathrm U(1)$ with cosine weight, degree labels are integers $\ell$ with multipliers $I_{|\ell|}/I_0$. The same proof gives the upper bound $32q_0^F/(1-q_0^F)$ where $q_0=2\beta/(2\beta+1)$. Here $q_0^D\le2/3$ for $\beta\le D$. The restricted sum also tends to zero. A nonabelian estimate would have to enter elsewhere, for example through several noncommuting boundary holonomies on shared blocks.

## 6. Alternative signed test on a coupling interval

**CHECKED — finite implication only.** In the full periodic boxes let $e_D(b)$ be mean plaquette action at coupling $b$, averaged over the $6D^4$ plaquettes. Differentiating the two finite integrals gives
$$
 g(b)=\Phi_D'(b)=96D^4(e_{2D}(b)-e_D(b)).
$$
For $b_0<b_1$ assume $\Phi_D(b_1)\le S_*$ and let $\psi$ have a unit plateau and disjoint linear end ramps of positive lengths $h_0,h_1$ from zero to one and back. Suppose
$$
 \int_{b_0}^{b_1}\psi g\ge S_*-1/100+2E,\qquad E\ge0,
$$
and for all $0\le u\le h_i$ the corresponding prefix $\int_{b_0}^{b_0+u}g$ or suffix $\int_{b_1-u}^{b_1}g$ is at least $-E$. Each removed ramp integral is the average of these shorter integrals by Fubini. Restoring both ends gives $\Phi_D(b_0)\le1/100$. This applies [signed end restoration](../../../tools/signed-doubling.md) to a one-sided question. The derivative identity also appears in the team's coupling approach cited in row 1133 §4. A constant excess $>1/100$ passes every upper bound on absolute increments and fails the required positive drift. No lower drift is established here.

**CITED — quantifiers.** In the team's `cmtev-skeleton-r1.md` S1a, one fixes a construction and refinement, then one physical bound $r>0$. For cofinally many refined periods $P$ and arbitrarily fine good meshes $N$ at each, one needs a side $3\le D\le\min(r\,d_N,P\,d_N)$ at the actual positive coupling $\beta_{N,P}$, with mesh $1/d_N$. S10 has further construction and transfer inputs. S1b, S9 and the anchor in S14 concern a different fixed-observable route whose gap has a smaller field domain. The finite calculation here does not transfer these hypotheses or prove a full-field continuum statement. I did not replay the team's continuum declarations.

## 7. Verification boundary

**CHECKED.** [BoxTest.lean](../../../work/openai/b24/BoxTest.lean) imports only Lean's standard library. Lean 4.33.1 checked the finite regrouping in §5 for operations satisfying $x+(y-x)=y$, cancellation for a free bit given $x-x=0$, the integer slot and area inequalities, distinguishability of the six-face masks, length, membership and uniqueness of the binary list, the cleared growth inequality and the exponent threshold. The final axiom report lists all nine results. The initial log records a failed power rewrite corrected before the successful run. To replay from the batch directory with that version use `lean -j1 -M700 work/BoxTest.lean`.

The embedding, identification of the masks with actual lattice supports, analytic integrations, exterior geometry and limit arguments above are hand derivations. No numerical simulation, manuscript-wide verification or proof of the Yang–Mills gap is claimed.
