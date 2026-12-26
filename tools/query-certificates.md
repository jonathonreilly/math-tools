---
name: Logarithmic budget for adaptive positive certificates
does: Bound the expected number of disjoint certificates discovered online by the log of the inverse failure probability.
use_when: An increasing event can be certified repeatedly using only fresh positive answers.
kind: concentration
field: Matroid prophet inequalities
status: proved
checked: CHECKED by Codex by a one-step conditional calculation and a rare-event sharpness test
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/One-Sample-Suffices-for-Matroid-Prophet-Inequalities-against-an-Almighty-Adversary-September-23-2026/final.pdf §4, disjoint-query certificates and exit mass
found: 2026-12-22
---

## Statement

PROVED · Let $A$ be increasing on finitely many independent Bernoulli bits, with $\delta=\Pr(A^c)>0$. A procedure using the transcript and independent randomness queries each bit at most once and groups queries into a bounded number of consecutive batches, with adaptive boundaries and stopping allowed. Count a batch only if its positive answers alone force $A$, even with every other bit zero. Then
$$
 \mathbb E N_{\rm counted}\le-\log\delta .
$$

## Why it works

CHECKED · For remaining coordinates $V$, write $p(V)$ for failure with all others zero, $p_I(V)$ with this batch's positives $I$ restored. Track $Z=p_I(V)/p(V)\in[0,1]$. On removing the next predictable bit, $V'=V\setminus\{e\}$, averaging its two answers gives
$$
 \mathbb E[Z-Z'\mid\mathrm{past}]
 = Z(1-p(V)/p(V'))\le\log p(V')-\log p(V).
$$
A success takes the ratio from one to zero. Reset only the numerator history between batches. The denominators telescope even though the algorithm chooses queries adaptively.

PROVED · In a reverse exploration with predictable exit hazards in a band $[p,2p)$, if each survival certifies the same band-entry event of failure probability at least $p$ on fresh queries, the expected number of steps in that band is at most $1+\log(1/p)$ for a single visit ending by exit or departure. Consequently its exit probability is at most $2p(1+\log(1/p))$.

## Limits

CHECKED · For the OR of $n$ bits of bias $q$ queried singly, the ratio of expected successes to the bound is $q/[-\log(1-q)]\to1$. Counting one already queried bit twice would break the bound. I did not replay the entire matroid guard construction.

## Tried on

- Yang–Mills (2026-12-22), ARGUED · Open for a switch after integrating internal gauge frames. On independent conditional bits seek $\mathbb E e^{-m}\le1/1501$ for the conditional expected number $m$ of fresh certificates. First try two intersecting cuts. Reject reuse of any pin or a failure of either projection bound. CHECKED by hand · [The area test](../work/openai/b14/wilson-tests.md) rules out bare-link permutations, even allowing a limited number of freely changed links.
- Critical percolation, ARGUED · Test exploration counts for disjoint crossings. The online restriction matters if witnesses are chosen only after the configuration is seen.
