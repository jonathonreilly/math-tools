---
name: Closing two pairings with one random matching
does: Estimate the joint probability of a single cycle in two superpositions using only the common-edge count.
use_when: Two connectivity constraints use the same random cell and the other paths induce fixed pairings.
kind: comparison
field: Hamiltonian decomposition
status: proved
checked: CHECKED by Codex by recounting the partner recursion, common-edge factors and drift.
source: https://doi.org/10.5281/zenodo.25650712 Thm 8.1 and §§8–9, pp. 15–18
found: 2026-12-26
---

## Statement

**PROVED.** Let $M_1,M_2$ be perfect matchings on $2k$ labeled points and $G$ an independent uniform perfect matching. Say $G$ closes $M$ if the multigraph $G\cup M$ is one cycle. With $p_k=\prod_{i=2}^k(2i-2)/(2i-1)$, $c=|M_1\cap M_2|\le k/2$,
$$
\left|\frac{\Pr(G\text{ closes both})}{p_k^2}-1\right|\le C(1+c)/k
$$
for an absolute $C$. There is no restriction on the number of longer alternating cycles.

## Why it works

**CHECKED.** Let $R_k$ be the ratio indexed by the half-length partition of $M_1\cup M_2$. Reveal the partner of a vertex and splice its two deleted endpoints out of each matching. For $k>1$ sum $R_{k-1}$ over allowed partners and multiply by $(2k-1)/(2k-2)^2$. A shared edge gives $2k-2$ options with the same smaller partition, hence factor $1+1/(2k-2)$. Otherwise the total weight is $1-1/(2k-2)^2$.

**PROVED.** Couple this recursion before and after merging two parts of sizes at least two. Pair the outcomes that already merge them with shortenings of the combined part. The number of remaining unit differences is at most $2k-7$ against normalization at most $1/(2k-3)$, enough for an $O(1/k)$ perturbation per merge after handling the few new singleton parts (Lemma 8.2). Avoid paying this for linearly many merges. Always choose the smallest part and run down to $\lfloor k/4\rfloor$.

**CHECKED.** With $\ell$ parts, the chosen size $a\le k/\ell$ gives merge probability at least $1-1/\ell$ and split probability at most $1/(2\ell)$ when $a\ge2$. Singletons simply disappear. Thus $8^\ell$ has negative drift for large $\ell$, leaving bounded moments. Only two possible partners can create singletons in a step, so their expected cost is small. Averaging over a uniform second matching fixes the common main term to one.

## Limits

The error need not vanish for extensive overlap. For identical pairings the ratio is $1/p_k$. I did not recheck every exceptional split in Lemma 8.2 or the later conditioning over all cells.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED, no direct use. Loop contractions would need uniform positive random pairings. Check the four-leg singlet Gram matrix first. Different contractions already have a nonzero overlap and are not a uniform independent matching.
- Perfect one-factorization problem (2026-12-26) · ARGUED, open. Test sequential constraints shared by three pairings before extrapolating pairwise estimates.
