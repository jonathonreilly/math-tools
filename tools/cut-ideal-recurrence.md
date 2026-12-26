---
name: Reachability recurrence for invariant cut ideals
does: Compute a permutation-invariant Hilbert series from smaller arrays by removing the unreachable slots.
use_when: Euler products encode incoming cuts and slots of each type are interchangeable.
kind: counting
field: Quiver varieties and equivariant cohomology
status: proved
checked: CHECKED by Codex by hand for the Euler-class injection, orbit count and a two-slot example.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/The-equivariant-cohomological-Hikita-conjecture-for-arbitrary-quivers-September-24-2026/main.pdf §5, multipartitions and cut ideals, §6 cut recurrence and generating ratio
found: 2026-12-22
---

## Statement

**PROVED.** Take finitely many types $a=(i,s)$ with positive integer size $s$. There are $m_a\ge0$ labeled slots of each type. Use nonnegative integer framing counts $w_a=w_i$ and symmetric nonnegative integral edge counts $b_{ab}=c_{ij}\min(s,t)$ for $b=(j,t)$, with $c_{ii}$ even. In the complex polynomial ring on degree-one variables $x_d$ per slot, impose for every nonempty slot set $S$
$$\prod_{d\in S}x_d^{w_{a(d)}}\prod_{d\in S,e\notin S}(x_d-x_e)^{b_{a(d)a(e)}}=0.$$
Let $h_m$ be the Hilbert series of the quotient invariant under permutations within types. Put $(q)_m=\prod_a\prod_{j=1}^{m_a}(1-q^j)$, $w(k)=\sum w_a k_a$, $b(k,l)=\sum b_{ab}k_al_b$. Then $h_0=1$ and
$$h_m=\frac1{(q)_m}-\sum_{0<|k|,\ k\le m} q^{w(k)+b(k,m-k)}\,\frac{h_{m-k}}{(q)_k}.$$
The result is polynomial. A component disjoint from the framing vertex gives a unit cut and zero quotient.

## Why it works

Put $w_a$ arrows into each slot from a fixed root and $b_{ab}$ arrows in each direction between distinct slots. Let the slot torus act by basis change on scalar arrow values. Stratify by the exact set $S$ unreachable via nonzero arrows. Its incoming coordinates vanish. Others form an equivariant vector bundle over the reachable locus of the complement. The incoming product is its normal Euler class. Its highest degree in the removed variables is a single monic monomial, hence multiplication is injective even over a nonreduced complement ring. Self-intersection gives injective Gysin maps as one removes the strata in decreasing cardinality. The projection formula identifies the kernel with the displayed ideal. Invariants are exact over $\mathbb C$ and each count vector is **one orbit**. Only incoming arrows contribute codimension.

**CHECKED.** With two equal slots, $w=1,b_{aa}=2$, one gets $h_1=1$ and $h_2=(1-q^2)/(q)_2-q^3/(1-q)=1+q+q^2$. Directly $xy=0$ and the singleton cuts give $x^3=y^3=0$. The symmetric quotient has basis $1,x+y,x^2+y^2$.

## Limits

Do not insert binomial multiplicities or double the cut degree. The reachability proof also works for arbitrary nonnegative symmetric multiplicities. The comparison to the Coulomb algebra via multipartition filtration and the CITED Hausel formula were not independently checked.

## Tried on

- Yang–Mills (2026-12-22) · ARGUED, no direct use. Gauge-invariant mode counting without a size estimate on each contribution cannot control a log partition function.
- ARGUED (2026-12-22) · Untested. For graded positivity questions about quiver counting functions, first test whether a proposed ratio becomes this convolution after the shift $q^{-b(m,m)/2-w(m)}$.
