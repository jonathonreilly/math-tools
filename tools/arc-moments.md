---
name: Moment cells for gluing root configurations
does: Matches exterior logarithmic potentials uniformly with a subexponential number of cells.
use_when: Independent point sets on adjoining arcs must behave like repeated copies to outside observers.
kind: comparison
field: Random polynomials
status: proved
checked: Codex — checked the chord scale and analytic tail bound
source: https://hexagonmath.org/2612.08333v1 §6, replication lemma, cells and exterior products
found: 2026-12-26
---

## Statement

PROVED, exterior estimate. For \(n\ge100\), \(h=n^{-12}\), consider at most \(n\) points of \([h,\pi-h]\) marked with either of two types. There is a partition into \(\exp(O((\log n)^3))\) or fewer classes such that within a class the sums
\[
 \sum_{i\text{ of type }a}\log|e^{ix}-e^{i(\alpha\pm t_i/k)}|
\]
differ by at most \(n^{-50}\) for either type, every common rotation, orientation, integer \(2\le k\le n^4\), and every point outside the open image arc of \((0,\pi)\).

## Why it works

PROVED. Double from \(h\) to \(\pi/2\), cutting the last interval short. Subdivide each interval into 64 equal pieces and reflect. For each type per piece of centre \(c\), half-width \(\beta\), store counts and sums of powers of \((t-c)/\beta\) through \(\lceil100\log n\rceil\), rounded at \(n^{-60}\). There are \(O(\log^2 n)\) entries with \(O(\log n)\) bits each.

CHECKED. Put \(d=\min(c,\pi-c)\). The central chord is at least \(2d/(\pi k)\). On the complex disc of radius \(d/8\), the moving endpoint changes by at most \(e^{d/(8k)}d/(8k)\), under one quarter of this lower bound. A log branch relative to the central value has modulus below one. Since \(\beta\le d/128\), Cauchy bounds the coefficients in the scaled variable by \(16^{-j}\). Counts cancel the constant. The geometric tail times \(2n\) and the rounding errors summed over pieces fit the stated tolerance.

## Limits

The endpoint buffer is essential. Products on the current arc must be retained exactly. The paper also bins log norms and alternates orientations to glue interlacing sets. I did not audit its entire discriminant integral.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED, untested. Try binning holonomy eigenangles to match the smooth part of a boundary determinant across copies. Reject if a near-diagonal interaction or the entropy of selecting one class exceeds the absolute defect budget. A loss growing like a power of log size already fails.
