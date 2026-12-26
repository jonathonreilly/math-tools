---
name: Strip balayage with a primitive norm
does: Move coercivity from straight boundary lines to a variable graph without losing a constant as it approaches a wall.
use_when: A straight Fourier symbol is positive but the mean contour curves and its zero mode also needs control.
kind: comparison
field: Potential theory and log gases
status: proved
checked: Codex checked the Green coefficient and primitive estimate by duality. The seven-species boundary symbol was not verified.
source: 237.07 harmonic projection and uniform graph comparison https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Marked-polygon-correlations-and-one-arc-bounds-September-26-2026/build/sections/04_mean.tex#L594-L689
found: 2026-12-22
---

## Statement

**PROVED** In a fixed strip \(S=\mathbb R\times(0,h)\) put a real smooth rapidly decreasing horizontal density \(\xi(x)\,dx\) on a graph \(z=(x,f(x))\), \(0<f<h\), with uniformly bounded Lipschitz constant. Let \(\xi_0,\xi_h\) be its two boundary projections by harmonic measure and \(\mathcal G=\iint G_S(z,w)\,d\xi(z)d\xi(w)\) for the Dirichlet inverse of \(-\Delta\). Then
\[
 \|\xi\|_{H^{-1/2}}^2\asymp
 \|\xi_0\|_{H^{-1/2}}^2+\|\xi_h\|_{H^{-1/2}}^2+\mathcal G,\qquad
 \|\partial_x^{-1}(\xi-\xi_0-\xi_h)\|_2^2\le h\mathcal G.
\]
Use horizontal coordinates and the primitive vanishing at the left end. Constants depend only on width and slope bound. For an energy with the usual half factor, separately harmonic interactions with other species and a graph self kernel harmonic off the diagonal with singularity \(-2\log|z-w|\), at most linear growth and well-defined boundary integrals, the original energy equals the projected one plus \(2\pi\mathcal G\). Treat the two projected labels separately in the boundary test.

## Why it works

**CHECKED** Subtract \(4\pi G_S\) from the self kernel to remove the source and project in both variables. The half factor leaves \(2\pi\). The Green form is the squared dual norm for zero-boundary tests in gradient norm. For horizontal test \(b\), subtract its harmonic extension from the same data on both walls from the constant-in-height function \(b(x)\). This is an orthogonal Dirichlet remainder, of gradient norm at most \(\sqrt h\|b'\|_2\). Pair and integrate by parts to get the primitive estimate.

**PROVED** Flatten the graph and use a whole-plane trace right inverse. Restrict the extension to the strip and split it into the harmonic extension of its two boundary values and a zero-boundary function. Duality gives one bound. Reflection extension from the fixed strip and the ordinary trace bound give the reverse. No thin strip between graph and wall needs to be inverted.

## Limits

Uniformity requires a slope bound. The Green term cannot be dropped for signed charges. Critical on the boundary is a coercive estimate on the **two** projected species plus the other charges. In a weighted total primitive both projected copies must keep the original charge weight.

## Tried on

- Yang–Mills (2026-12-22) — ARGUED, untested as an auxiliary estimate. For a Gaussian comparison on a moving interface first test whether the conditional covariance difference is a positive Dirichlet Green form in a common gauge. A nonharmonic bulk term or an indefinite remainder defeats the identity. It cannot separate SU(2) from U(1) by itself.
