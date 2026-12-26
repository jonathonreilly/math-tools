---
name: Zero-free disks from coupled regeneration
does: An exponential moment up to a common regeneration gives uniform complex analyticity of normalized partition ratios.
use_when: Absolute partition sums grow with depth but nearby starts can be coupled before accumulating much relative cost.
kind: multiscale
field: Tilted random-cluster loops
status: proved
checked: Codex, checked the induction order, denominator and uniform choice of disk by hand
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Natural-Occupation-Measures-for-Critical-Square-Lattice-FK-Interfaces-October-5-2026/natural-occupation-measures-critical-square-lattice-fk-interfaces.pdf §3 · https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Natural-Occupation-Measures-for-Critical-Square-Lattice-FK-Interfaces-October-5-2026/build/sections/03-radial.tex#L382
found: 2026-12-22
---

## Statement

**PROVED** (abstracted induction). Arrange nonempty state sets at integer levels \(0,\ldots,m\). Let \(G_x(w)\) be holomorphic near zero with \(G_x(0)=1\), defined throughout a common disk, with level-zero logarithms bounded by \(B_0|w|\) there. For every pair \(x,y\) of equal or adjacent levels, including identical starts, with higher level \(h>0\), assume a joint representation
\[
 G_j(w)=\mathbb E[e^{wD_j}G_*(w)]\quad (j=x,y),
 \qquad \mathbb E e^{c(h-\ell_*+|D_x|+|D_y|)}\le K.
\]
The shared random state \(*\) has level \(\ell_*<h\). The identities hold on the disk, with real costs and \(c,K>0\) uniform in all levels and depths. Then on a smaller fixed disk every \(G_x\) is nonzero and
\[
 |\log G_x-\log G_y|\le B |w|(1+|\ell_x-\ell_y|)
\]
for all pairs, with branches zero at the origin. In particular the log of a single function costs \(O((1+m)|w|)\).

## Why it works

**CHECKED.** Induct with bound \(B|w|\) for each neighboring pair. Divide by the same \(G_\sigma\) at level \(h-1\). By chaining, \(Q=G_*/G_\sigma\) has \(|\log Q|\le B|w|(h-\ell_*+1)\). Both resulting expectations lie within \(1/4\) of one for small \(B|w|\) and \(|w|\), by the exponential moment. Subtract **inside** the common expectation. Only \(e^{wD_x}-e^{wD_y}\) is differentiated, so the difference is bounded by \(C(c,K)|w|\) independently of \(B\) once the exponential budget is halved. The disk log is Lipschitz there. Choose \(B\) larger than that cost and \(2B_0\), then the radius. This closes nonvanishing as well as the log induction.

For the source \(G=F(ve^w)/F(v)\), \(F(v)=\mathbb E v^N\) counts nested loops via the exponent \(N\), at real \(v\) in a compact positive interval. The higher of two levels advances until both match. A fixed fraction of common transition mass is used so that even failure has controlled exponential moments.

## Limits

The common state must be strictly below the top level, and its conditional continuation must be exact. The argument gives no zero-free region near a tilt for which the meeting cost loses exponential integrability. I did not verify the FK collar and waiting-time bounds supplying the coupling.

## Tried on

- **ARGUED · Yang–Mills (2026-12-22), open.** Couple two blocked geometries with all common extensive terms removed. Test whether the accumulated difference up to a matched boundary state has an exponential moment uniform in the cutoff. Cost proportional to seam area kills this version. Nonvanishing by itself gives no small defect.
- **ARGUED · Random-cluster complex zeros (2026-12-22), untested.** For a cluster fugacity perturbation test the cost of bulk clusters before meeting. A nesting count controls far fewer clusters.
