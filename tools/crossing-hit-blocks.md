---
name: Crossing block hits after conditioning on occupancy
does: Bounds the probability of a second disjoint cover under a first one using only the overlap sizes.
use_when: Two partitions of independent slots must both hit every cell and the second moment is sensitive to small overlaps.
kind: concentration
field: Random graph minors
status: proved
checked: Codex derived the covariance and the factors and checked a counterexample to disjointness removal
source: https://hexagonmath.org/2612.08099v1 §3, first lemma on negative association
found: 2026-12-26
---

## Statement

**PROVED.** Take finitely many independent Bernoulli slots with common success probability $0<p<1$. Condition on a hit in each of the nonempty pairwise disjoint blocks $E_i$. For a second pairwise disjoint family $F_j$, write $q=1-p$, $d_{ij}=|E_i\cap F_j|$. Then
$$
\Pr(\text{all } F_j\text{ hit}\mid\text{all }E_i\text{ hit})
\le\prod_j\left[1-q^{|F_j|}\prod_i
\frac{1-q^{|E_i|-d_{ij}}}{1-q^{|E_i|}}\right].
$$
Each bracket separately is exact, including when $F_j$ contains an entire $E_i$.

## Why it works

**CHECKED.** Within one block, subtract the values at zero from increasing functions on disjoint slots. Their product and both functions vanish on the deleted atom of mass $e$. The covariance after conditioning is $-e\,\mathbb E f\,\mathbb E g/(1-e)^2$ for these shifted functions. Independent blocks preserve the sign by conditioning successively, since conditional means stay increasing on disjoint remaining slots (closure is CITED in the paper). Apply iteratively to hit indicators. For one miss, force the $F_j$ slots empty, then require the surviving parts of all old blocks to hit.

## Limits

**CHECKED.** With fair slots and old blocks $\{1,2\},\{2,3\}$, the conditional probability of hits in both singleton ends is $2/5>(3/5)^2$. Disjointness matters on each side. The fixed-edge-count tilt and the paper's asymptotic dichotomy were not checked.

## Tried on

- **Yang–Mills (2026-12-26), failed directly.** Even at independent Haar links, the plaquette inputs are not independent. In the centre model the six signs around a cube multiply to one. Test any proposed conditional representation first on that cube.
