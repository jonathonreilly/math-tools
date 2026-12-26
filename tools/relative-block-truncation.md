---
name: Relative mean-square truncation by block degree
does: Keep a polynomial approximation within a length budget while accumulating only a summable relative error.
use_when: A product has independent blocks and high degrees become cheaper on later blocks.
kind: bound
field: Probabilistic number theory
status: proved
checked: CHECKED by Codex by expanding error subsets, summing degrees and testing dependent factors. The transfer to integer averages was not replayed.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/The-mean-analytic-rank-of-quadratic-twists-of-elliptic-curves-October-6-2026/paper.pdf (§5, relative mean-square truncation and block lengths https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/The-mean-analytic-rank-of-quadratic-twists-of-elliptic-curves-October-6-2026/build/sections/model.tex#L115-L198) https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/The-mean-analytic-rank-of-quadratic-twists-of-elliptic-curves-October-6-2026/build/sections/model.tex#L478-L561
found: 2026-12-26
---

## Statement

**PROVED** Abstract form of the block estimate. Let finitely many independent blocks carry random polynomials \(K_i(z)\) and weights \(L_i\), with coefficients after multiplication by \(L_i\) in \(L^2\). Within a block dependence is allowed. Suppose
\[
 \|K_i(1)L_i\|_2\ge c_i>0,\qquad
 \sup_{|z|=2}\|K_i(z)L_i\|_2\le C_i.
\]
For integers \(m_i\ge0\) put \(T_i=\sum_{h=0}^{m_i}[z^h]K_i(z)\), \(A_i=K_i(1)L_i,\ B_i=T_i L_i,\ \epsilon_i=(C_i/c_i)2^{-m_i}\). Then
\[
 \|\prod B_i-\prod A_i\|_2\le
 (\prod(1+\epsilon_i)-1)\|\prod A_i\|_2
 \le(e^{\sum\epsilon_i}-1)\|\prod A_i\|_2 .
\]
An independent square-integrable residual factor can multiply both products.

## Why it works

Use the Hilbert-space Cauchy formula to bound each omitted coefficient by \(C_i2^{-h}\). **CHECKED** Expand the product of \(A_i+(B_i-A_i)\). Each nonempty error subset costs the product of its relative errors by independence, giving the stated factor exactly as an upper bound.

For \(i\ge0\), if degree \(h\) costs at most \(h2^{-i}\log Y\) in log length, choose \(m_i=\lceil a+i\rceil,\ a\ge0,\ Y\ge1\). The total cost is at most \((2a+4)\log Y\) and \(\sum 2^{-m_i}\le2^{1-a}\). In the source \(a=k^{1/4}+j\), with prime cutoff \(Y=X^{4^{-j}/\sqrt k}\). Later pieces can use shorter multipliers even as the degree increases.

## Limits

A fixed relative error per block can blow up with block count. Independence of separate inputs under the underlying law need not survive a common tilt. **CHECKED** With a shared Bernoulli event of probability \(p\), two errors \(1_E\) each cost \(\sqrt p\) while their product costs \(\sqrt p\), exceeding the predicted \(p\). Indeed taking \(A_i=1,\ B_i=1+1_E\) gives total cost \(3\sqrt p>2\sqrt p+p\).

## Tried on

- **ARGUED** Yang–Mills (2026-12-26), worth testing conditional on a separating set of links. Keep the normalization inside the squared path law. Test whether cheap high degrees and summable discarded mass survive at weak coupling. **CHECKED** An [adapted variant and one-link degree bound](../work/openai/b34/yang-mills.md#3-relative-truncation-across-a-slab) show that uniform relative approximation of a single strongly tilted factor already needs degree linear in the tilt. The [unitary product extension](damped-unitaries.md) instead counts distinct coordinates.
- **ARGUED** Moments of the Riemann zeta function, open for general orders. Test the required polynomial length against the off-diagonal mean-square range before multiplying prime blocks.
