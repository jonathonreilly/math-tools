---
name: Backward propagation of a delayed density drop
does: Turn a delayed small-increment bound into control at a radius only a subpower below the starting radius.
use_when: A monotone density pays its increments from the preceding, possibly much larger, scale.
kind: multiscale
field: Elliptic PDE and geometric analysis
status: proved
checked: Codex checked the backward product, endpoint indices and the constant-sequence obstruction by hand.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/De-Giorgis-conjecture-in-dimension-eight-September-26-2026/article.pdf Part III §7.2, equations C1–C3 and the iteration following C3
found: 2026-12-26
---

## Statement

**PROVED** (finite form of the iteration). Let \(0<m\le k_N\le\cdots\le k_0\le K\), \(k_N\le H\). For \(1\le j<N\) assume
\[
 k_j-k_{j+1}\le b_j k_{j-1},\qquad 0<b_j\le1/8 .
\]
If \(1\le p\le q\le N-2\) and \(\prod_{i=p}^q(2b_i)^{-1}>K/m\), then
\[
 k_{q+2}\le H\prod_{j=q+2}^{N-1}(1-2b_j)^{-1}
 \le H\exp( 8\sum_{j=q+2}^{N-1} b_j/3).
\]

## Why it works

**CHECKED** A halving \(k_{j+1}<k_j/2\) forces \(k_{j-1}>k_j/(2b_j)\ge4k_j\). Thus a halving at or after \(q\) propagates all the way through \([p,q]\), violating the product bound. Hence \(k_{j-1}\le2k_j\) in the final range, where multiplication now works. Use \(-\log(1-x)\le x/(1-x)\).

**PROVED** For normalized Allen–Cahn energy at a zero, long penalized reach \(d\) confines nearby zeros to a slab of height \(O(R^2/d)\). The divergence-free stress tested against cutoff normal position bounds normal discrepancy by squared relative height plus a phase tail. Monotonicity gives the displayed recursion at \(R_j=dB^{-j},\ B\ge8\), with \(b_j=C(B^{-2j}+R_j^{-1})\), after skipping a fixed prefix and stopping at a large fixed radius. On \([J/2,J]\) these coefficients are exponentially small in \(J\) while \(R_J\ge\sqrt d\). The log product grows quadratically, so \(J=O(1+\sqrt{\log(K/m)})\) suffices for \(K=O(d)\) and fixed \(m>0\). The final sum is uniformly bounded by two geometric series. I did not audit the geometric regularity needed after this step.

## Limits

A uniform terminal estimate and a positive floor or a stopping threshold are essential. Summability by itself does not exclude an early large drop.

## Tried on

- **ARGUED** Yang–Mills (2026-12-26), open as an error estimate. Try it on a nonnegative remainder accumulated over nested block sizes, with the preceding larger box paying the shell increment. Test the sign and summability on two consecutive shells before iteration. **CHECKED** As a stand-alone way to force \(1/100\) it fails. Every positive constant sequence passes the increment test, and a loss of \(\exp(C\sqrt{\log D})\) in physical scale cannot simply be ignored.
