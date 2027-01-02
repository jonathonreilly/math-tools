---
name: Tuning vertex counts by moving paired Gale points
does: Realize consecutive vertex counts for rational indecomposable polytopes with three more facets than dimension.
use_when: A coarse operation changes a face count in large steps and two opposite-color coincidences can be reserved.
kind: construction
field: Convex polytopes
status: proved
checked: I checked the open and closed block losses and the subset sum argument.
source: https://arxiv.org/pdf/2612.35863v1 §3, pp. 5–8, Lemmas 9–11 and Figure 2
found: 2026-12-26
---

## Statement

**PROVED.** For \(d\ge4\) set \(h=\lfloor d/2\rfloor\). Let \(C\) be the facet count of the cyclic \(d\)-polytope on \(d+3\) vertices. Equivalently \(C=\binom{h+3}{3}+\binom{h+2}{3}\) for even \(d\), \(C=2\binom{h+3}{3}\) for odd \(d\). Take \(b=h+1\) for even \(d\), \(h+2\) for odd \(d\), and \(N_t=C-th\). For \(2\le t\le b\), \(N_t\) is attained by a rational Minkowski-indecomposable \(d\)-polytope with \(d+3\) facets. For \(2\le t\le b-2\) so is each integer in \([N_{t+1},N_t]\). Indecomposable means all summands are points or homothetic copies.

## Why it works

**PROVED.** Make an affine Gale diagram on a line for the polar. Use \(b\) black–white pairs and a final black point in even dimension, \(b\) white–black pairs in odd dimension. Close \(t\) pairs by coinciding their points, keeping distinct pairs separate. Use rational coordinates. For realization lift black points \(x\) to \((1,x)\), white points to their negatives. Positively rescale the lifted rows to sum to zero, take a basis of the orthogonal complement including the all-ones column, and read the remaining columns as coordinates before translating the interior to zero and polarizing. The **CITED** Gale criteria apply since intact pairs on either side supply both colors, and two distinct closed pairs give independent antipodal directions, forcing indecomposability. Cofacets are opposite-color coincidences and strictly ordered alternating triples. Closing a pair replaces \(h+1\) triples by one coincidence.

**CHECKED.** Keep the first pair open and write the order as white, list \(L\), black, list \(R\), with a final black in even dimension. Start with all remaining pairs in \(R\). This starts at \(N_t\) for odd \(d\), \(N_t-1\) for even \(d\). Triples involving two or more nondistinguished pairs have total count independent of the split by color symmetry. Counting those with one such pair gives losses for moving it to \(L\) of \((1,2)\) for (open, closed) in even dimension and \((2,1)\) in odd dimension. Both kinds are available. Starting with a loss of one, adding weights at most two leaves no holes in subset sums. The total covers the required range.

## Limits

**ARGUED.** Do not identify a coincident pair with a single vertex. Keeping both labels is essential. The interval assertion needs two open blocks. This construction uses the one-dimensional affine diagram available for excess three.

## Tried on

- **ARGUED · Yang–Mills (2026-12-26).** No use seen. The counting invariant depends on one linear order.
