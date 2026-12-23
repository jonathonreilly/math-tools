---
name: Induced matchings with a sparse correction set
does: Batches a bilinear diagonal sum so every cross term can be collected at a sparse set of indices.
use_when: The two factors attach different outer indices to one expensive inner variable.
kind: counting
field: Algebraic complexity
status: proved
checked: Reader checked the geometric separation, number of labels and correction bijection. No verification of the matrix multiplication time analysis.
source: Kept pairs and batches https://github.com/anthropics/crypto-notes/blob/a9d52cd52f439085d5bcb306a8c318cd258878e9/notes/000183-clique-counting-beats-matrix-product/tex/batches.tex#L5-L49 | Correction identity https://github.com/anthropics/crypto-notes/blob/a9d52cd52f439085d5bcb306a8c318cd258878e9/notes/000183-clique-counting-beats-matrix-product/tex/algorithm.tex#L21-L72
found: 2026-12-22
---

## Statement

PROVED · Fix rational \(0<\delta<1\), \(q=\lceil2^{4/\delta}\rceil,\ \kappa=\delta/2,\ \eta=\kappa^2/(2q^4\ln q)\). Use two copies of \(\{0,\ldots,q-1\}^m\), \(m\ge1,\ n=q^m\). There is \(S\) of at most \(2n^{2-\eta}\) pairs such that its complement partitions into \(O_\delta(n^{1+\delta})\) induced matchings. For bilinear \(B\) and entries \(A_{uv},D_{uv}\), compute
\[
T=\sum_M B\left(\sum_{(u,v)\in M}A_{uv},\sum_{(u,v)\in M}D_{uv}\right).
\]
The desired sum of matched terms over **all** pairs equals
\[
T-\sum_{(u,v)\in S}\left[\sum_{(a,b)\in I(u,v)} B(A_{ub},D_{av})-B(A_{uv},D_{uv})\right],
\]
where \(I(u,v)\) contains the pairs with \((u,b),(a,v)\) distinct in one batch. Each list has at most \(n\) entries.

## Why it works

CHECKED · Keep in \(S\) the pairs outside the open band of radius \(\kappa m/2\) about the mean \(m(q^2-1)/6\) of squared distance. CITED · Hoeffding gives the displayed size. Greedily color first endpoints so equal colors have Hamming distance at least \(\kappa m\), using at most \(2^m q^{\kappa m}\) colors. Label each remaining pair by sum, squared distance and color. There are at most \((2q-1)^m q^2m\,2^m q^{\kappa m}\) labels, of the claimed order since \(4\le q^{\delta/2}\).

Equal sums force distinct ends. The squared crossed distance is the common squared distance minus the squared distance between first ends by the parallelogram identity. It falls below the band. Every ordered cross term therefore has a unique address in the correction sum and \(b=a+v-u\) is forced. The subtracted diagonal inside brackets restores the missing terms.

## Limits

CHECKED · The identity alone need not be fast. In the note the residual list sum factors away from the expensive inner vertex. Without that factorization the correction can dominate. The exponent gain is very small. The advertised speed comparison is conditional on a matrix multiplication exponent greater than two.

## Tried on

- Yang–Mills (2026-12-22) · ARGUED, no direct use. A signed correction with few addresses can still carry large weight. A counting saving gives no uniform relative bound on pressure.
- Matrix multiplication exponent (2026-12-22) · ARGUED, stress test on arbitrary bilinear inputs. The clique-specific factorization does not follow for arbitrary inputs.
