---
name: Fusing countable hit tests into one law
does: Uniform solutions on every countable set with one diffuse test yield one law with globally square-summable hits.
use_when: Limits may acquire new hits, pointwise constraints range over a compact metric space and probability mixtures remain feasible.
kind: local-to-global
field: Probability and geometric analysis
status: proved
checked: CHECKED by Codex for separation, persistence under splitting and a counterexample without diffuse testing
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Koebes-Circle-Domain-Conjecture-September-23-2026/build/sections/04-laws.tex#L409-L597 (§ Fusion of laws) | https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Koebes-Circle-Domain-Conjecture-September-23-2026/build/sections/04-laws.tex#L598-L692 (§ Application to path laws)
found: 2026-12-26
---

## Statement

**PROVED.** Let $S$ be standard Borel, $B$ compact metric, $H\subset S\times B$ Borel. A Borel family $\mathcal M\subset\mathcal P(S)$ is closed under all Borel probability mixtures and carries a Polish topology with the same Borel sets in which
$$
 m_z(s)=z\{x:(x,s)\in H\}
$$
is jointly upper semicontinuous in $(z,s)$. For every countable $D\subset B$ and every finite atomless Borel measure $\lambda$ on $B$, suppose one $z\in\mathcal M$ satisfies both $\|m_z|_D\|_2\le C$ for the same finite $C\ge0$ and $\int m_z\,d\lambda=0$. Then for every $\epsilon>0$ one $\bar z\in\mathcal M$ satisfies
$$
 \sup_{F\subset B,\ F\ {\rm finite}}\Big(\sum_{s\in F}m_{\bar z}(s)^2\Big)^{1/2}\le C+\epsilon .
$$
In particular only countably many labels can have positive hit probability. This concerns the law. An individual sample may hit uncountably many labels.

## Why it works

**PROVED.** Call a set of candidates small when it fails some joint test. These sets form a sigma ideal by taking the union of the countable sets and a summable positive mixture of the normalized measures. In a nonsmall closed set discard relatively open small basis pieces. The remaining closed core is nonsmall and each of its points has only nonsmall neighborhoods in the original set.

At separation $r>0$ take the compact set of positive atomic measures on $r$-separated finite tuples with weight vector of norm at most one, then all probability barycenters. For each barycenter the atomic weights have norm at most one by convexity on every finite set. Apply a joint test to its atoms and diffuse remainder to find a core law with integral $\le C$. Upper semicontinuity gives an open cover at $C+\epsilon/4$. Take a finite subcover.

**CHECKED.** The affine vector of integrals against the selected laws misses the open orthant above $C+\epsilon/4$. Separation gives a nonzero nonnegative normal by unboundedness in each positive direction. Normalize to get mixture weights. Testing atomic measures gives the separated-set bound by Euclidean duality. The maximum over those compact tuple and weight spaces is upper semicontinuous in the centers. Thus the bound $C+\epsilon$ holds for **every simultaneous replacement** inside sufficiently small closed balls around them.

Split each nonsmall parent this way, intersecting its children with itself. Use $r_n\downarrow0$, diameters $\le2^{-n}$ in a complete metric. Mix the branch limits by the split probabilities. At any fixed depth integrate the robust bound over the product of the child conditional laws, then over parents. Convexity charges the slack just once. Every fixed finite set is separated at some depth. A bare weak limit could gain hits.

## Limits

**CHECKED, counterexample.** On $S=B=\mathbb R/\mathbb Z$ take all laws and hit $s$ when $s-x$ lies in a closed nowhere dense set $K$ of positive Haar measure. The relation is closed. For any prescribed countable $D$, Baire gives a shift missing all of $D$, hence $C=0$ works for those tests alone. Every mixture has Haar integral $|K|>0$ by translation invariance. Its hit function cannot have finite counting norm. The diffuse test is indispensable in this generality.

The paper keeps occupation bounds and mean visits on previously named labels by mixture closure. It extends only hit probabilities to arbitrary labels. I did not check all the Borel coding of paths.

## Tried on

- **Yang–Mills (2026-12-26), ARGUED, open as a selection step.** If one needs a common law of seam replacements, impose any fixed energy and leakage budgets in $\mathcal M$ first. Test a diffuse distribution of bad boundary labels against every candidate. Positive lower mass kills the idea immediately. A hit bound by itself cannot sum a trace over weak individual channels. See the coverage test.
- **Conformal removability for uncountable unions (2026-12-26), ARGUED, untested.** Seek one crossing law controlling encounters with all exceptional pieces. First test whether the hit relation can be made closed without relaxing the geometric budget.
