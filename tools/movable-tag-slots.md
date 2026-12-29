---
name: Moving auxiliary tags to arbitrarily cheap slots
does: An enlarged modulus problem enforces absolute continuity of every tag law without adding a compulsory cost to the original objects.
use_when: Countably many labels may be renumbered without changing the object, and the underlying lower bound survives deleting null tag sets.
kind: construction
field: Measure duality
status: proved
checked: CHECKED by Codex for the renumbering argument, the atom normalization and the failure of a uniform slot density bound
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Koebes-Circle-Domain-Conjecture-September-23-2026/build/sections/04-laws.tex#L91-L247 (§ Measure-family duality) | https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Koebes-Circle-Domain-Conjecture-September-23-2026/build/sections/04-laws.tex#L248-L407 (§ Prescribed-countable-set extraction)
found: 2026-12-26
---

## Statement

**PROVED, abstracted special case.** Let $Y,T$ be Polish with finite Borel measures $\sigma,\tau$. A standard Borel family of codes carries finite positive measures $\nu_a$ on $Y$ and at most countably many tags $t\in T$ placed in distinct positive integer slots, all data Borel. Moving the tags in order to arbitrary later unused slots remains admissible and leaves $\nu_a$ unchanged. Suppose for every $\tau$-null Borel $N$ the codes with all tags outside $N$ have modulus at least $c>0$. Modulus means the infimum of $\int h^2\,d\sigma$ over nonnegative extended Borel $h$ satisfying $\int h\,d\nu_a\ge1$ for **each** such code.

For every $C>c^{-1/2}$ a probability law on codes has
$$
 \mathbb E\nu_a=p\sigma,\qquad
 \mathbb E\sum_{k\ {\rm used}}2^{-k}\delta_{t_k}=q\tau,\qquad
 \|p\|_2^2+\|q\|_2^2\le C^2 .
$$
In particular every slot subprobability is absolutely continuous. For countably many types use their disjoint union with positive summable weights multiplying probability reference measures.

## Why it works

**PROVED.** Work on $Y\sqcup T$ with the two measures added, and enlarge each object measure by its weighted tag measure. For an admissible finite-norm test $(h,H)$ delete the null set where $H=\infty$. For a remaining code move its $j$th tag to a slot $k$ so late that $2^{-k}H(t)\le\epsilon 2^{-j}$. Thus $\int h\,d\nu_a\ge1-\epsilon$ for every such original object. Letting $\epsilon\to0$ gives the same lower bound $c$ on enlarged modulus.

The paper proves the $L^2$ barycenter duality used here, crediting Ambrosio–Di Marino–Savaré (**CITED**). To see why null sets do not invalidate compact extraction, take convex combinations $v_k$ of tails in an increasing-family approximation, converging to $h$ with summable $L^2$ errors. Add $\epsilon\sum|v_k-h|$ using the actual representatives. An object either sees infinite correction or sees convergence of integrals. Thus all constraints survive. Lower semicontinuous majorants, nested finite covers in a complete refined topology and finite-test separation yield the law.

**CHECKED.** The slot-$k$ marginal is dominated by $2^k q\tau$. For countably many visit counts $N_s$ add atoms of reference mass $c_s^2$ with $c_s>0$, $\sum c_s^2<\infty$, using object masses $c_sN_s$ of finite sum. Their contribution to squared mean density is exactly $\sum_s(\mathbb E N_s)^2$. The arbitrary normalization disappears.

## Limits

This ensures absolute continuity separately. Even a single active slot $k$ with uniform law on a set of measure $4^{-k}$ has weighted density of norm one and unweighted norm $2^k$. There is no uniform bound from domination alone. An individual tag pinned to a null set breaks the deletion hypothesis. I did not independently reprove the general duality theorem.

## Tried on

- **Yang–Mills (2026-12-26), ARGUED, no direct estimate.** Auxiliary continuous choices could be made generic simultaneously in a comparison law. If the required estimate sums unweighted errors over all choices, the exponential slot loss already defeats it.
