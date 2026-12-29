---
name: Two quadratures from isolated Fourier triangles
does: Recover complex coefficients by subtracting complete line jets from plane jets.
use_when: A finite frequency support can be augmented by known phases with unknown positive gains.
kind: construction
field: Inverse spectral theory
status: proved
checked: CHECKED by Codex on the exclusions, mixed triples and phase sign. Wave-trace recovery of projected jets not checked.
source: https://hexagonmath.org/2612.07504v1 — Finite reference recovery theorem and coefficient readout section · [TeX 10](../work/10.txt) lines 129, 163
found: 2026-12-27
---

## Statement

PROVED. On \(\mathbb R^d/\mathbb Z^d,\ d\ge3\), let the real centered signal have coefficients \(z_h\) on a finite nonempty \(S\subset\mathbb Z^d\setminus\{0\}\), \(S\cap(-S)=\varnothing\), and their conjugates at negative labels. Let \(m\) be the maximum line occupancy. Add \(2|S|+2m\) frequencies and their conjugates as below. For \(U[E]\) retaining frequencies in \(E\), measure reference-line mean squares and on each designated plane and its three occupied lines measure
\[
 J(V)=-\langle V^3\rangle/6-\langle\nabla V^TK\nabla V\rangle/12
\]
with common positive symmetric \(K\), normalized Haar means. These determine every \(z_h\) and gain.

## Why it works

Split into \(m\) layers without parallel labels. For each layer and \(q=0,1\) choose a fresh integer \(a\) and add \(a,a+h\) with coefficients \(g_a,i^q g_{a+h}\), all gains positive. Exclude anchors making \(\mathrm{span}(a,h)\) contain an outside target or old reference, putting a new label in an old plane or on any target line, or causing degeneracy. Each exclusion lies in a proper affine subspace. With \(H\) such exclusions try \((t,t^2,\ldots,t^d)\) through \(dH+1\). Other shifts in the same layer are excluded by their target labels.

CHECKED. Line powers give \(2g^2\). Subtract all three line jets from the plane. Orthogonality removes derivative terms. Only permutations of \((h,a,-a-h)\) and the opposite survive. The difference divided by \(-2g_ag_{a+h}\) gives real then imaginary part.

## Limits

Collinear target harmonics need their full line cubic. No plane isolation in dimension two. Small gains amplify errors.

## Tried on

- Yang–Mills (2026-12-27) · ARGUED. No direct use. A mixed loop insertion would require isolation after tensor-product decomposition. A second admissible fusion channel invalidates the scalar readout.
