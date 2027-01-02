---
name: Surface energy from opposite spectral bands
does: Bound a lattice mask gradient or continuum translation cost by the energy excess of an admissible one-body density.
use_when: A spatial mask dominates a positive contraction while a Fourier energy surface separates occupied from empty states.
kind: bound
field: Spectral geometry
status: proved
checked: CHECKED by Codex by the two-band projection inequality, crossing patch and large-ball average
source: https://hexagonmath.org/2612.07153v1 §2, surface lemma and remainder proof. Lattice version https://hexagonmath.org/2612.08085v1 §2 Lemma 2.1
found: 2026-12-26
---

## Statement

PROVED. In \(\mathbb R^d,\ d\ge2\), take open \(\Omega\) of finite positive measure, \(D=1_\Omega,\ e=-\Delta-\theta,\ 1/2\le\theta\le1\). Let \(0\le G\le D\) have finite trace and kinetic energy, with occupied orbitals in \(H^1_0(\Omega)\) extended by zero. Use momentum measure \(dp/(2\pi)^d\), \(p_0=\int(\theta-|p|^2)_+\,dp/(2\pi)^d\). Then, with positive dimensional constants,
\[
 \operatorname{Tr}(eG)+p_0|\Omega|\ge c\int_{|z|\le1}|\Omega\triangle(\Omega+z)|\,dz
 \ge c'\min(|\Omega|,|\Omega|^{1-1/d}).
\]
CITED lattice version retained from the library. On \(\mathbb Z^d,\ d\ge2\), let \(e\) be minus nearest-neighbor adjacency minus \(\mu\), with \(\mu\) in a compact subinterval of \((-2d,2d)\), \(p_0=\langle\delta_0,e_-\delta_0\rangle\). For any finitely supported multiplication \(0\le D\le1,\ 0\le G\le D\),
\(\operatorname{Tr}(eG)+p_0\sum_xD(x)\ge c\sum_{\{x,y\}:|x-y|=1}(D(x)-D(y))^2\).

## Why it works

CHECKED. Write the excess as \(\operatorname{Tr}(e_+G)+\operatorname{Tr}(e_-(D-G))\) in form sense. At height \(t\ge0\) take \(P=1_{e>t}, Q=1_{e<-t}\). Splitting \(PDQ\) at \(G\) bounds half its squared Hilbert–Schmidt norm by \(\operatorname{Tr}(PG+Q(D-G))\) since both pieces are contractions. Integrate in \(t\). The result lower-bounds half the Fourier integral of \(|\widehat D(q)|^2\) times
\(\int\min(e_-(p),e_+(p+q))\,dp/(2\pi)^d\)
using one Brillouin zone on the lattice.

For the sphere, a cap facing \(q\) in a shell of width comparable with \(|q|\) crosses with margins comparable with \(|q|\) at small \(q\). A fixed inner ball works at large \(q\), continuity and strict crossing on the intermediate compact set give a uniform \(c\min(1,|q|^2)\). Parseval then controls every unit translation. Average translations out to the first integer radius \(k\) enclosing volume at least \(2|\Omega|\). The total integral of the overlap is \(|\Omega|^2\), so the mean symmetric difference is at least \(|\Omega|\). Split each translation into \(k\) equal steps to conclude.

For the lattice dispersion \(-2\sum\cos p_i-\mu\), align signs at \(p_i=\pm\arccos(-\mu/(2d))\) for a transverse small-shift patch. A nonzero shift with no crossing would preserve the sublevel set almost everywhere, impossible since its first coordinate Fourier coefficients are all positive. They agree by symmetry and their sum is positive by integrating the dispersion before subtracting \(\mu\) on a proper lower sublevel. Compactness gives the remaining comparison.

## Limits

ARGUED. The lattice constants degenerate near band edges. A mask commuting with the spectral bands gives no crossing estimate. This proves a translation penalty, without the sharp surface constant or the full shape convergence proof.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED. Untested. Look for a mask on gauge-invariant states and a separately proved upper excess budget. Reject if an invariant multiplication operator commutes with the spectral cuts yet has positive proposed spatial gradient. No direct gap estimate follows.
