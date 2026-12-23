---
name: Weighted exchange certificates for tensor covers
does: Convert domination by a finite menu at all spectral points into exact covers of powers with subexponentially many terms.
use_when: The best comparison tensor varies with the multiplicative invariant.
kind: construction
field: Algebraic complexity
status: proved
checked: Codex checked promotion of certificates, the strict separation step and the terminating exchange count.
source: https://github.com/anthropics/formal-math/blob/main/vp-vnp/paper.pdf pp. 20–21, Theorem A.6
found: 2026-12-22
---

## Statement

**PROVED.** Fix a field and finite party set. A cover is a sum of local linear images of the listed tensors. Products are tensor products grouped by party. For a nonzero $C$ and finite list $A_1,\ldots,A_r$ with at least one nonzero member, assume
$\varphi(C)\le\max_i\varphi(A_i)$ for every nonnegative, normalized, multiplicative functional subadditive on all covers. Then for every $\epsilon>0$ and all sufficiently large $N$, $C^N$ is covered by at most $2^{\epsilon N}$ tensors, each a product of exactly $N$ members of the list.

## Why it works

**CHECKED.** Set $\eta=2^{-\epsilon/2}$. For tensor $t$ consider covers of $tC^k$ by terms $C^{k-|v|}\prod_i A_i^{v_i}$ with $v\in\mathbb N^r$, $|v|=\sum_i v_i\le k$. Minimize total weight $\sum_{\rm terms}\eta^{|v|}$ by infimum over all levels and covers. This cost $p$ is finite by a rank-one expansion at level zero. Certificates multiply, and can be brought to a common level by appending $C$ without changing the weight. Thus the cost is submultiplicative and subadditive on covers. Also $p(1)\le1$ and $p(t A_i)\le\eta p(t C)$ by appending $A_i$ and raising the level by one.

If $p(1)=1$, the [multiplicative minorant](spectral-minorant.md) preserving those comparisons has $\max_i\varphi(A_i)\le\eta\varphi(C)<\varphi(C)$ since a nonzero tensor restricts to the unit. Hence a finite certificate for one has weight strictly below one. Each term in it replaces at least one $C$. Apply that exchange to any $k$ remaining copies in a term of $C^N$ until fewer than $k$ remain in every term. Total weight stays at most one, and each final term weighs at least $\eta^N$. Cover each leftover $C$ with a fixed number $d$ of one nonzero menu item using rank-one restrictions. The final count is at most $d^k\eta^{-N}\le2^{\epsilon N}$ for large $N$.

## Limits

The spectral tests include nonadditive functionals. Checking only familiar flattenings is insufficient. Neither $k$ nor the threshold in $N$ is effective in this argument. The positions of the chosen menu entries may vary across terms.

## Tried on

- Yang–Mills (2026-12-22) — **ARGUED, no direct use seen.** The weights control the number of summands, with no bound on the norms of the maps realizing them. A single unbounded rescaling defeats a transfer to partition functions.
- Asymptotic tensor conversion (2026-12-22) — **ARGUED, untested.** Search for a finite menu of outputs that wins jointly on all spectral points. A single missing functional invalidates the hypothesis.
