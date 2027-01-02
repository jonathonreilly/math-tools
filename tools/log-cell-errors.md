---
name: Separate mean and row errors at a logarithmic diagonal
does: Enclose the integrated error of a singular kernel without bounding its pointwise oscillation.
use_when: A finite matrix acts on cell means but the original operator acts on arbitrary bounded inputs.
kind: computation-to-proof
field: Rigorous quadrature
status: proved
checked: Codex checked the displacement constants, primitive and diagonal deviation.
source: https://hexagonmath.org/2612.09422v1 §12 interval averages, lines 1746–1812
found: 2026-12-29
---

## Statement

**PROVED.** Take intervals I,J of positive lengths h,k. Let \(\ell\) be a sum of selected terms \(\log|x-y|,\log|x+y|\), μ its rectangle mean, and \(Q=Q_*-2a(\ell-\mu)\) with \(Q_*\) continuously differentiable and a bounded measurable. At the centre take \(g=Q_*\), \(a_0=a\). Let X,Y enclose the two partial derivatives of \(Q_*\) as real intervals and \(\omega\ge\sup_x\mathrm{avg}_J|\ell-\mu|\). Write mag for maximum absolute value and rad for half-width. Then
\[
 |\mathrm{avg}_{I\times J}Q-g|\le(h\,\mathrm{rad}X+k\,\mathrm{rad}Y)/4+2\|a-a_0\|_\infty\omega ,
\]
\[
 \sup_{x\in I}\mathrm{avg}_J|Q(x,y)-g|\le h\,\mathrm{mag}X/2+k\,\mathrm{mag}Y/4+2\|a\|_\infty\omega .
\]
Use pointwise bounds on coefficients when taking a pointwise supremum.

## Why it works

**CHECKED.** In the double mean subtract the affine part with slopes at the interval midpoints and the constant logarithmic coefficient. Both cancel. Integrate the derivative remainders on radial segments. A uniform observer can cost h/2 while an averaged variable costs one quarter of its cell length. For \(I=[a',c], J=[l,r]\) the ordinary log mean is
\[
 [D(c-l)+D(a'-r)-D(c-r)-D(a'-l)]/(hk),
 \quad D(t)=t^2(\log|t|/2-3/4),\quad D(0)=0 .
\]
Reflect J for the other log. For coincident cells and the ordinary log alone take \(\omega=1/2+4e^{-3/2}\). On rescaling, the mean is −3/2 and a row mean is ≤−1. The centred negative part integrates to at most \(2e^{-3/2}\).

## Limits

Do not use the first bound on an input varying inside the cell. For a general pair of cells bound the absolute row integral separately. Exact enclosures of regular derivatives still have to be supplied. I did not verify the program selecting rectangles.

## Tried on

- Yang–Mills (2026-12-29) — ARGUED · No immediate Wilson kernel of this form. If a reduction to angular integrals produces a logarithm, first check uniform derivative bounds after subtracting the singularity at the group identity.
