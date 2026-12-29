---
name: Positive detection by separately weighted nested marks
does: Turn a signed two-mark sum into a lower bound on the event of conflicting crossings.
use_when: Opposite endpoint chains alternate in sign and each boundary can see its own containment order.
kind: local-to-global
field: Planar probability
status: proved
checked: CHECKED by Codex by pairing consecutive terms and recomputing both color ratios. The full transfer identity and scaling limit were not independently verified.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/The-curve-scaling-limit-of-half-plane-double-dimers-September-23-2026/paper.pdf §3, marked loops and nesting (https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/The-curve-scaling-limit-of-half-plane-double-dimers-September-23-2026/build/sections/30-short-segment.tex#L219-L546)
found: 2026-12-28
---

## Statement

PROVED. Consider at most two finite chains. The signs $t_i=\pm1$ alternate down each, with opposite first signs across chains. Nonnegative $U_i,V_i$ each decrease by at least a factor two at every step. Then
$$X=-\tfrac14\sum_{i\ne j}U_iV_jt_it_j\ge0.$$
If positive weights are at least $q>0$ and some off-diagonal product is positive then $X\ge q^2/16$.

To produce these weights using only separate boundary data, allow at most $M\ge1$ eligible marks on each side in total. Within each side suppose every mark of an inner object is strictly spanned by some mark of its predecessor, with transitive strict spanning. Give a mark with $b$ eligible containers weight $(2M)^{-b}$. Sum by object on the left for $U$ and on the right for $V$. This works with $q=(2M)^{1-M}$.

## Why it works

CHECKED. Each inner mark costs at most $1/(2M)$ times a containing weight. Group same-chain pairs by their earlier member. Each tail starts with a plus and is at least half its first term by pairing. A nonzero same-chain product therefore contributes at least $q^2/8$ in its group. Cross-chain sums factor into two alternating sums of opposite signs, each of size at least half its first weight when nonzero.

PROVED application. For disjoint simple loops crossing a segment transversely, sign the hits by alternating rank on the full line. The sum on a loop is zero or a signed endpoint-indicator difference with a depth parity. Separators form the two chains. Mark a deep arch on either side of the line. For distinct marked loops a prescribed sink on each fixes two binary colors, giving the signed product $-t_it_j/4$. For one loop, one sink on each of its mark-to-mark arcs fixes one color, giving $uv/2$ for arc indices oriented the same way between marks. Since $|u-v|\le1$ and both are integers, this is nonnegative and at least $1/2$ when both indices are nonzero. Thus a disagreeing nonzero arc or two distinct detected loops force a total of at least $q^2/16$ on the cutoff event. The weights factor by side before taking expectations.

## Limits

Take the mesh limit and shrink the tested intervals at fixed $M$ before removing the cutoff. The probability loss $16(2M)^{2M-2}$ is severe. Three unrelated outer signs need not give positivity.

## Tried on

- Yang–Mills (2026-12-28) · ARGUED · no direct use. Projecting four-dimensional flux paths to a plane allows intersections and destroys the two chains.
- Conformal loop limits for interacting dimers (2026-12-28) · ARGUED · open. First test whether conditioning on the uncolored loops still gives the two required color ratios.
