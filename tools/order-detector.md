---
name: Two-triangle interpolation for order matrices
does: Detect every total order at full rank while killing row, column and diagonal errors.
use_when: You can pay one unit per off-diagonal entry and the order can change at each site.
kind: algebraic
field: Topological graph theory
status: proved
checked: CHECKED by Codex by deriving minimum support and verifying both recursive degree drops.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/The-crossing-number-of-complete-graphs-September-23-2026/paper.pdf §3, even case | https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/The-crossing-number-of-complete-bipartite-graphs-September-23-2026/paper.pdf §4, odd case
found: 2026-12-26
---

## Statement

**PROVED.** Fix distinct real \(x_1,\ldots,x_n\), \(F(t)=\prod_i(t-x_i)\). Write \(P_{a,b}\) for polynomials in \(u,v\) of separate degrees at most \(a,b\). Use these two spaces \(A,B\), of common dimension \(d\).

| Nodes | \(A\) | \(B\) | \(d\) |
|---|---|---|---|
| \(2s+1,\ s\ge1\) | \(P_{s-1,s-1}\) | \(P_{s-1,s-1}\) | \(s^2\) |
| \(2s,\ s\ge2\) | \(P_{s-1,s-2}\) | \(P_{s-2,s-1}\) | \(s(s-1)\) |

Send a real matrix \(H\) to the bilinear form
\[
 (f,g)\mapsto\sum_{p,q} H_{pq}
 \frac{(x_p-x_q) f(x_p,x_q)g(x_p,x_q)}{F'(x_p)F'(x_q)} .
\]
It kills every \(r_p+c_q+\delta_{pq}d_p\), gives rank one per off-diagonal unit and has rank \(d\) on **every** order matrix with entries \(+1/2\) for \(p\prec q\), \(-1/2\) for \(q\prec p\), zero on the diagonal.

## Why it works

In either variable the numerator has degree at most \(n-2\), so extracting the top Lagrange coefficient kills row and column errors. Label in the given order. Subtract \(1/2\) everywhere and add one on rows \(p>k=\lceil n/2\rceil\). Off the diagonal only \(q<p\le k\) and \(k<p<q\) survive with opposite signs. Each space evaluates bijectively on their union. The form is now diagonal between evaluation bases with all weights nonzero.

**CHECKED.** For odd \(n\), a vanishing polynomial factors first by \(u-x_{s+1}\) from the \(s\)-point row, then by \(v-x_1\) from the remaining \(s-1\) points of that column. Swap variables and the two blocks to recur. For even \(n\) peel rows \(s,s+1\) for \(A\), columns \(1,2s\) for \(B\), interchanging degree rectangles at size \(2s-2\). The bases are one point for odd \(n=3\) and two points distinct in both coordinates for even \(n=4\). As a check on optimality, every representative modulo the errors has at least \(d\) off-diagonal nonzeros by rank subadditivity. The two triangles attain exactly \(d\).

## Limits

A different sign tournament need not admit this elimination. No conditioning bound follows when nodes coalesce. No check of the geometric upper constructions is needed here.

## Tried on

- **ARGUED — Yang–Mills (2026-12-26), no direct use.** Cyclic order at a lattice site in four dimensions is not intrinsic. Even an imposed ordering would detect exact support without giving a lower bound on the associated energy.
