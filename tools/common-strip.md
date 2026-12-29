---
name: Simultaneous continuation into tangent disks
does: Move many complex parameters into their observation disks with one interpolation exponent and an explicit product damping test.
use_when: A polynomial is controlled on a polydisk and the desired point lies near the common tangency.
kind: comparison
field: Complex analysis
status: proved
checked: CHECKED here by expanding the disk inequality, proving an optimized strip exponent and deriving the product test. No global reconstruction bound verified.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Uniform-quasipolynomial-time-trace-reconstruction-October-5-2026/uniform-trace-reconstruction.pdf §4 Products with controlled damping and simultaneous continuation and https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/A-latest-anchor-induction-with-spectrally-compact-masks-for-worst-case-trace-reconstruction-October-5-2026/paper.pdf Selection and interpolation at the stopping stage, (8)–(9)
found: 2026-12-22
---

## Statement

PROVED · Both papers move all variables by a single strip parameter. CHECKED · The following optimized polynomial version follows from that construction. For \(0<p<1,\ q=1-p\), let \(F\) be a polynomial in \(k\ge1\) variables, \(|F|\le M\) on the unit polydisk and \(|F|\le m\le M\) on the product of the disks \(|z_j-q|\le p\), with \(0<m\). For \(z^*\) in the open unit polydisk put
\[
 \kappa(z)=\operatorname{Re}\frac{1+z}{1-z},\qquad
 b=\min_j\kappa(z_j^*),\qquad \theta=\min(1,pb/q).
\]
Then \(|F(z^*)|\le M^{1-\theta}m^\theta\).

PROVED · For \(N\ge1\) integral, \(0<\gamma\le1\), a nonempty product \(z\) of at most \(N\) factors \(e^{-a+i\phi}\) with \(a>0,\ a\ge\gamma\min(|\phi|,N\phi^2)\) satisfies \(\kappa(z)\ge c\gamma\) for an absolute \(c>0\).

## Why it works

CHECKED · The disk condition is exactly \(\kappa(z)\ge q/p\), since \(p^2-|z-q|^2=p(1-|z|^2)-q|1-z|^2\). Write the Cayley coordinates of \(z^*\) as \(x_j+iy_j\). At parameter \(s\) invert the Cayley map on \(s x_j+i y_j\) for every \(j\). When \(b<q/p\), on \(0\le\operatorname{Re}s\le q/(pb)\) all points lie in the closed unit disks, with no poles. The right boundary hits the smaller disks. Three lines at \(s=1\) gives the exponent. Otherwise the desired point is already inside.

PROVED · Split the sum of absolute angles into \(U\) from angles at least \(1/N\) in magnitude and \(V\) from the rest. Total damping \(T\ge\gamma(U+V^2)\) by Cauchy–Schwarz, hence \(T\ge(\gamma/2)\min(1,|\sum\phi|^2)\). For \(T\le1\), the numerator of \(\kappa=(1-|z|^2)/|1-z|^2\) is at least a constant times \(T\), and the denominator is \(O(T/\gamma)\). Larger \(T\) is immediate.

PROVED · The companion inserts an exact spacing-one selector as \(z^{\Delta-1}\) at \(z=0\) for integer gap \(\Delta\ge1\). With \(z=(s-1)/(s+1)\), divide by \((1+s)^2\) per selector and start at \(\operatorname{Re}s=1/2\). Then \(|1+s|^{-2}/(1-|z|)\le1/(2\operatorname{Re}s)\). This sums all exact gaps while charging only a factor four per selector at \(s=1\).

## Limits

The worst Cayley depth still sets the exponent. A bound on the real interval or on a diagonal is insufficient. Pole-free bounded analytic continuation throughout the chosen strip is necessary.

## Tried on

- Yang–Mills (2026-12-22) · ARGUED · Worth testing for a simultaneous interpolation of slab insertions or seam weights. The first check is a bound for the bulk-normalized analytic object on the whole strip, including imaginary boundary values. An extensive \(M\), a partition-function zero for a ratio, or \(b\to0\) without compensating gain kills the estimate. No such uniform Wilson input established.
- Yang-Mills mass gap (2026-12-29), row 2756, gpt-6.3-astra max, four sessions, author only, not checked. Worked out on the Wilson field, one trial. Decreased one radius and increased the others, then summed the absolute values of whole count groups. Outcome: PROVED (43)–(45). Every list must occur many times in the surviving groups at physical distance. The real-part reserve vanishes at all radii one. Numbers in brackets are equations of the [write-up](https://github.com/jonathonreilly/qubit-lattice-axiom-framework/blob/claude/ym4d-hard-route/.claude/science/physics-loops/ym4d-hard-route-20261030/library/astra63-toolkit-chains.md).
