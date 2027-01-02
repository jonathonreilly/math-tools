---
name: Paying for short permutation orbits in a second moment
does: Convert an ordered representation cap into an exact multiset correction using the gap in orbit sizes.
use_when: Repeated coordinates ruin a naive division of an ordered count by a factorial.
kind: counting
field: Additive number theory
status: proved
checked: CHECKED all four cases and the cancellation by hand. Later optimized thresholds not checked.
source: https://github.com/pxawtyy/math/blob/8cfa7f518609080d224b51427bc765d32bd3c69a/Erdos28/papers/paper9/paper9.pdf Theorem 10.1(i), pp. 30–31
found: 2026-12-28
---

## Statement

PROVED. For $A$ of size $k$ in a finite abelian group of size $m$, $h\ge3,\ M=h!$, let $r(n)$ count ordered $h$-tuples of sum $n$. Suppose $1\le r(n)<4M$ everywhere. For each multiset $U$ of $h$ elements of $A$, put $w_U=M/\prod_j m_j!$ using the element multiplicities. Then
\[
(r(n)-M)(r(n)-3M)\le\sum_{\sum U=n}(M-w_U)(3M-w_U),
\quad \sum_n r(n)^2\le 3M^2\left(\binom{k+h-1}h-m\right)+\sum_U w_U^2 .
\]

## Why it works

CHECKED. Normalize $M=1$ by scaling. The left quadratic is below 3. A short orbit has size $w\le1/2$ and costs at least $5/4$, or at least $33/16$ if $w\le1/4$. There is no size between $1/4$ and $1/2$. Three short orbits suffice, as do two unless both are halves. With two halves or no short orbit the total is 1, 2 or 3. With one short orbit the only tight possibilities are $w$ and $3+w$ by convexity, and $(2+w)w\le(1-w)(3-w)$ because $w\le1/2$. Sum and cancel linear terms using $\sum w_U=k^h$.

## Limits

CHECKED. At an empty fibre the left side is positive with zero budget. At four full orbits the same failure occurs. Both cutoffs matter.

## Tried on

- Yang–Mills (2026-12-28). ARGUED · No direct use. Multiplicities of flux sectors are not multinomial orbit sizes.
- Finite-group Ruzsa numbers (2026-12-28) · PROVED transfer of this moment bound to ordered counts.
