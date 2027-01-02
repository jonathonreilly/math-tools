---
name: Orthogonal frames from opposite modular eigenspaces
does: Construct a full equal-norm orthogonal frame inside a Construction A lattice from one skew matrix and four integers.
use_when: Two coordinate blocks of a self-dual code transform with opposite signs modulo three.
kind: construction
field: Lattice theory and coding theory
status: proved
checked: CHECKED by hand block multiplication, congruences and the two exceptional scalar representations.
source: https://arxiv.org/pdf/2612.36750v1 §4.3 pp. 14–16 equations (12)–(17)
found: 2026-12-29
---

## Statement

PROVED construction in dimension 64. CHECKED dimension-free algebra. Let $C$ be self-dual for the standard dot product over $\mathbb Z/6$ of length $2n$, with row generator matrix $G$. Put $L=\{x/\sqrt6:x\in\mathbb Z^{2n},\ x\bmod6\in C\}$. Suppose a signed permutation $P$ splits $PG^T=\binom UV$ into equal row blocks and an integral $n\times n$ matrix satisfies
$$W^T=-W,\quad WW^T=mI,\quad WU\equiv-U,\quad WV\equiv V\pmod3.$$
For integers $a,b,c,d$ with $a\equiv d,\ b\equiv c\pmod3$ and $a^2+mb^2+c^2+md^2=3p>0$, the rows of
$$F=\frac2{\sqrt6}\begin{pmatrix}aI+dW&cI-bW\\-cI-bW&aI-dW\end{pmatrix}P$$
lie in $L$ and have Gram matrix $2pI$.

## Why it works

CHECKED. Before the factor two the product with $G^T$ reduces to blocks $(a-d)U+(c-b)V$ and $(b-c)U+(a-d)V$ modulo three. Doubling gives zero modulo six. Self-duality yields membership. The blocks are commuting polynomials in $W$ and $W^2=-mI$, so the cross terms vanish and each diagonal block gives $3pI$ before normalization.

## Limits

PROVED application uses $m=23$ with a CITED representation theorem, switching to $m=17$ for $p=7,23$. CHECKED tuples $(0,1,-2,0)$ and $(0,2,-1,0)$ give 21 and 69 with the required residues. No replay of the large matrix search, extremality or nonisomorphism calculations. A frame alone does not certify minimum norm.

## Tried on

- Yang–Mills (2026-12-29) — ARGUED no use seen. Modular orthogonality supplies no Boltzmann weight estimate.
