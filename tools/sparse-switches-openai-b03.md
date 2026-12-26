---
name: Critical recursions with sparse changes of initial scale
does: Recover a marginal trajectory to summable accuracy from overlapping finite runs.
use_when: A microscopic cutoff must vary with target size and only physical readouts agree on overlaps.
kind: multiscale
field: Berezinskii–Kosterlitz–Thouless scaling
status: proved
checked: CHECKED using a quadratic invariant independently of the backward ratio proof, including the switch count.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Critical-Center-Magnetization-in-the-Planar-XY-Model-October-5-2026/paper.pdf §§5.4, 6.1–6.2, common readouts and sparse jumps | https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/The-critical-logarithmic-correction-for-the-planar-XY-model-October-5-2026/paper.pdf §5.3–5.4, changes at dyadic indices
found: 2026-12-22
---

## Statement

**PROVED.** Fix \(H,b>0\). For integers \(j\ge j_0\ge1\), let states \((u_j,Z_j)\) and pre-switch outputs \((\tilde u_{j+1},\tilde Z_{j+1})\) tend to \((0,0)\), with positive second coordinates. Uniformly suppose
\[
 \tilde u_{j+1}-u_j=-H_j Z_j^2+O((|u_j|+Z_j^2)Z_j^2),\quad
 \tilde Z_{j+1}/Z_j=1-b_j u_j+O(u_j^2+Z_j^2),
\quad |H_j-H|+|b_j-b|=O(j^{-2}).
\]
Use the outputs unchanged except at indices \(q\) with successive ratios at least a fixed \(\rho>1\). At a switch require
\[
 |u_q-\tilde u_q|\le C\tilde Z_q^2,\quad
 |Z_q-\tilde Z_q|\le C(|\tilde u_q|+\tilde Z_q^2)\tilde Z_q.
\]
Then before and after switching
\[
 u_j=1/(bj)+O(\log j/j^2),\qquad
 Z_j=1/(\sqrt{bH}\,j)+O(\log j/j^2),\qquad
 u_j/Z_j=\sqrt{H/b}+O(j^{-1}).
\]

## Why it works

**PROVED.** Combine a switch with a fixed number \(K\) of preceding steps. Far enough out these groups are disjoint. Taking \(K\) larger than the switch constants makes the grouped update \(u^+-u=-\alpha Z^2,\ Z^+/Z=1-\beta u+O_K(Z^2)\) with \(\alpha,\beta\) bounded above and away from zero. Absorb the \(O_K(u^2)\) term into \(\beta\). Thus \(u\) decreases to zero at retained indices. For sufficiently small \(c\), entry into \(u\le cZ\) makes \(u-cZ\) strictly decrease away from zero. For sufficiently large \(c\) the reverse cone has the reverse property. Both contradict convergence. Therefore \(u\asymp Z\), and increments of \(1/Z\) bounded above and below give \(Z\asymp1/j\).

**CHECKED · Two checks of the leading coefficient.** The center paper runs the unstable ratio \(x=u/Z\) backwards. Its error from \(\sqrt{H/b}\) is multiplied forward by \(1+b(x+\sqrt{H/b})Z\), with additive errors \(O(j^{-2})\) and \(O(1/q)\) at switches. Boundedness removes the remote endpoint and both tails are \(O(1/j)\). Alternatively, as in the bulk companion, set \(I=u^2-(H/b)Z^2\). The cubic terms cancel exactly, so \(\Delta I=O(j^{-4})\) ordinarily and \(O(q^{-3})\) at switches. Summing to infinity gives \(I=O(j^{-3})\). Divide by \(u+\sqrt{H/b}Z\). Now \(1/Z\) advances by \(\sqrt{bH}+O(1/j)\), plus bounded jumps only \(O(\log j)\) times. This yields the stated error.

## Limits

Comparing two arbitrary starts at equal elapsed time is insufficient. The models compare a physical Fourier-mode variance and a mean phase on the *same actual torus*. The variance reads \(a/(1-u)+O(Z^2)\) and the phase reads a common nonzero multiple of \(Z\) with relative error \(O(|u|+Z^2)\), up to exponentially small transients. A separate lower bound keeps the phase above these transients. I did not prove those readout estimates. The bulk companion allows a larger \(O(Z)\) relative switch error by taking long grouped steps. Switching at every step can change the leading coefficient.

## Tried on

- **ARGUED · Yang–Mills (2026-12-22), exploratory.** Compare finite blocking runs at a common physical torus using two independent gauge-invariant probes. Compute their sensitivity matrix on the retained couplings before splicing. No invertibility, a vanishing second signal, or a systematic shift of order \(1/j\) in \(u\) defeats the stated hypothesis. There is no identification here of Wilson flow with the two-coordinate critical recursion.
