---
name: A second frame for preserving tree packings
does: Halve all cuts and retain many disjoint spanning trees by splitting one stacked frame.
use_when: Preserving a weighted Laplacian alone can destroy the required number of individual edges.
kind: construction
field: Spectral graph theory
status: proved
checked: CHECKED by Codex for projection onto the missing ranks, mixed blocks and conversion to cuts.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/The-strong-thin-tree-conjecture-September-23-2026/paper.pdf §§4–6, extraction, rank-preserving isotropy and two-sided splitting | https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/A-polynomial-time-construction-of-strong-thin-trees-September-23-2026/paper.pdf §§4–6, computable frame and certified halving
found: 2026-12-26
---

## Statement

**PROVED (parameterized step).** Let a finite loopless multigraph \(H\) on \(n\ge2\) vertices contain a specified union \(B\) of \(q\ge1\) edge-disjoint spanning trees. Distinguish all copies. On the zero-sum subspace write \(b_e\) for oriented incidence, \(L_H=\sum_H b_eb_e^T\). Suppose \(X\succ0,\ X\succeq L_H,\ 1_S^TX1_S\le C|\delta_H S|\) on all nontrivial cuts (center indicators first), and \(b_e^TX^{-1}b_e\le h\) on \(B\). For \(\rho>0\), set \(\epsilon=h+(1+\rho)/q,\ \tau=2\sqrt\epsilon+\epsilon\). If \(\tau<1/2\), some \(A\subset B\) has
\[
 |\delta_A S|\le(1/2+C\tau)|\delta_H S|,\qquad
 \text{at least }\lfloor(1/2-\tau)q/(1+\rho)\rfloor
 \text{ edge-disjoint spanning trees}.
\]
The companion uses a different, computable splitting error.

## Why it works

Set \(N=\sum_B e^{d_e} b_e b_e^T\). The function \(\log\det N-\sum_B d_e/q\) is bounded below by Cauchy–Binet restricted to the \(q\) bases and AM–GM. Adding \(\gamma\|d\|^2\) and sending \(\gamma\downarrow0\) gives a finite point with every original derivative at most \(\rho/q\) in magnitude. Thus \(z_e=e^{d_e/2}N^{-1/2}b_e\) have squared norms at most \((1+\rho)/q\), sum of outer products \(I\), and unchanged subset ranks.

Stack \(w_e=(X^{-1/2}b_e,z_e)\). The covariance \(\Sigma\preceq2I\) by \((a+b)^2\le2(a^2+b^2)\), including cross blocks. Send each vector independently to one of two orthogonal copies with equal probabilities. Pad the expected covariance to identity with deterministic pieces of squared norm at most \(\epsilon\). The Marcus–Spielman–Srivastava selection theorem (also proved in Appendix A) gives upper bound \((1+\sqrt\epsilon)^2I\). Subtract padding and use both copies to obtain error \(\pm\tau I\) around \(\Sigma/2\).

**CHECKED.** The first block gives \(L_A\preceq L_B/2+\tau X\). For a partition into \(d\) parts project the second onto the complement of the span of all internal \(z_e\). Its dimension is at least \(d-1\) since internal incidence rank is at most \(n-d\). Thus crossing edges must supply trace \((1/2-\tau)(d-1)\), at most \((1+\rho)/q\) each. The Nash–Williams–Tutte criterion gives the count.

## Limits

Obtaining \(X\) is separate. For \(r\) packed trees and sufficiently large \(r\), §4 obtains \(C=3,\ q=\lfloor(1-r^{-1/16})r\rfloor,\ h=4r^{-1/2}\) by a fixed point on nested packing partitions. The algorithmic companion uses \(h=r^{-1/4}\), loses \(O(r^{-1/16})\) of the packing and gets splitting error at most \(2^{20}r^{-1/8}\). I did not verify the entire geometric hierarchy or bit complexity.

## Tried on

- **ARGUED — Yang–Mills (2026-12-26), failed for direct unit edges.** A periodic four-dimensional nearest-neighbour graph on \(n>5\) vertices has \(4n\) edges, so \(q\le4\). Even with zero first-block cost this gives \(\tau>1/2\). Artificially splitting weights into parallel copies loses the interpretation as distinct constraints.
- **ARGUED — asymmetric traveling salesman problem, open as a route to sharper constants.** Test the cut and cost losses against a fractional tour before invoking directed augmentation. The absolute constants here are very large.
