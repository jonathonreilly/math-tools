---
name: Selecting shared intermediate scales by coloring projection energies
does: Use one ordered subsequence to stabilize every needed projection across the gaps between earlier labels and later pivots.
use_when: The test used at a pivot depends on earlier choices and must work at a finer scale determined by a different pivot.
kind: multiscale
field: Ergodic theory and additive combinatorics
status: proved
checked: Codex checked the order of the indices, the simultaneous coloring and the orthogonal square loss.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Monochromatic-finite-sums-and-products-in-the-positive-integers-September-23-2026/paper.pdf (§5, Ramsey selection of gap energies) https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Monochromatic-finite-sums-and-products-in-the-positive-integers-September-23-2026/build/sections/05_prediction.tex#L378-L433
found: 2026-12-28
---

## Statement

PROVED in the paper's model spaces. CHECKED Hilbert space version. Fix positive integers \(n,r\), a finite label set \(C\), and \(0<\epsilon<1\). For each \(i\in[N]\), let \(P_{i,l}\) for \(1\le l<i\) be orthogonal projections on a Hilbert space depending only on \(i\), with nested ranges decreasing in \(l\). For every \(T\subseteq[i-1]\), \(|T|\le r\), and \(a\in C\), specify \(F_{T,i,a}\) in its unit ball.

For \(N\) large enough in just these parameters, choose \(k_1<j_1<\cdots<k_n<j_n\). For \(i=j_u,\ T\subseteq\{j_1,\ldots,j_{u-1}\},\ |T|\le r\), let \(\max\varnothing=0\). If \(S\in\operatorname{ran}P_{i,k_u}\) approximates \(P_{i,k_u}F_{T,i,a}\) to error \(\epsilon\), then **the same** \(S\) satisfies
\[
 \|P_{i,k_v}(F_{T,i,a}-S)\|\le\sqrt2\,\epsilon
 \quad \text{for all } v\le u\text{ with }\max T<k_v .
\]

## Why it works

For each arity \(t+2\), \(0\le t\le\min(r,n-1)\), color the increasing tuples \((T,l,i)\) by the vector of integer parts of \(\epsilon^{-2}\|P_{i,l}F_{T,i,a}\|^2\) over labels. There are at most \((1+\lfloor\epsilon^{-2}\rfloor)^{|C|}\) colors per arity. CITED finite Ramsey, applied successively, gives a common set of size \(2n\) homogeneous separately at each arity. Alternate the spare and principal indices.

CHECKED. Both \((T,k_v,i)\) and \((T,k_u,i)\) are increasing tuples of the same color. The energy difference is the squared norm of the projection difference, at most \(\epsilon^2\). The approximation error lies in the coarse range, perpendicular to this difference. Adding squares improves the paper's triangle bound \(2\epsilon\). For \([0,1]\)-valued \(F\) and a coarse model class closed under clipping, clipping an approximant cannot increase its distance to the projection. Subtract the common squared orthogonal error from the two distances to \(F\).

## Limits

The proof provides no practical size of \(N\). Choose the requested accuracy before paying the complexity of the individual approximants. If the vectors themselves vary with \(l\), equal energies need not imply close projections. The ordering excludes tails crossing the shared spare index. The paper separately uses inverse results to turn a small projection into a small cube test.

## Tried on

- Yang–Mills (2026-12-28) — ARGUED, open only as a scale selection step. Test nested conditional expectations of a fixed normalized family of slab observations on each mesh. Reject if the number of labels must grow with the cutoff or if the selected scales cannot fit inside a common physical box. Energy stability alone gives no smallness of the retained part.
- Infinite monochromatic sums and products (2026-12-28) — ARGUED, test whether homogeneity can survive increasing tail length with one compatible model. The finite bound depends on the target length and label count.
