---
name: XOR bounds from a filtered multiplication operator
does: Convert leading ranks of local Boolean functions into multiplicative correlation bounds against global low-degree tests.
use_when: The leading action survives every low-degree perturbation, including across blocks.
kind: bound
field: Boolean analysis
status: proved
checked: I checked the contractible-pair decomposition, rescaling and pair recurrence.
source: https://arxiv.org/pdf/2612.35847v1 Theorem 2.3, pp. 24–26 and Lemmas 3.5, 3.8 on pp. 30–31
found: 2026-12-26
---

## Statement

**PROVED.** For each disjoint block of \(m_i\) fair independent bits take the algebra of all functions to \(\mathbb F_2\), dimension \(L_i=2^{m_i}\), with a rationally weighted basis. Require multiplication by each coordinate to raise weight by at most 1. Suppose multiplication by \(f_i\) raises weight by at most \(D_i>d\ge0\), with rank \(r_i\) for the matrix retaining precisely jumps of \(D_i\). For every binary polynomial \(P\) of total degree at most \(d\) on all blocks,
\[
 |\mathbb E(-1)^{P+\sum_i f_i}|\le\prod_i(1-2r_i/L_i).
\]

## Why it works

**CHECKED.** Multiplication is idempotent, so the term of shift \(2D_i\) in its square vanishes. Thus the leading operator \(T_i\) squares to zero. Rescale weights by \(\min_j D_j/D_i\) and add them across blocks. The leading operator is the tensor sum of the \(T_i\). Each splits into two-term chains and \(L_i-2r_i\) singleton dimensions. A tensor containing a chain is contractible by reversing that chain's arrow, since cross terms cancel in characteristic two. Thus the dimension minus twice the rank multiplies. Adding \(P\) or \(P+1\) leaves this symbol unchanged. Its rank is a lower bound on the original rank by taking leading independent outputs. Point indicators show those two actual ranks count the two fibers.

**PROVED · computable example.** With ordinary degree, the graded algebra has \(x_j^2=0\). For the elementary symmetric function of degree \(D\), let \(a_D(m)=1-2r/2^m\). Then
\(a_{2D}(m)=\mathbb E a_D(K)\), \(K\sim\mathrm{Bin}(\lfloor m/2\rfloor,1/2)\), \(a_1(m)=1_{m=0}\).
Add the sum of later variables to each member of a pair. The mixed terms cancel since \(e_1 e_{2D-2}=e_{2D-1}\) on those later variables. This reduces degree \(2D\) to degree \(D\) in pair products. Half the dimensions of each pair are active and half killed. For dyadic \(D\) this is the survival probability for a fair walk started at zero, killed on hitting \(\pm D\) through time \(m\), by grouping steps in pairs.

## Limits

**ARGUED.** Uniform input is used to turn rank into mass. Replacing it by a Gibbs law needs new estimates. The existing library's odd-digit phase interpolation addresses a different, real-frequency test.

## Tried on

- **ARGUED · Yang–Mills (2026-12-26), direct route failed.** Conditioning on link classes modulo the center leaves signs with plaquette interactions. A biased one-bit law already breaks the rank-to-mass conversion.
- **ARGUED · Explicit correlation bounds against low-degree polynomials (2026-12-26).** Search for nonsymmetric blocks of near-half leading rank. The symmetric obstruction in §5 caps what repeating symmetric blocks can do.
