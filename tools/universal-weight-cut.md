---
name: Universal cuts in restricted weight multisets
does: Detect impossible irreducible restrictions using a common ordering across a whole cone of linear functionals.
use_when: A unique highest weight must persist while the cocharacter varies and the upper weight has a strict coordinate drop.
kind: rigidity
field: Representation theory
status: proved
checked: CHECKED by Codex by the interior zero argument, an exchange and a tied-weight example.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Finite-Congruence-Lattices-Characterization-and-Undecidability-September-24-2026/paper.pdf — §9, chamber maxima and type A orbit cuts (https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Finite-Congruence-Lattices-Characterization-and-Undecidability-September-24-2026/build/sections/weights.tex#L521-L613)
found: 2026-12-26
---

## Statement

PROVED in type A. CHECKED finite linear form of the argument. Take vectors $v_1,\ldots,v_n$ in a real finite dimensional space $V$, retaining repeated entries, and real $c_1\ge\cdots\ge c_n$. On a full-dimensional convex cone $K\subset V^*$ suppose
$$
 \max_{d\in S_n c} \sum_i d_i h(v_i)=h(\mu)\qquad(h\in K)
$$
and only one distinct coefficient vector in this orbit sums against the $v_i$ to $\mu$. For each $c_a>c_{a+1}$ there is a single set of $a$ indices $I$ such that every $v_i-v_j$, $i\in I,j\notin I$, is nonzero and nonnegative on $K$. These sets are nested. In the type A application $v_i$ are all restricted natural weights, $c$ is the ambient highest weight, $K$ is the lower dominant chamber. Irreducibility with a one-dimensional highest space supplies the two assumptions by the weight polytope and multiplicity.

## Why it works

Fix a maximizer at one interior point. The linear gap from this fixed choice to $h(\mu)$ is nonnegative on the cone and zero at that point, so perturbing in both directions forces it to vanish identically. Exchanging two coefficients across a drop gives $(d_i-d_j)h(v_i-v_j)\ge0$ throughout the cone. Equal vectors would give two different orbit weights at the top. Thus an entire tied block has to lie on one side. In dominance order on fixed-sum words the selected set must be an initial segment both in decreasing left lexicographic order and in increasing order read from the right. Intersect the two lists before checking all prefix inequalities.

## Limits

CHECKED that $(v_1,v_2)=(v,v)$ with $c=(1,0)$ has a linear maximum but fails strictness. Using only extremal weights can hide these ties. The two lexicographic tests are necessary. This version makes no assertion for spin weights or about the later classification of long chains.

## Tried on

- Yang–Mills (2026-12-26). ARGUED no direct use. Tensor products in Wilson expansions generally contain several components and the thermal trace counts all their multiplicities. Selecting a highest weight would lose the quantity being bounded.
