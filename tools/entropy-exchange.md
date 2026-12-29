---
name: Logarithmic instability from histograms with identical marginals
does: Separates bounded disjoint-additivity defect from uniform approximation by coordinate sums and gives the matching order for decorrelation.
use_when: An argument incurs a bounded cost for every cut regardless of how many coordinates cross it.
kind: counterexample
field: Arithmetic functions and stability theory
status: proved
checked: CHECKED by Codex — defect, marginal cancellation and exchange constants by hand
source: https://hexagonmath.org/2612.09717v1 §§2–4, block loss, lower bound and halving lemmas
found: 2026-12-28
---

## Statement

PROVED. On $n\ge1$ sites with values $0,1,\ldots,n$ (zero means absent) let $c_j$ be the fraction of all sites labeled $j>0$. Set
$$F=2\sum_{j\ge1}-c_j\log_2 c_j-\mathbf1_{\{\sum c_j>0\}},$$
with zero terms omitted. Then $|F(x+y)-F(x)-F(y)|\le1$ for disjoint supports, yet the distance in supremum norm from any sum of unary functions is at least $\log_2 n$.

Conversely on a finite product with distinguished zeros, if a real $G$ has disjoint defect at most $\epsilon$, then any law $P$ and the product $\bar P$ of its marginals satisfy
$$|\mathbb E_P G-\mathbb E_{\bar P} G|\le2\epsilon\lceil\log_2 n\rceil.$$

## Why it works

CHECKED. Merging frequencies $a,b$ loses $(a+b)H_2(a/(a+b))$ in entropy, with $H_2$ binary entropy. The total is in $[0,1]$ and the indicator centers twice that loss. Compare the uniform law on constant positive words with that on cyclic shifts of $(1,\ldots,n)$. Unary marginals agree while $F$ differs by $2\log_2 n$. To get infinite distance on positive integers use valuations in disjoint prime blocks of sizes $2^{4^k}$, $k\ge1$, with weights $2^{-k}$ and all positive exponents allowed. Only finitely many blocks contribute per input, and errors on a single block grow like $2^k$. The source also subtracts the additive singleton values.

For the upper bound exchange any subset between two independent copies. The four disjoint decompositions cancel the unary pieces and cost at most $4\epsilon$ together. Label sites by distinct binary strings. Swap on the next bit of the labels to split every currently independent prefix class at once. Both new copies have the next product-of-block-marginals law so expectations cost $2\epsilon$ per level.

## Limits

The same-marginal test does not give an approximant with specified singleton values. The source uses additional duality and thinning. A fixed small label alphabet limits the entropy example.

## Tried on

- Yang–Mills (2026-12-28). ARGUED — Failed as a uniform inference. A bounded gluing defect per cut need not yield a bounded error for replacing an interface by one-site terms as the number of sites grows. Test two boundary laws with equal local marginals first. The counterexample is outside Wilson theory.
