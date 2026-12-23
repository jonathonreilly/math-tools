---
name: Cyclic shifts with bounded collateral nullity
does: Bound the kernel created by a simultaneous cyclic shift independently of the lengths of the shifted lists.
use_when: A large block array has constant diagonals and constant strict triangles within each block.
kind: algebraic
field: Finite-field combinatorics
status: proved
checked: Codex checked the boundary-column error and the polynomial argument in inseparable characteristic.
source: Hexagon 2612.05923v1 [§6.2, Lemma 6.2, (11), and §6.4](https://hexagonmath.org/pdf/2612.05923v1#page=15)
found: 2026-12-22
---

## Statement

PROVED, matrix step. Let $G$ be an $h\times h$ block matrix over a field, $h,b\ge1$, with $b\times b$ blocks. In each block the diagonal, strict upper triangle and strict lower triangle are separately constant, with values allowed to vary by block. Let $S e_i=e_{i+1}$ cyclically on $b$ coordinates, and $\Delta=\lambda\,\mathrm{diag}(S^a-I,\ldots,S^a-I)$ for a scalar $\lambda$ and integer $a>1$ prime to the characteristic (arbitrary in characteristic zero). Then
$$\dim\ker(I-G\Delta)\le(a+1)h^2.$$
The paper takes $a=2$ except in characteristic two, where $a=3$ works.

## Why it works

CHECKED. In block $B$ with values $d,u,l$, the first $b-1$ columns of $B(S-I)$ equal those of $(u-d)I+(d-l)S$. Multiplying by $p_a(S)=I+S+\cdots+S^{a-1}$ preserves the rank-one error. Across all blocks the error has rank at most $h^2$. The remaining polynomial matrix is $Q(z)=I_h-\lambda(C_0+zC_1)p_a(z)$, where $C_0,C_1$ collect the two coefficients. At a nontrivial $a$th root in a splitting field $Q$ is identity. Thus $\det Q$ is nonzero of degree $\le ah$. Apply the adjugate and use that the kernel dimension of $f(S)$ is $\deg\gcd(f,z^b-1)$ by divisibility in the cyclic quotient. This costs at most $ah$ in each of $h$ components, even if $z^b-1$ has repeated roots.

## Limits

The bound is useful only for a small number of long, simultaneously regular lists. Creating these lists and forcing a decrease for the targeted eigenspace are separate steps in §§5–6. I did not audit the full algorithm's running time.

## Tried on

- **Yang–Mills (2026-12-22)** ARGUED, no direct use. There is no corresponding exact three-value array for generic Wilson transports.
- **Thompson's permutation problem (2026-12-22)** The paper bounds the largest geometric multiplicity by $o(k)$ after row permutation for invertible matrices over a fixed finite field. The exact one-dimensional target needs tighter control than this constant loss.
