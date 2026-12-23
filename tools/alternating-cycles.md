---
name: Exponential moments of compatible alternating cycles
does: Bound the size of the intersection of two random matching spans by counting only disjoint compatible cycles.
use_when: Two independent random families each have disjoint two-coordinate supports, and weighting every matching separately wastes a factorial.
kind: counting
field: Random graphs and linear algebra
status: proved
checked: CHECKED by Codex by counting ordered embedded cycles with falling factorials, including double edges.
source: https://github.com/anthropics/crypto-notes/blob/a9d52cd52f439085d5bcb306a8c318cd258878e9/notes/000026-ekex-from-code-equivalence/tex/correctness.tex#L162-L174 one step of the elimination, Step 3, case without pivot paths
found: 2026-12-22
---

## Statement

**PROVED** in 000026 in the cycle-only case with compatibility probability \(1/2\). **CHECKED** general form. Let two independent uniform partial matchings of sizes \(x,y\) on \(n\ge2\) labeled vertices have distinct colors. Parallel edges of opposite colors are allowed. In each color form the span over a field of one vector per edge supported on its two endpoints, both entries nonzero. A cycle is compatible if the product of oriented ratios of endpoint values along it equals 1. Given the matchings, assume the probability that any specified \(k\) distinct cycles are all compatible is at most \(\theta^k\), \(0\le\theta\le1\). For \(Z\) the dimension of the intersection and \(t\ge1\), if \(a=((x+y)/(n-1))^2<1\), then
\[
 E t^Z\le (1-a)^{-\theta(t-1)/2}.
\]

## Why it works

A common vector vanishes at unmatched endpoints, hence on path components by propagation. On a cycle one entry determines all others, and closing the cycle either forces zero or leaves one dimension. Different components have disjoint coordinates. For ordered disjoint cycles of lengths \(2s_i\), \(s_i\ge1,\ s=\sum_i s_i\le\min(x,y)\), the expected count before compatibility is
\[
 \prod_i\frac1{2s_i}\prod_{j=0}^{s-1}
 \frac{4(x-j)(y-j)}{(n-2j)(n-2j-1)} .
\]
**CHECKED.** Label the vertices in order, starting with a prescribed color, and divide by \(2s_i\) choices of start per cycle. A matching of size \(x\) contains the prescribed \(s\) edges with probability \(2^s(x)_s/(n)_{2s}\), using falling factorials. Multiply the two probabilities. The factor at \(j\) is at most \(a\) by arithmetic-geometric mean and \((x+y-2j)/(n-1-2j)\le(x+y)/(n-1)\). Expand \(t^Z=(1+(t-1))^Z\), divide ordered tuples by \(k!\), and sum the exponential series using \(\sum_{s\ge1}a^s/(2s)=-\log(1-a)/2\).

## Limits

Free endpoint variables can make paths contribute, which the source handles separately. A common random multiplier shared across cycles can invalidate the compatibility assumption. Near saturation \(a=1\) the bound diverges. Geometric decay in cycle length on a fixed lattice needs a separate proof.

## Tried on

- **Yang–Mills (2026-12-22) · ARGUED, exploratory.** Test two replicas of a pairing expansion. A closed component could carry the trace of an ordered product. First check a single four-valent Haar integral for signs and whether conditional pairings are uniform enough to justify the cycle count. Arbitrary lattice pairings have neither the uniform matching law nor independent cycle marks here.
- **Random loop models · ARGUED.** A template for bounding loop fugacity before taking a thermodynamic limit, if one can replace the uniform embedding count by a geometric one.
