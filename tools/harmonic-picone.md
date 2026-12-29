---
name: A power-matched Picone weight for conserved flux
does: Turns a subharmonic potential into a sharp flux ceiling with a nonnegative profile deficit.
use_when: A conserved current is bounded by a power of a potential times its Laplacian.
kind: bound
field: Kinetic theory and elliptic PDE
status: proved
checked: CHECKED here for smooth data, both regularizations, boundary signs and planar coefficient
source: https://mathpreprints.org/DMLWD.RVSFT/v2.pdf §§2.2–2.3, Proposition 1 and Theorem 1, pp. 6–9
found: 2026-12-26
---

## Statement

PROVED, smooth sufficient version. On a bounded connected domain with piecewise smooth boundary take two disjoint electrodes and insulating remainder. Assume Green identities apply to \(C^2\) data up to the boundary. Let \(h\) be harmonic with values \(0,1\) on the electrodes, \(0<h<1\) inside, and \(\partial_n h=0\) elsewhere. Set \(C=\int|\nabla h|^2\). Let \(\phi\ge0\) be subharmonic with values \(0,V>0\) and the same insulation. For \(0<p<1,\ c=4p/(p+1),\ w(t)=\int_t^1 s^{-c}\,ds\),
\[
 (1+p)\int w(h)\phi^p\Delta\phi+
 c\int w(h)h^2|\nabla(\phi^{(p+1)/2}/h)|^2\le V^{p+1}C .
\]
At \(p=0\) omit the square and set \(\phi^0=1\). In a slab of area \(A\) and thickness \(d\), if \(|J|\le K\phi^p\Delta\phi\) and the signed axial flux \(I\) is constant on slices, then \(|I|\le 2(1-p)K V^{p+1}A/((1+p)^2d^2)\). At \(p=1/2\) this gives \(4/9\).

## Why it works

CHECKED. Use \(U=(\phi+\delta)^{(p+1)/2}\), \(H=h+\epsilon\), \(W=\int_H^{1+\epsilon}s^{-c}ds\). Write
\((1+p)(\phi+\delta)^p\Delta\phi=\Delta(U^2)-c|\nabla U|^2\)
and \(|\nabla U|^2=H^2|\nabla(U/H)|^2+\nabla H\cdot\nabla(U^2/H)\). Green's identity cancels the two interior coefficients since \(W''+cW'/H=0\) in the \(H\) variable. On the high electrode the contribution is \((V+\delta)^{p+1}(1+\epsilon)^{-c}C\). On the low one the first boundary term is nonpositive and the remaining cost is \(O_\epsilon(\delta^{p+1})\). Send \(\delta\) to zero first, then \(\epsilon\), using positivity and Fatou. For a slab \(h=z/d,\ C=A/d,\ \int_0^1w=1/(2-c)\), yielding the stated bound.

## Limits

The slab extremal \(\phi=Vh^{2/(1+p)}\) need not be smooth at the low electrode. The paper handles weaker data separately. I did not verify its general measure-valued version, other geometries or kinetic hypotheses.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED, no direct use. A proposed comparison in coupling would need both a positive source and a conserved flux. Even positivity of the second derivative of the difference of pressures is missing.
