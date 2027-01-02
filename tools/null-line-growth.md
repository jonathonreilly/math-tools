---
name: Normal growth from a singular translation coordinate
does: Transfers nonlinear escape estimates to a uniform hyperbolic splitting without estimates on long Taylor remainders.
use_when: The invariant surface pinches into two transverse directions and one measured height can vanish.
kind: decay-and-gaps
field: Integrable dynamics
status: proved
checked: CHECKED by the reader for the crossing signs, fixed-time limiting argument and determinant separation.
source: https://hexagonmath.org/2612.06374v1 §§3–4 pp. 5–7 and §7.2 Theorem 7.1 pp. 13–14
found: 2026-12-26
---

## Statement

PROVED (sufficient abstract form). For a smooth map preserving a compact invariant set in a smooth invariant submanifold, suppose the normal derivative is a continuous real two-dimensional cocycle with absolute determinant one in the chosen fiber metrics. It carries a continuous pair of distinct uniformly transverse lines to the next pair. Each line admits nearby orbits with initial normal vector $\epsilon u+o(\epsilon)$ for a unit $u$ on that line. In compatible normal coordinates let $\rho$ be the norm. Assume on such orbits a constant label $h_\epsilon\to h$, a real coordinate $W$ advancing by $\Delta(h_\epsilon)$ per iterate, and
\[
0<c_-\le \rho^2 e^{G(h_\epsilon)|W|}\le c_+
\]
uniformly at every iterate, with continuous positive $G,\Delta$ on a compact label range and invariant limiting label $h$. Then the lines can be continuously labelled by contraction and expansion. Unit vectors grow between $\sqrt{c_-/c_+}$ and $\sqrt{c_+/c_-}$ times $e^{\pm nG(h)\Delta(h)/2}$ for every $n\ge1$.

## Why it works

CHECKED. The initial $|W|$ diverges. Select one subsequence of fixed sign. For each fixed $n$ it keeps that sign through step $n$ eventually. Divide endpoint bounds and pass to the normal derivative before varying $n$. The constants are independent of $n$. The product of the two image norms is the ratio of the initial and final angle sines, forcing opposite signs. A single large iterate then separates them continuously.

In the billiard, the quadratic part of the conserved transverse integral is indefinite, giving simple angular zeros and the required arcs by implicit differentiation. Two successive heights control displacement and velocity since chord lengths stay bounded above and below. Two logarithmic primitives have equal finite parts by a principal value normalization. Their argument ratio inverts precisely when the signs swap at a crossing, preserving their signed difference.

## Limits

A single height may vanish at a crossing. Tangency of the lines or loss of the two-sided estimate spoils the argument. I did not rederive the Green function normalization or aperture dimension claims.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED. No direct use seen. Hyperbolic growth normal to a classical invariant plane gives no Hilbert-space transfer gap.
- Nonuniform hyperbolicity in area-preserving dynamics (2026-12-26) — ARGUED, untested for other maps. Test first for an invariant pair of genuinely transverse directions.
