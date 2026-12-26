# How much can two time slices tell us about their pairing?

**ARGUED · Decision, 2026-12-22.** Test a finite set of coarse observations first. If they distinguish two independent periodic samples from the same samples with their second walls exchanged, they can already rule out a proposed side. Failure to distinguish them is informative only with an upper bound on all remaining observations. Below is one such bound with an explicit cost in angular resolution. There is no estimate here on the resulting, still very large, finite experiment at weak coupling.

**CITED · Provenance.** The team's `gap-transfer.md` §§1–2 gives the Wilson transfer kernel and positivity. `gap-solve44-astra62.md` (1) already gives the equal-half crossed affinity. `gap-pressure-level-astra62.md`, in its comparison of wall marginals, uses the four rectangles and cancellation of single-wall terms. `gap-wmix-solve-neon.md` Theorem 2 discusses why a bounded statistical distance alone is unlikely to improve a purity criterion. I use those as records of prior work. The calculation below is self-contained. It combines [four-terminal identification](../../../tools/four-point-inverse.md), the conditional variance accounting behind [pivotal interpolation](../../../tools/pivotal-interpolation.md), and the warning about selection in [adaptive transcripts](../../../tools/adaptive-transcript-entropy.md). None of these papers claims a Wilson estimate.

## 1. The finite quantity

**CHECKED · By hand.** Use product Haar probability on links and one Wilson factor $\exp[-\beta(1-\frac12\operatorname{Re}\operatorname{tr}U_p)]$ per geometric plaquette, $\beta>0$. Write $Z_i$ for the periodic box with $i$ sides $2D$ and $4-i$ sides $D$, at one coupling with integer $D\ge3$. For $0\le i<4$ put
$$J_i=2\log Z_i-\log Z_{i+1},\qquad e_i=1-Z_{i+1}/Z_i^2,\qquad w_i=2^{3-i}.$$
Then $\Phi_2=\sum_i w_iJ_i$. For each step, choose the side being doubled as time. Split the spatial plaquette actions equally between neighboring slabs and integrate temporal links to obtain a positive, symmetric one-step kernel. Reversing a slab preserves the weight. Write $A(x,y)$ and $B(x,y)$ for its powers at $\lfloor D/2\rfloor$ and $\lceil D/2\rceil$. All integrations below are over spatial links with Haar probability. These are positive continuous functions at fixed cutoff.

For four walls $x,x',y,y'$ put
$$a=A(x,y)A(x',y'),\quad b=A(x,y')A(x',y),\quad
c=B(x,y)B(x',y'),\quad d=B(x,y')B(x',y).$$
Here $d$ denotes a product, not a length. Gluing slabs gives $\int ac=\int bd=Z_i^2$ and $\int ad=\int bc=Z_{i+1}$. In the latter two integrals the four arcs form one circle of length $2D$. Thus
$$2Z_i^2 e_i=\int(a-b)(c-d).$$
For even $D$ this is a square. For odd $D$ the integrand can have either sign. **CITED** positivity as an operator, distinct from pointwise positivity, implies $J_i\ge0$ from $\sum\lambda^{2D}\le(\sum\lambda^D)^2$. The upper test below does not need that direction.

## 2. An observation with a bounded second moment

**CHECKED · Finite algebra and hand derivation.** A fair sign chooses between the two normalized densities $P=ac/Z_i^2$ and $Q=bd/Z_i^2$. Write $M=(P+Q)/2$. The conditional mean of that sign on seeing the four walls is
$$t=\frac{ac-bd}{ac+bd}.$$
Log odds are a double difference of $\log(AB)$, so all one-wall factors cancel there. They still affect the sampling measure. A direct identity gives
$$(ac-bd)^2-(a-b)(c-d)(ac+bd)=cd(a-b)^2+ab(c-d)^2.$$
Divide by $ac+bd$ and integrate. With $V_i^{\rm full}=\mathbb E_M t^2$,
$$e_i\le V_i^{\rm full}\quad\text{for every }D,\qquad
\tfrac12 V_i^{\rm full}\le e_i\le V_i^{\rm full}\quad\text{for even }D.$$
The even lower bound uses $2(a-b)^2(a^2+b^2)-(a^2-b^2)^2=(a-b)^4$.

For a finite partition $\mathcal P$ of the observations, the exact coarse quantity is
$$V_i(\mathcal P)=\frac12\sum_{C\in\mathcal P}\frac{(P(C)-Q(C))^2}{P(C)+Q(C)}$$
with zero-mass terms omitted. These are **integrated cell probabilities**, not values at cell centers. For a refinement, the increase is the squared $L^2(M)$ distance between the two conditional means. In particular splitting a cell of mass $p+q$ into parts of masses $p,q$ and posterior means $u,v$ adds $pq(u-v)^2/(p+q)$. A decision tree with predictable choices also works. There is no charge for the number of candidate trees when the tree is fixed before sampling. Searching for a tree on the same data used for an empirical estimate would require a new argument.

**CHECKED · Fast lower test.** For a bounded statistic $F$ visible to the partition, Cauchy–Schwarz gives $V_i(\mathcal P)\ge(\mathbb E_P F-\mathbb E_Q F)^2/(4\mathbb E_M F^2)$ if the denominator is positive. In particular take $F=(f(x)-f(x'))(g(y)-g(y'))$. Its mean under $P$ equals twice the single-pair covariance and under $Q$ is the negative. At even $D$, one shape with $w_i V_i(\mathcal P)>1/50$ refutes that side, using $-\log(1-e)\ge e$ and nonnegativity of the other $J$'s. Low power of a particular statistic proves no upper bound.

## 3. Paying for the information that rounding loses

**CHECKED · Hand bound for this Wilson normalization.** On one wall with $V=2^iD^3$ spatial sites, fix a deterministic spanning tree and root. Gauge-transform tree links to identity, keeping the root frame fixed. This leaves $3V-(V-1)=2V+1$ chord variables. Indeed conditional on the tree, each other link is multiplied on the left and right by fixed group elements, preserving product Haar. Both joint densities are invariant under independent wall gauges by changes of variables on the attached slab links. Thus the tree variables can be dropped under both laws. In particular, the two wall pairs can use the very same gauge convention without knowing the hidden sign.

Partition each chord's SU(2) into finitely many cells of operator-norm diameter at most $h$. For example use half-open Euclidean cubes of side $h/2$ in the four coordinates of a unit quaternion, assigning faces consistently. The operator distance of two such matrices equals Euclidean chordal distance. Let $\mathcal P_h$ reveal all cell indices on all four walls. Then
$$0\le V_i^{\rm full}-V_i(\mathcal P_h)\le 36(2V+1)\beta^2 h^2.$$

To verify it, reveal the precise chord values one by one after the indices. Each chord occurs in six plaquettes in the relevant full box with side lengths at least three. Holding all other links fixed, moving that one representative link by at most $h$ changes each normalized real trace by at most $h$ by unitary invariance, also for a reversed link. The complete weight ratio thus lies between $e^{-6\beta h}$ and $e^{6\beta h}$. For either pairing, integrating the remaining variables preserves this bound. The integration domain for those variables is unchanged because the partition is a product of chord cells. The same argument holds with the preceding precise values fixed.

Between two possible values of this revealed chord the **log odds** therefore change by at most $12\beta h$. The posterior mean is the hyperbolic tangent of half the log odds, hence has conditional range at most $6\beta h$. Its conditional variance is at most one quarter the squared range, by averaging $(X-l)(u-X)\ge0$ for $l\le X\le u$. Conditional means form a martingale. Summing the variance increments of $4(2V+1)$ coordinates proves the claim. This uses no independence of the Wilson links under their weighted law.

**CHECKED · Sufficient finite test.** At each of the four shapes take
$$h_i\le [600(1+\beta)\sqrt V]^{-1}.$$
Since $2V+1\le3V$, the unresolved part is at most $108/600^2=3/10000$. If all four $V_i(\mathcal P_{h_i})\le1/3002$, then every $e_i\le1/1501$, whence $J_i\le e_i/(1-e_i)\le1/1500$. The weights sum to 15, giving $\Phi_2\le1/100$. No parity restriction was used for this implication. Smaller tolerances can be traded between shapes using the weighted log inequality.

## 4. Falsification and the missing estimate

**CHECKED · Scale test.** A single nonnegative transfer spectrum with period-$D$ weights normalized by their largest value to $1,r,r^2,\ldots$ has purity $(1-r)/(1+r)$. With $r=1/1024$, the first shape alone costs at least $8(1-1023/1025)>1/100$. This is a synthetic gapless scaling family if the one-step excitation energy is $\log(1024)/D$ in lattice units. A periodic free oscillator with frequency $2\pi/D$ has still larger $r=e^{-2\pi}$ since $2\pi<6.3<20/3<10\log 2$ by $\pi<22/7$ and strict convexity of $1/x$ averaged on $[1,2]$. These are checks on the required discrimination, not a derivation for compact U(1).

**ARGUED · Remaining problem.** The residual bound is uniform only by making cells finer with the cutoff. It gives no computationally cheap net. The number of cells grows extremely fast, and a uniform upper bound on the retained information is missing. The one-link argument works for abelian links too. To try a genuinely different step, group the conditional variance increments by physical length and look for a summable bound on each group after conditioning on a fixed exterior. A color class with at most one free link per plaquette gives a product reference conditional on all other links, but after the interiors of the slabs are integrated out that product structure need not survive. Test this first. The [adaptive entropy lemma](../../../tools/adaptive-transcript-entropy.md) requires a fresh reference and bounded input overlap. Conditioning on the sign or the exterior can itself supply the missing information. One cannot charge the conditional estimates as if they controlled the whole observation.

The target remains one admissible family and the quantifiers in the [ledger](../../../coverage/openai.md). This comparison is a way to reject or localize a proposed bound. It supplies neither a strictly weaker Wilson premise nor the nonabelian estimate.

## 5. Verification scope

**CHECKED · Lean 4.37.1.** [Rectangle.lean](../../../work/openai/b02/Rectangle.lean) proves the finite list mixed-minor equality, the ordered-ring upper bound for arbitrary positive rectangular arrays, the even polynomial identity, the binary variance formulas and the four weights. [Budget.lean](../../../work/openai/b02/Budget.lean) checks the scalar variance bound from its moment premise, accumulation, threshold arithmetic and geometric example over the rationals. The successful rectangle log and budget log list only the standard axioms `propext`, `Classical.choice` and `Quot.sound`. Each source imports only Init. From the output root with that toolchain on PATH, run each command separately.

```sh
lean -j1 -M640 -T200000 work/Rectangle.lean
lean -j1 -M640 -T200000 work/Budget.lean
```

The Haar integration, gauge fixing, conditional-probability and analytic arguments are hand checks. Neither paper-level verification nor a Yang–Mills theorem is claimed from the finite checks.
