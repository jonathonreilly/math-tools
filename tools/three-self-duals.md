---
name: Distance from line sums via three self-dual spaces
does: Bounds the number of errors in any sum of three line-constant functions using pairwise dimensions and an interpolation set.
use_when: Local constraints come in three partitions and a small region determines the common solutions.
kind: local-to-global
field: Geometric group theory
status: proved
checked: Reader checked the rank inequalities, the cost of an unclosed lift and the constants by hand. Curvature and the full formal development were not verified.
source: Dimension count on a cover https://github.com/anthropics/crypto-notes/blob/a9d52cd52f439085d5bcb306a8c318cd258878e9/notes/000193-non-sofic-hyperbolic-group/tex/count.tex#L4-L103 | Self-duality on each line https://github.com/anthropics/crypto-notes/blob/a9d52cd52f439085d5bcb306a8c318cd258878e9/notes/000193-non-sofic-hyperbolic-group/tex/vertex.tex#L3-L12 | Permutation repair https://github.com/anthropics/crypto-notes/blob/a9d52cd52f439085d5bcb306a8c318cd258878e9/notes/000193-non-sofic-hyperbolic-group/tex/sofic.tex#L6-L34
found: 2026-12-22
---

## Statement

PROVED · Let \(\Omega\) have \(N\) elements. For each of three partitions into lines, let \(V_i\subset K^\Omega\) be the direct sum over its lines of spaces self-dual for the ordinary bilinear dot product over a field \(K\). Put \(C=\bigcap_iV_i\), \(d_{ij}=\dim(V_i\cap V_j)\). Suppose restriction to \(S\subset\Omega\) is injective on \(C\). For each \(i\) let \(h_i\) be constant on each line of partition \(i\). Then
\[
\#\{1_S\ne h_1+h_2+h_3\}\ \ge\ \sum_{i<j}d_{ij}-N/2-|S|.
\]
This is the linear argument of the note, with the incidence structure left as input.

## Why it works

CHECKED · Write \(c=\dim C\). The sum \(V_1+V_2+V_3\) has dimension \(N-c\) by orthogonality. When adding \(V_3\) to \(V_1+V_2\), at least \(d_{13}+d_{23}-c\) dimensions are redundant. Thus \(2c\ge\sum d_{ij}-N/2\). The dot product on the image of \(C\) in \(K^S\) has radical of dimension at most \(|S|-c\), hence rank at least \(2c-|S|\). Subtracting \(h_i\) from its diagonal weights leaves the form on \(C\) unchanged by linewise orthogonality. Each surviving diagonal entry contributes rank at most one.

PROVED · In the application each line ranges over one coordinate of \(\mathbb F_q^3\), keeping the others fixed, with arbitrary extra sheet labels. Use polynomials of degree \(<q/2\) for \(q=256^2\). Products have degree at most \(q-2\), so their sums vanish and the spaces have half dimension. Restriction to the preimage of a product of three half-sets is injective by interpolating one coordinate at a time. Uniform fibres give \(|S|=N/8\).

CHECKED · Two pairwise intersections lift with common sheet labels. For the third, impose equality between initial and final sheet evaluations on each of \(M\) unclosed triangles. Each scalar equation costs at most one dimension. The three vertex fractions sum to \(3/4-9/1024\) using the [split degree count](split-fibre-degrees.md). This gives at least \(119N/1024-M\) errors. In the permutation argument each of the two defect counts can be at most \(5N/99\), incompatible with this bound.

## Limits

CHECKED · Even over a field of characteristic two the restricted form can be degenerate. Counting its full dimension as rank would overstate the result. The bound is useful only when the pairwise total exceeds \(N/2+|S|\). It tolerates the sheet defects because the interpolation lines remain intact. CHECKED · On a binary cube the self-dual line spaces are constant pairs. A one-point target has distance at least \(3\cdot2-4-1=1\). Exhausting all 4,096 line sums gave minimum distance one.

## Tried on

- Yang–Mills (2026-12-22) · ARGUED, no direct use. A mod-two obstruction on centre flux would still need an estimate on its Gibbs weight. Arbitrary changes to positive weights preserve the rank calculation and can reverse the probability estimate.
- Finite approximation of groups (2026-12-22) · ARGUED, open for a proposed new example. Test the three pairwise dimensions before constructing any approximate action. A sum below threshold kills this certificate.
