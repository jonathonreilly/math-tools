---
name: A coupled height bound for interlacing paths
does: Keep two six-vertex surfaces within their initial ordered gap through every heat-bath step.
use_when: A boundary change inserts a path and one needs a simultaneous upper and lower comparison.
kind: comparison
field: Statistical mechanics
status: proved
checked: CHECKED by scan author by enumerating the four local odds tables in Lean and deriving the extension by clipping.
source: https://arxiv.org/pdf/2612.40485v1 §2.2 (2.8), (2.12), §3 Theorems 3.1 and 3.6, Lemma 3.3 pp. 21–25
found: 2026-12-26
---

## Statement

PROVED. On the faces of a finite square-lattice rectangle including its boundary layer, use integral heights increasing by zero or one on steps west or north. The crossed edges carry these bits. At each vertex order the bits south, west, north, east. Give 0000 and 1111 weight $a$, 1010 and 0101 weight $b$, 0110 and 1001 weight $c$, with $0<a,b\le c$. Use the product weight conditional on feasible fixed boundary heights. At each step resample a uniformly chosen interior face from its conditional law. For any two initial surfaces $h\le h'\le h+r$, integer $r\ge1$, even with different boundaries, a coupling preserves both bounds forever. For boundary gaps in $[0,1]$, the Gibbs laws admit a coupling with this gap throughout. With southeast height zero the consecutive contours therefore interlace, including when one surface has an extra path.

## Why it works

PROVED. The possible heights at a face form the interval
\[
 [\max(S,W-1,N-1,E),\ \min(S+1,W,N,E+1)].
\]
Both endpoints increase with the data. A nontrivial comparison needs identical two-point intervals, forcing $S=E=k$, $W=N=k+1$. As each diagonal corner increases, its upper-to-lower weight ratio goes from $b/c$ to $c/b$ at SW and NE and from $a/c$ to $c/a$ at NW and SE. Multiply the ratios. The same uniform quantile now preserves order, and translation by $r$ commutes with updates.

CHECKED. [Lean](../work/2026-12-25/b08/OrderTest.lean) checks the discrete corner tables at $k=1$ after translation, with no axioms. For a boundary-only bound take any extensions $h,g$ and clip the second to $\min(h+r,\max(h,g))$. Pointwise extrema preserve each allowed difference by the two directed inequalities. This keeps the second boundary. Stationary coupling follows by taking a subsequential limit, using the paper's finite heat-bath ergodicity.

## Limits

This is nonexpansion. It gives no strict decay rate. If a straight or empty vertex outweighs the turns, one of the odds tables reverses. The large-deviation and orthogonal-polynomial estimates for the arctic boundary were not verified.

## Tried on

- Yang–Mills (2026-12-26), CHECKED, failed for fixed linkwise orders on the center. Restrict Wilson links to $\pm I$. For two distinct links in just one shared plaquette (periods at least three), the mixed log weight difference is $4\beta s_3s_4$ up to the fixed choice of the first two orders. Reversing one spectator flips the sign. The Boolean sign reversal was kernel-checked in the same file. This only excludes the direct conditional order, leaving blocked gauge-invariant variables open.
- Six-vertex limit shapes beyond the ordered weight range, ARGUED. Try a larger conditional block. A reversed likelihood ratio on any comparable boundary pair kills that block coupling.
