---
name: Countability from a four-arc crossing
does: Pairs of independent planar path laws with small local occupation and controlled common boundary hits rule out uncountably many endpoints.
use_when: Each obstruction produces paths to one end, and their diffuse intersections can be eliminated in order.
kind: counting
field: Geometric probability
status: proved
checked: CHECKED by Codex for the local probability bounds and the failure of pointwise tests alone
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Koebes-Circle-Domain-Conjecture-September-23-2026/build/sections/05-selection.tex#L21-L176 (§ on diffuse intersections) | https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Koebes-Circle-Domain-Conjecture-September-23-2026/build/sections/05-selection.tex#L183-L317 (§ Countably many unavailable endpoints) | https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Koebes-Circle-Domain-Conjecture-September-23-2026/build/sections/03-barriers.tex#L88-L187 (§ on residual contacts)
found: 2026-12-26
---

## Statement

**PROVED, extracted form.** A topological sphere $X$ is the union of an open surface $G$ with its physical spherical metric and a compact totally disconnected set $B$. For each of a family of distinct $p\in B$ let $\mu_p$ be a law of continuous paths to $p$ with finite arclength in $G$, counted with multiplicity. Suppose

* Mean domain arclength is $g_p\,da$, $g_p\in L^2(G)$, and $m_p(s)=\Pr_p(\text{hit }s)$ belongs to counting $\ell^2(B)$.
* For each $p$ there are arbitrarily small nested open Jordan disks from a **common countable collection**, shrinking to $p$, with boundary in $G$, such that its paths start outside their closures a.s.
* For every distinct pair, independent samples have all common hits in $B$ confined a.s. to a fixed countable set depending on the two laws.

Then the family is countable. No common upper bound on the norms is needed.

## Why it works

**PROVED.** Last hits of the disk boundary are atomless. In a physical coordinate centered on a fixed point, $1/(r\log(r_0/r))$ on $0<r<r_0/e$ has finite area $L^2$ norm but infinite line cost for any path leaving the disk from the point. This contradicts finite mean cost for a point of positive hit probability.

For any $\delta>0$, uncountably many laws would share a disk $U$ with both $\|g_p\|_{2,U\cap G}$ and $\|m_p\|_{2,(U\cap B)\setminus\{p\}}$ below $\delta$. By countable thinning again they share four disjoint ordered boundary arcs each receiving last-hit probability at least $1/10$. Take two paths each to $p$ and $q$ independently. With probability at least $10^{-4}$ the last hits alternate. Joining like tails through their endpoints forces a cross-pair intersection in $U$.

**CHECKED.** For one cross-pair the dust cost is at most $2\delta+\delta^2$ by separating the two endpoints and applying Cauchy–Schwarz on the countable remainder. In $U\cap G$ integrate $a^{-2}1_{d(x,y)<2a}$ against the two arclengths. A meeting costs at least $1/4$ for sufficiently small $a$, since each path spends length $\ge a/2$ before leaving a small ball. Both kernel marginals integrate to at most $C$ by the ball area bound. Independence, the $L^2$ operator bound and Fatou give probability $\le4C\delta^2$. Thus $10^{-4}\le4(2\delta+(1+4C)\delta^2)$, impossible for small $\delta$.

## Limits

**PROVED in the paper.** To obtain the third hypothesis they build the first uncountable ordinal's worth of laws successively, imposing only countably many predecessors per step. For later residual contacts, after deleting finite $P$ exhausting the earlier positive hits $A$, the imposed conditional encounter bound integrates to at most $\|m_{\rm early}1_{A\setminus P}\|_2\|n_{\rm late}|_A\|_2$, where $n$ counts mean visits. Earlier residual contacts with later tagged levels are removed by the analogous weighted level bound. Two tags are handled by absolute continuity of independent level tuples and the highest present level's incompatibility with a lower nontrivial continuum. I did not check all path measurability details.

**CHECKED.** Two independent random sets can always meet even with zero hit probability at every fixed point. Take a uniform row and a uniform column of the product of two Cantor probability spaces with nonatomic marginals. They meet in one point. Hence the third assumption needs a real argument.

## Tried on

- **Yang–Mills (2026-12-26), ARGUED, failed as a direct transplant.** Two curves with alternating endpoints can miss in four dimensions. A sheet version would need forced intersection and occupation control for two random surfaces, with a separate group-sensitive estimate.
