---
name: A degree-independent numerator in a CM tower
does: Turn an arbitrary tuple of S-integers into one nonzero polynomial value with large numerator away from S.
use_when: The degree is unbounded and conjugates can approach complex roots of unity.
kind: algebraic
field: Diophantine geometry
status: proved
checked: Codex by hand, the local inequalities and an explicit multiplier
source: https://hexagonmath.org/2612.08132v1 §2 first lemma on numerator mass and proof of the transfer theorem
found: 2026-12-26
---

## Statement

PROVED. Fix finite rational primes $S$, a prime $\ell$ dividing no ramification index over $S$ in the finite CM field $F$, $P=\prod_{p\in S}p$, and an integer $q>3$ coprime to $P$. Use product-formula absolute values extending those of $\mathbb Q$, with weights $n_v=[F_v:\mathbb Q_v]/[F:\mathbb Q]$. For nonzero $S$-integers put $\mu_S(a)=-\sum_{v\nmid S,\ v\text{ finite}} n_v\log|a|_v$. Write $h$ for absolute logarithmic height. Given $m$ entries $z_i\in\mathcal O_F[1/P]$, put
$$
 M=q^b\prod_i(1+(qP z_i^\ell)^{10}),\qquad b\log q>4+m(6\log(qP)+\log2)
$$
with integral $b$. Then $M\ne0$ and $\mu_S(M)>4(1+\sum_i h(z_i))$, uniformly in the layer.

## Why it works

CHECKED. Write $x=qPz^\ell$. Reduction at a prime of $q$ excludes $x\bar x=1$ and $x^{10}=-1$. Above $S$, a nonzero $x$ has order $e_v+\ell v(z)\ne0$. Thus the local logarithm of $1+x^{10}$ is exactly $10\log^+|x|$. At infinity the lower bound is $|x\bar x-1|\max(1,|x|)^8$ by factoring the difference of fifth powers of $|x|^2$ and 1. Negative logs of the first factor cost at most $2h(x)+\log2$ in total. The product formula gives $6h(x)-\log2$ per entry, and $h(x)\ge\ell h(z)-\log(qP)$.

## Limits

CM conjugation has to work at every embedding simultaneously. The identity works in a totally real field. No local Pell splitting condition enters this lemma. I did not verify the earlier witness source or resultant transfer in full.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED. No use seen. The lower bound relies on the product formula for one algebraic value across all places.
- Hilbert’s tenth problem over infinite algebraic extensions (2026-12-26) · ARGUED. Use the mass to force equality of small digits modulo a large numerator. It does not give the same control over arbitrary rational denominators.
