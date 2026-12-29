---
name: Detecting singularity by crowded coefficient orthants
does: Characterize singular fair Bernoulli convolutions by finite counts around one-sided algebraic targets at arbitrarily high crowding levels.
use_when: Counting near roots without their coefficient directions loses how many words have many neighbors.
kind: counting
field: Fractal measures
status: proved
checked: CHECKED by Codex — the entropy contradiction, incidence counts and quantifier order by hand
source: https://github.com/openai/math/blob/25d68c071b/preprints/Arithmetic-classification-and-non-Pisot-singularity-for-Bernoulli-convolutions-October-3-2026/paper.pdf §§2–3, Arithmetic criterion and opposite first-bit prefix counts
found: 2026-12-27
---

## Statement

PROVED. Let $1/2<\lambda<1$, and $X=\sum_{i\ge0}u_i\lambda^i$ for independent fair bits. For integers $n\ge1,d\ge2$ let $R$ consist of real algebraic units in $(1/2,1)$ of degree $dn$ whose minimal polynomial has coefficients in $\{-1,0,1\}$ and is irreducible modulo two. Normalize its constant term to $-1$. For $r\in R$, let $W(r)$ be the **distinct** first $n$ coefficient vectors in ascending order from $q\in R$ with $|q-r|\le4^{-n}$. For $u\in\{0,1\}^n$ let $O_u=\{w:(2u_i-1)w_i\ge0\ \forall i\}$.

The law of $X$ is singular iff there exists **one** $d$ such that for every positive integer $j$ and arbitrarily large $n$ some $r\in R$ satisfies
$$0<r-\lambda\le4^{-n},\qquad
\#\{u: |W(r)\cap O_u|\ge j(2r)^n\}\ge 2^n/d.$$
Equivalently use every sufficiently large $n$ for each $j$.

## Why it works

CHECKED. Write $s_u=\sum_{i<n}u_i\lambda^i$. For $w\in O_u$ as above, $u-w$ is a bit word. The derivative bound $(1-t)^{-2}$ and the discarded tail give $|s_u-s_{u-w}|\le B\lambda^n$ with $B$ independent of $j,n$. Enlarged bins of width $\lambda^n$ have bounded overlap, so the crowded words live in $O(\lambda^{-n}/j)$ bins. Including all tails gives length $O(1/j)$ carrying mass at least $1/d$. Pure type follows by uniqueness of the self-similar law and invariance of its normalized Lebesgue parts.

PROVED. The two first-bit submeasures have common mass $b>0$. Otherwise disjoint compact cores permit estimating bit $i$ from earlier bits and $\lfloor X/\lambda^n\rfloor$ with error at most $\eta$ except for a bounded suffix. Entropy gives $\log 2\le\log(1/\lambda)+h_2(\eta)$ in the limit, impossible for small $\eta$. Restrict normalized tails to $[a,L-a]$, $L=1/(1-\lambda)$, losing less than $b/8$. Cover a compact concentration set of length below $\epsilon$ by bins of width $a\lambda^n$. For large $n$ at most $2\epsilon/(a\lambda^n)$ bins are needed. Discard those with fewer than $Q(2\lambda)^n$ first-one prefixes, losing at most $2\epsilon Q/a$ common mass. Choose $\epsilon$ small after $Q$. Bounded overlap of prefix tail intervals with bins leaves a fixed fraction of first-zero words with that many neighbors within $(L-a)\lambda^n$. Apply [the signed-prefix completion](prefix-unit.md) to $u-v$ and take any resulting root as center. The fraction is independent of $Q$ and $(r/\lambda)^n\to1$ uniformly, so fix $d$ before taking $Q>2j$.

## Limits

This is an infinite criterion, with thresholds depending on $j$. The completion uses a CITED function-field bound. I did not independently verify the classification outside the displayed range.

## Tried on

- Yang–Mills (2026-12-27) · ARGUED · No use apparent. Independent expansions and a self-similar tail of known diameter drive both implications.
