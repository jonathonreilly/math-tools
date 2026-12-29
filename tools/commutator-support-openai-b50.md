---
name: Sparse support from the commutator form of a stabilizer
does: Convert small orbit size into a short list of edge coordinates controlling the central stabilizer, independently of the object’s rank.
use_when: Many local translations have central commutators and each face contributes a separate alternating block.
kind: rigidity
field: Finite model theory
status: proved
checked: CHECKED by Codex via scalar extension and independently via opposite pivot orders. Lean checks isolatePivot and pivotBound. The cochain argument is by hand. The full logic lower bound was not verified.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Choiceless-polynomial-time-with-counting-does-not-capture-polynomial-time-September-23-2026/paper.pdf §3, central extension and supports (https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Choiceless-polynomial-time-with-counting-does-not-capture-polynomial-time-September-23-2026/build/sections/03-support.tex#L1-L250) and https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Witnessed-symmetric-choice-is-strictly-stronger-than-choiceless-polynomial-time-with-counting-September-24-2026/paper.pdf §6, cochains and small orbits (https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Witnessed-symmetric-choice-is-strictly-stronger-than-choiceless-polynomial-time-with-counting-September-24-2026/build/sections/05-support.tex#L40-L233)
found: 2026-12-28
---

## Statement

PROVED. In the open grid $\{0,\ldots,L-1\}^3$, $L\ge2$, let $E$ be coordinate edges oriented positively, $F$ unit squares, $c_f$ oriented boundary vectors, $\partial$ signed incidence and $K=\ker\partial$ over $\mathbb F_3$. Put $V=(\mathbb F_3^2)^F$, with $\omega$ the two-dimensional determinant. Multiply in $H=V\times K$ by
$$(u,k)(v,l)=(u+v,k+l+\tfrac12\sum_f\omega(u_f,v_f)c_f).$$
For any $H$-set and point $x$ with stabilizer $S$, put $U=\mathrm{proj}_V S$, $K_0=S\cap K$, $a=\operatorname{codim}U$, $d=\operatorname{codim}_K K_0$, $h=\log_3|Hx|=a+d$. There is $T\subset E$, $|T|\le 2Lad\le 2Lh^2$, such that $k\in K$ vanishing on $T$ fixes $x$. A central translation acts freely on the scalar in each affected edge block, so one atom per selected edge suffices in the application.

CHECKED strengthening. One common set of size at most $\lfloor La/2\rfloor\le Lh/2$ works, and the open-box proof works in every dimension. For $d=0$ take the empty set.

CITED and CHECKED. The simultaneous **face** count is already in LIBRARY/tools/commutator-support.md (2026-12-22, small-orbit lemma and scalar-extension argument). Its general version takes a prime $p$, a finite-dimensional central $\mathbb F_p$-space $Z$, and arbitrary $z_i\in Z$ for $1\le i\le n$. On two copies of $\mathbb F_p^n$ and $Z$, use addition with extra central term $\sum_i u_i v'_i z_i$ in the product of $(u,v,k)$ and $(u',v',k')$. With the analogous $U,K_0,a,d$, at most $a=\log_p|Hx|-d$ of the $z_i$ move the point. The argument below uses only the commutators, so covers this law even at $p=2$. The common **edge** support estimate uses the grid in addition.

## Why it works

PROVED mechanism. For $\lambda$ annihilating $K_0$, the form $\sum_f\lambda(c_f)\omega(u_f,v_f)$ vanishes on $U\times U$ by lifting to $S$ and taking commutators. If $t$ coefficients are nonzero the rank is $2t$ even when the boundaries are dependent. Quotient by the radical. An isotropic space in the remaining $2t$ dimensions has dimension at most $t$, so $t\le a$. Extend $\lambda$ to an edge cochain. Its curl is precisely these coefficients, and subtracting a vertex gradient preserves the functional on $K$. The papers thin each basis cochain separately.

CHECKED face count. Let $\lambda_i$ be a basis of the annihilator. Over the rational function field $\mathbb F_3(z)$ use $\lambda=\sum_{i=1}^d z^{i-1}\lambda_i$. The same isotropy holds on the scalar extension of $U$ by bilinearity. The coefficient at $f$ is nonzero exactly when some $\lambda_i(c_f)\ne0$, by independence of monomials. Thus the **union** of active faces already has size $\le a$. The dimension argument uses no evaluation at a field element.

CHECKED second proof. Order the $n=|F|$ faces. Write $P$ for the projection of $U$ onto the first coordinate on each face, and $Q=\{v:(0,v)\in U\}$. Use forward echelon rows for $P$ and backward echelon rows for $Q$. At a common pivot $f$ the two normalized rows $u,v$ have pointwise product exactly $\mathbf1_f$. Lift the first row to $(u,w)\in U$. Its commutator with $(0,v)$ gives $c_f\in K_0$. Thus active faces avoid all common pivots. They number at most $2n-\dim P-\dim Q=a$ by rank-nullity. In [Checks.lean](../work/Checks.lean), isolatePivot and pivotBound check the row product and the simultaneous counting argument given the rows and their orthogonality against the coefficient family. Obtaining the rows and identifying their dimensions are hand steps.

Take edge representatives of all $\lambda_i$ together as one vector-valued cochain. Subtract a prefix-sum gradient in direction one so these edges vanish. Of $t$ active faces let $t_\parallel$ contain direction one and $t_\perp$ be the others. Pick a transverse slice uniformly, thin its edges inductively and extend the gauge constantly in direction one. In dimension one the prefix sum removes everything. Copying the thinned slice costs at most $L(L/2)(t_\perp/L)$ edges in expectation. Departures from that copy require a parallel face between the slice and the edge. A face splitting the line into $j$ and $L-j$ sites is crossed by $2j(L-j)/L\le L/2$ paths on average. So the additional expected cost is at most $(L/2)t_\parallel$. Some choice achieves the combined bound. The resulting support $T$ makes every $\lambda_i$ vanish on flows zero there. Double annihilation gives $K_0$.

## Limits

CHECKED face equality. In the general law take $Z=\mathbb F_p$ and every $z_i=1$. For the action on cosets of the subgroup $\{(u,0,0)\}$ at its identity coset, all $n$ indices move, $d=1$, and the orbit size is $p^{n+1}$.

CHECKED sharpness across dimensions. In a planar open grid the square boundaries form a basis of the cycle space by peeling outer squares and counting dimensions. Let $\lambda$ equal one on a middle square boundary and zero on all others. Set $K_0=\ker\lambda$ and let $U$ impose just one vanishing coordinate on the middle face. Then $S=U\times K_0$ is a subgroup, so the identity coset for the left action on $H/S$ realizes $a=d=1$. Any controlling set $T$ makes $\lambda$ factor through restriction to $T$. Extend the resulting linear functional to all coordinates there. Its cochain has curl only at the middle square. In the dual graph its support must connect that square to the exterior, since summing curl over a disconnected component cancels every internal edge. The distance is $\lfloor L/2\rfloor$. This certifies the universal factor in the open-box argument along even planar sides.

The block identity and fixed central subgroup are essential. For a periodic box zero curl can have nonzero periods. On an $L^d$ torus the cochain equal to one on a single wrapping seam in direction one and zero elsewhere has zero curl and period one on each of $L^{d-1}$ disjoint coordinate cycles. Every representative needs at least that many edges. The sharpening concerns central supports only.

## Tried on

- Choiceless polynomial time (2026-12-28) · CHECKED for central support on the open grid. The bound still allows dependent face boundaries. An orbit bound on a set does not automatically apply to its members.
- Yang–Mills (2026-12-28) · CHECKED failure of independent electric translations. Quaternion units have central commutator $-I$. This acts trivially on neutral labels, and independent left translations on charged links can change adjacent plaquette traces.
- Yang–Mills (2026-12-28) · CHECKED by hand · failed for the full torus. The seam example persists with the central matrix $-I$ in SU(2). All plaquettes are trivial and each wrapping product is $-I$, unchanged by conjugation. ARGUED · On open blocks test whether any Wilson boundary law supplies a central commutator action with the stated rank blocks. Ordinary gauge transformations give no such hypothesis, and $L$ itself grows with refinement. See coverage.md for a scale-independent normalized variant and its obstruction.
