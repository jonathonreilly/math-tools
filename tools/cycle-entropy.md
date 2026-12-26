---
name: A cycle fugacity in the row exposure bound
does: Control permutation entropy and the expected number of cycles in a single inequality.
use_when: Completing a partially exposed permutation carries an extra cost for each closed component.
kind: counting
field: Probabilistic combinatorics
status: proved
checked: Uniform free rank and weighted one-step bound (Codex, by hand)
source: https://hexagonmath.org/2612.08276v1 §2 Lemma 2.3 pp. 7–8
found: 2026-12-26
---

## Statement

PROVED. For any law of a permutation $\phi$ of $N$ letters supported by a board allowing exactly $h\ge1$ entries per row, and $u\ge1$, writing $Z$ for the cycle count including fixed points,
$$H(\phi)+(\log u)\mathbb E Z\le\frac Nh\sum_{k=1}^h\log(k-1+u).$$
CHECKED extension. For unequal positive row sizes $h_i$ use the sum of the row averages $h_i^{-1}\sum_{k=1}^{h_i}\log(k-1+u)$.

## Why it works

Expose rows in independent uniform order. The current row ends an open directed path, possibly a singleton. Only its initial vertex can close a cycle. Weight that option by $u$ and every other free allowed option by one. The one-step log-sum inequality pays the entropy plus expected closing charge with at most $\log(K-1+u)$ for $K$ available columns. Each cycle closes once. For fixed permutation and row $i$, its rank among the preimages of its allowed columns is uniform, hence so is $K$ on $1,\ldots,h_i$. Sum by the entropy chain rule.

## Limits

Requires injectivity and a nonnegative closure bonus. For $u<1$ absence of the closing option invalidates this price. I did not verify the paper's complete lower count.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED. Untested. A strand representation with a positive loop dimension factor could use the bound. Check one four-valent Haar integral first. A signed pairing expansion or more than one possible closure breaks the argument.
