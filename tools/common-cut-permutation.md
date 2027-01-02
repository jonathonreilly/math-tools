---
name: A common permutation from cutwise minimizers
does: Replace a different output set for each input cut by one coordinate permutation good on all cuts.
use_when: A submodular matching cost controls Hamming error but only the average of its separate optima is small.
kind: rigidity
field: Quantum information and Boolean analysis
status: proved
checked: Walsh repair and a sharper complementary-bias estimate by Codex (hand check)
source: https://hexagonmath.org/2612.09520v1 §8, one permutation for all cuts, Walsh and parity lemmas
found: 2026-12-29
---

## Statement

PROVED. On pairs of subsets of $[n]$ let $e\ge0$ vanish at $(\varnothing,\varnothing)$ and be submodular on the product lattice (meet and join taken in each coordinate). Write $d$ for symmetric-difference size. Assume for every $I,I',J,J'$
$$\begin{aligned}
\big||I|-|J|\big| &\le e(I,J),\\
|e(I,J')-e(I,J)|&\le d(J,J')\le e(I,J)+e(I,J'),\\
d(I,I')&\le e(I,J)+d(J,J')+e(I',J').
\end{aligned}$$
Set $\mu(I)=\min_J e(I,J)$ and $\eta$ its uniform average. Some permutation $\sigma$ satisfies $\sup_K e(K,\sigma(K))\le312\eta$. The source applies this to entropies of a normalized unitary Choi vector divided by the log of the common local dimension.

CHECKED improvement by hand. The same hypotheses give $572\eta/3$. With $e(I^c,J^c)=e(I,J)$ one gets $308\eta/3$.

## Why it works

Choose minimizers $m(I)$. Write $+$ for symmetric difference. Then $d(m(I)^c,m(I^c))\le\mu(I)+\mu(I^c)$, so $e(I^c,m(I)^c)\le\mu(I)+2\mu(I^c)$. Apply submodularity to form the two set differences and then their union. This bounds $e(I+J,m(I)+m(J))$ by $2(\mu(I)+\mu(I^c)+\mu(J)+\mu(J^c))$. Averaged at $J=I+K$ this costs $8\eta$ for every $K$. With complement symmetry the two differences together cost at most $2(\mu(I)+\mu(J))$, giving $4\eta$. Denote the multiplier by $a=8$ or $4$.

CHECKED. The mean additivity defect $E d(m(I+J),m(I)+m(J))$ for independent uniform inputs is at most $(a+1)\eta$. For a sign coordinate $f=(-1)^{m_\ell}$ its triple correlation is $\sum_S\widehat f(S)^3\le\max_S\widehat f(S)$ by Walsh orthogonality. The closest parity therefore has error at most that coordinate's defect probability. Assemble the parities as $L$. Averaging $L(K)=L(I)+L(I+K)$ against the two corrected minimizers yields $e(K,L(K))\le c=(3a+2)\eta$ uniformly.

CHECKED refinement. Take $K$ with independent inclusion probability $1/4$. Then $E(|L(K^c)|-|L(K)|)\ge n/2-2c$. Each parity on $j$ bits contributes zero for even $j$ and $2^{-j}$ for odd $j$. Every nonsingleton thus loses at least $3/8$ from $1/2$. At most $16c/3$ rows are nonsingletons, counting empty rows too. On the set of input coordinates absent from singleton rows, only those rows can respond. Its size is therefore at most $16c/3+c$. Match one output singleton per covered coordinate and complete to a permutation. The cost is at most $c+19c/3$.

## Limits

The full set of input cuts, including complements, matters. I did not verify the entire chain from Choi entropies to product-unitary approximation. The stronger constants are separate hand checks, with the final cost implications in Bounds.lean.

## Tried on

- Yang–Mills (2026-12-29), ARGUED, untested. Could align locally minimized interface cuts if a common normalized entropy cost meets all inequalities. First test the size discrepancy for a nonunitary transfer amplitude. A pure product input-output vector has zero entropy on unequal cuts, so purity alone fails.
