# What two proposed shortcuts would have to overcome

**CHECKED · hand derivations, finite cutoff, 2026-12-22.** The calculations here test transfers of tools from families 111, 113 and 114. They are my applications. The manuscripts make no claim about Wilson theory. The [Lean file](../../../work/openai/b14/LocalChecks.lean) checks only the algebra listed at the end.

## The target for a switch

CITED · I use the library's `pairing-projection.md` and `replica-switch.md` and the lane's `cmtev-skeleton-r1.md`, §0. Fix an even $D\ge4$ and use the same coupling at all four doublings. Let $Z_i$ have its first $i$ periods doubled from $D$ to $2D$, and write $h_i=2\log Z_i-\log Z_{i+1}$ for $0\le i<4$. The desired expression is $8h_0+4h_1+2h_2+h_3$. The following is a sufficient test on the even subfamily. The required sequence of physical scales must still be supplied.

CHECKED · At one step write $R=T^{D/2}$ for the symmetric nonnegative half-period transfer kernel, with finite trace $Z_i=\operatorname{Tr}T^D>0$. Two independent histories give endpoint law $p$ with density $R(x,y)^2 R(x',y')^2/Z_i^2$. Let $q$ exchange $y,y'$. The four factors in $\sqrt{pq}$ integrate around a cycle, so
$$
 B=\int\sqrt{pq}=Z_{i+1}/Z_i^2.
$$
A common submeasure of mass $1-e$ gives $B\ge1-e$. If each step has $e\le1/1501$, then each $h_i\le\log(1+1/1500)\le1/1500$, sufficient for $1/100$. The reports here are whole spatial slices.

ARGUED · A possible use for [query-certificates](../../../tools/query-certificates.md) is to condition on the underlying randomness of a pair of histories and then query independent auxiliary bits. Require a success event increasing in the bits and a valid exchange on success. Precisely, the successful histories before and after must each have sublaw dominated by the product Wilson law, with the first slice fixed and the second exchanged. The successful output on the two slices then supplies a common submeasure. If $m$ is the conditional expected number of fresh positive certificates counted as in that tool, conditional failure is at most $\exp(-m)$. Seek $\mathbb E\exp(-m)\le1/1501$. A large unconditional mean of $m$ does not suffice. The next two tests identify costs hidden in constructing such a comparison.

## 1. A five-vertex obstruction to one-hole transport

CHECKED · In [one-hole-flow](../../../tools/one-hole-flow.md) use the single ordinary pair $a,b$, singleton slots $p,d$, and all multipliers one. Try weights $f(\{i,j\})=\int L_i L_j$ for positive square-integrable insertions on one probability space. Set $L_p=L_a=P,\ L_d=L_b=Q$, with
$$
 M=\int P^2=\int Q^2,\qquad C=\int PQ>0,\qquad M\ge C .
$$
These weights test a proposed application **without** imposing the paper's signature assumption. This is not a counterexample to the paper.

The two endpoint masses are $M+C$. At the only split the old density is $(1,-1)/(M+C)$, $u=v=C$, the old block has zero diagonal and off-diagonal $C$, and $X=(C-M)/(M+C)$. Thus even the restricted inequality $2X^2/u\le-h^tVh$ requires $(M-C)^2\le C^2$, or $M\le2C$.

One can test the conclusion independently of this proof step. There are six two-subsets but **five graph vertices**. The sixth, $ab$, supplies $v$ and lies outside the graph. The vertex classes are $(db,pa),(da,pb),(pd)$, where juxtaposition denotes a two-element set. Edges are all pairs in different classes. The first class has weight $M$ and every other vertex weight $C$, so every edge has conductance $C$. Give $H$ values $(a_1,b_1),(a_2,b_2),z$ in that order. With $x_j=a_j-b_j,\ y_j=a_j+b_j$,
$$
 \bar H_p-\bar H_d=\frac{M x_1+C x_2}{M+C},\qquad
 \frac{2D(H)}{C}=3\sum_{j=1}^2 x_j^2+2(y_1-y_2)^2+\sum_{j=1}^2(y_j-2z)^2 .
$$
Cauchy–Schwarz gives the sharp coefficient on $D(H)$, attained by $H=(M,-M,C,-C,0)$. Compare it with what the flow formula would give.
$$
 K_*=\frac{2(M^2+C^2)}{3C(M+C)^2},\qquad
 K_{\rm flow}=\frac{2(M+2C)}{(M+C)^2},\qquad
 \frac{K_*}{K_{\rm flow}}=\frac{M^2+C^2}{3C(M+2C)} .
$$
The conclusion fails for $M/C>(3+\sqrt{29})/2$. At $M=6,C=1$ the witness has energy $222$ and gives $5476>3552$ after clearing denominators. Even an arbitrary fixed multiplier is insufficient as $M/C\to\infty$.

CHECKED · My initial test also used $ab$ as a vertex. That enlarged graph has four more edges, connecting $ab$ to each member of the first two classes. The same witness with value zero at $ab$ has energy $8C(M^2+C^2)$ there, giving $5476>4736$ in the numerical case. Thus even adding those edges would not rescue a cutoff-independent comparison. The five-vertex formula above is the one for the paper's graph.

CHECKED · For a Haar SU(2) link $U$, set $x=\tfrac12\operatorname{Re}\operatorname{tr}U$. Opposite central staples give the Wilson profiles $P=e^{\beta x}, Q=e^{-\beta x}$, dropping a common normalization. The center changes $x$ to $-x$, so $C=1$ and
$$
 M=\mathbb E\cosh(2\beta x)\ge 1+2\beta^2\mathbb E x^2+\tfrac23\beta^4\mathbb E x^4=1+\beta^2/2+\beta^4/12 .
$$
Indeed normalized area on the unit quaternion sphere is invariant under multiplication, hence Haar. The four squared coordinates sum to one. By rotational symmetry $x$ has the same law as $(x+y)/\sqrt2$ for another coordinate $y$, so $\mathbb E x^4=3\mathbb E x^2y^2$ by expansion and sign symmetry. Squaring the sum of the four squares gives $\mathbb E x^4=1/8$. The split already fails for $\beta>\sqrt2$, the five-vertex conclusion for $\beta\ge2$ since $M\ge13/3>(3+\sqrt{29})/2$. The U(1) control has $\mathbb E\cos^2\theta=1/2$ and fails too. The exact opposite staples suffice to refute a universal local estimate. This argument gives no lower bound on how often those staples occur in the interacting field.

## 2. A cost in area for bare-link switches

CITED · The team's `math-tools/work/2026-12-22/b04/strip.md`, especially its simultaneous local error estimate, and the lane's `gap-solve43-astra62.md` as credited there, motivate the reflection and Haar tests. I use the strip note's proof of the reflection estimate below. The present test allows a subcoupling, arbitrary dependence and a set of links with unrestricted changes. It uses all parallel strips and does not require an observation model or independent erasures.

**CHECKED by hand · claim.** On an even periodic four-dimensional lattice let the time length be $2n$, and the three spatial lengths $w,L_2,L_3$, all periods at least four, $n\le w$. Put $A=w L_2L_3$. Take two independent SU(2) Wilson histories with normalized Haar links and action
$$
 S(U)=\beta\sum_f a(U_f),\qquad a(g)=1-\tfrac12\operatorname{Re}\operatorname{tr}g
$$
with each elementary plaquette counted once. Let $\gamma$ be any subprobability measure on initial histories $(U,V)$ and final histories $(U',V')$, with **both** projections dominated as measures by the two-history law. On spatial links at time zero require $U'=U$, and at time $n$ require $U'=V$. In fact only links in the $w$-direction there are needed.

Use the bi-invariant angle distance $d$ on SU(2). For some fixed $\epsilon>0,\ \beta_0<\infty$, independent of the periods, for all $\beta\ge\beta_0$,
$$
 \gamma\left\{\#\{e:\min(d(U'_e,U_e),d(U'_e,V_e))>\epsilon\}\le A/4\right\}
 \le 2^{-A/2}.
 \tag{1}
$$
Count positive links once. There is no locality requirement on the choice of links, auxiliary data or the coupling. Even allowing the whole second final history to be freely resampled does not avoid (1).

### Local costs

CHECKED · Choose a small angle $\theta>0$, set $\epsilon=\theta/8$, $\eta=1-\cos\theta$. Call a final face rough if $a(U'_f)\ge\eta$. Call an initial face favorable if one of the 14 nonconstant choices of sheets around it, with the usual oriented inverses, produces a word at distance at most $3\theta/2$ from the identity.

* On vertex-disjoint initial faces, the probability all $k$ are favorable is at most $q^k$, with $q=14\,{\rm Haar}(B_{3\theta/2})$ for the identity ball. Fix one mixed word per face. At one change of sheet apply a Haar gauge rotation at that vertex in just one history. It enters exactly one factor of the word. Gauge invariance preserves the law, and the rotations are independent across these faces. Sum over words.
* For $k$ final faces of the same orientation whose anchors agree in all four parities, the probability all are rough is at most $\lambda^k$. Take $\kappa>0$ so small that $6(1-\cos(4\kappa))\le\eta/8$ and $4\kappa<\pi$. Then $\lambda={\rm Haar}(B_\kappa)^{-4}e^{-\beta\eta/8}$.

For the second assertion let $N$ count unit four-cubes. Place the chosen face test on a cube and reflect it into all cubes across integer site planes. Agreement of anchor parities ensures every requested face appears. Write $F(S)$ for the probability of tests on the cube subset $S$ under one final Wilson history. Conditional on the tangential links in opposite site planes, the two halves are independent reflection images. Boundary plaquette terms are fixed. Cauchy–Schwarz gives $F(S)^2\le F(S_+)F(S_-)$ for the two patterns doubling the corresponding half by reflection. Thus
$$
 F(S)\le F(\text{all})^{|S|/N}.
$$
Indeed both descendants of a maximizing pattern for the ratio also maximize it. A nonempty maximizing pattern can be made full by growing a marked rectangle. Reflect the last half-period ending at an incomplete side's end, preserving the other sides and increasing that length from $l$ to $\min(2l,\text{period})$. The full ratio is one. If needed regularize each indicator by a positive constant and take a finite-product limit.

The full event needs at least $N/4$ distinct rough faces because four cubes meet a plaquette. Its unnormalized integral is at most $e^{-\beta\eta N/4}$. Confining all $4N$ links to $B_\kappa$ bounds the partition function below by ${\rm Haar}(B_\kappa)^{4N}e^{-\beta\eta N/8}$, proving the stated $\lambda$.

### From local costs to area

CHECKED · On each of the $L_2L_3$ parallel time–space planes, draw the rectangle of $w$ columns and $n$ rows of plaquettes between the slices. Cut the periodic horizontal adjacency at one seam for this drawing. Label each link by a sheet within $\epsilon$ of $U'$, choosing the prescribed sheet on the two boundaries. Mark links lacking such a sheet as damaged and label them arbitrarily. A face where the labels differ is mixed. If it has no damage, it must be rough in the final history or favorable in the initial one. Otherwise four distance errors totaling at most $4\epsilon$ cannot turn a word farther than $3\theta/2$ away into one closer than $\theta$.

Every plane contains a simple chain of mixed faces from left to right, with corner adjacency allowed. Indeed a side-connected bottom-to-top path of monochromatic faces would propagate a single sheet between opposite boundary labels. To see the alternative directly, color an added bottom row and all monochromatic faces reachable from it red, leaving the rest white including an added top row. Interior grid vertices on the color interface have even degree. Each vertical side has an odd number of ends, so there is an interface crossing between the sides. The adjacent white faces along it are mixed and inside the rectangle, since a reachable monochromatic face cannot touch the top row. Consecutive such faces touch at least at a corner. Erase loops.

Fix one possible chain in each plane with combined length $m\ge A$ counted in faces. Each damaged link can spoil at most two faces of this family. With at most $A/4$ damaged links, at least $m/2$ chain faces remain. Union bound over at most $2^m$ choices of the surviving subset. In each choice take a largest anchor parity class of that subset. It has $k\ge m/32$ vertex-disjoint faces. For any assignment of $r$ of them to initial favorable and the others to final rough, the mass under $\gamma$ is at most
$$
 \min(q^r,\lambda^{k-r})\le q^{r/2}\lambda^{(k-r)/2}.
$$
This uses only the two projection bounds. Summing the assignments gives $\rho^k$ with $\rho=\sqrt q+\sqrt\lambda$.

There are at most $n8^{j-1}$ chains of length $j\ge w$ in each rectangle. Choose $\theta$ small, then $\beta_0$ large, so $t=16\rho^{1/32}\le1/2$. Such choices exist by the vanishing Haar volume of shrinking balls. Sum over lengths and chains. The result is bounded by
$$
 \left[\frac n8\frac{t^w}{1-t}\right]^{L_2L_3}
 \le\left[\frac w4\,2^{-w}\right]^{L_2L_3}
 \le 2^{-A/2},
$$
as claimed. The product counts tuples of paths. It assumes no independence across planes.

### Consequences and quickest remaining test

CHECKED · On the unmodified links a switch that only permutes the two values has no damaged links. Its success probability is at most $2^{-A/2}$, regardless of the number of masks or their adaptivity. For a valid certificate scheme restricted to the budget in (1), $\mathbb E(1-e^{-m})\le 2^{-A/2}$, where here $m$ is again the conditional mean number of successful batches. In particular $m\ge1$ can occur on a fraction at most $2^{-A/2}/(1-e^{-1})$ of the conditioning law. This rules out the raw switch for the stated affinity strategy. It yields **no upper bound on the affinity itself**. The circle group obeys the same proof with ordinary angles and $a(g)=1-\operatorname{Re}g$.

ARGUED · The next test is to perform the comparison **after** integrating internal frames, or to pay explicitly for resampling at least a surface's worth of links. For a candidate small block keep all boundary data needed by the pairing law, check the two projection inequalities against functions of those data, then compute the change of the ordered holonomy in both contexts of [cycle-cells](../../../tools/cycle-cells.md). Reject an argument that proves exchangeability only of a coarsening, drops a mixed difference, or remains sufficient unchanged in weakly coupled U(1). No such successful block estimate is established here.

## Verification scope

CHECKED · [LocalChecks.lean](LocalChecks.lean) with Lean 4.33.1 checks 26 declarations. They cover rational rounding arithmetic and subset sizes, the local projection expansion, the integer second difference, future square, residual numerator identity, the graph enumeration, five- and six-vertex energy decompositions, witnesses and loss polynomials, numerical counterexamples to the unrestricted proposal, the parity count $32k\ge m$, and the four-axis arithmetic. See final successful log. Only standard Lean axioms occur. The first run hit the memory guard and reduction errors. Importing Init alone, elaborating synchronously and requesting kernel reduction for the two closed propositions resolved those errors. The earlier smaller pass preceded the improved rounding proof. The expanded pass had two unused hypotheses in the tree arithmetic. Removing them cleared the warnings. The final run added the exact slot adjacency and five-vertex checks. The flow constructions, extension to real variables, transfer identity, Haar and reflection arguments, path geometry and estimates above were checked by hand only. No mass gap or continuum construction is certified.
