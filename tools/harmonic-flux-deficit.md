---
name: A harmonic weight for the power-law flux deficit
does: Bound a weighted source by condenser capacity while retaining the full squared deviation from the extremal profile.
use_when: A conserved current is dominated in norm by a power of potential times a positive Laplacian.
kind: bound
field: Elliptic PDE and kinetic theory
status: proved
checked: CHECKED by Codex by the smooth Green identity, weight ODE and planar flux normalization
source: https://doi.org/10.5281/zenodo.25649278 §2.2 Proposition 1 (10)–(15), §2.3 Theorem 1 (16), pp. 6–9
found: 2026-12-26
---

## Statement

PROVED, smooth specialization. Let a bounded connected three-dimensional domain have piecewise smooth boundary split into two electrodes of positive area and insulated walls, with classical Green identities valid. Let h be harmonic with electrode values 0,1 and zero normal derivative on walls. Let \(\phi\ge0,\ \Delta\phi\ge0\) have values \(0,V>0\) respectively and the same insulation. Assume both are \(C^2\) up to each face with bounded first and second derivatives. Put \(C=\int|\nabla h|^2\), \(0\le p<1\), \(k=4p/(p+1)\), \(w(t)=\int_t^1 s^{-k}ds\), \(u=\phi^{(p+1)/2}\). Then
\[
 (p+1)\int w(h)\phi^p\Delta\phi
 +k\int w(h)h^2|\nabla(u/h)|^2\le V^{p+1}C .
\]
At zero power omit the square and set \(\phi^0=1\). In a flat slab of thickness D and area A, if \(|J|\le c\phi^p\Delta\phi\) and the signed normal flux I through each section is constant, then \(|I|\le 2c(1-p)V^{p+1}A/((p+1)^2D^2)\).

## Why it works

CHECKED. Shift \(\phi\) by \(\delta\), h by \(\epsilon\) and integrate the weight up to \(1+\epsilon\). For the shifted variables,
\[
 (p+1)\phi^p\Delta\phi=\Delta(u^2)-k|\nabla u|^2,\quad
 |\nabla u|^2=h^2|\nabla(u/h)|^2+\nabla h\cdot\nabla(u^2/h).
\]
After Green's identity the interior coefficient is \(w''+kw'/h=0\). The top boundary gives \((1+\epsilon)^{-k}(V+\delta)^{p+1}C\). The bottom outward derivative of \(\phi\) is nonpositive and remaining bottom terms are \(O_\epsilon(\delta^{p+1})\). Send \(\delta\) to zero first, then \(\epsilon\), using nonnegativity and Fatou. In the slab \(h=z/D,\ C=A/D,\ \int_0^1 w=1/(2-k)\). This gives \(4/9\) at \(p=1/2\). Equality with positive p forces \(u/h\) constant.

## Limits

At \(p=1\) the weight is no longer integrable across the slab. Flux constancy and the pointwise kinetic inequality are separate inputs. I did not check the rough-domain extension, magnetic dynamics, finite-patch Green kernel or the source's formalization.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED, no current fit. A scalar interpolation would need a sign for the difference of the two torus responses. Positivity of each heat capacity alone gives no sign for their difference. The same harmonic identity works for abelian data.
