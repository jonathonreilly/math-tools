---
name: Contracting polygons with geometric tails
does: Replace indefinitely many steps and counter values by finitely many rational strip inclusions and scalar tail inequalities.
use_when: A signed recurrence changes regime, and the worst single step expands in every obvious common norm.
kind: decay-and-gaps
field: Discrete dynamics and verified numerical bounds
status: proved
checked: CHECKED by Codex by deriving the dual inclusion and both unbounded tails. No replay of the polygon data.
source: https://github.com/anthropics/crypto-notes/blob/a9d52cd52f439085d5bcb306a8c318cd258878e9/notes/000002-fast-p521-p384/writeup/07-inversion.md#step-bounds §7, Step bounds, including the expanded certificate
found: 2026-12-22
---

## Statement

**PROVED** in 000002 for a switched integer recurrence, following stable hulls of Bernstein and coauthors. Use a counter \(c\in\mathbb Z\), positive \(p\), \(\rho>1\), and states \(z=(f,g)\) initially in \(pK_c\). A transition \((c,z)\mapsto(d,Az)\) must satisfy \(\rho A K_c\subset K_d\). After \(j\) steps \(z\in p\rho^{-j}K_c\) for the current \(c\). If
\[
 p\rho^{-j}\sup_c\sup_{(x,y)\in K_c}\min(|x|/a,|y|)<1,
\]
then integer states have \(g=0\) or \(|f|<a\), for \(a>0\). A periodic rule may include its phase in the counter state.

For a finite core use polygons \(|\ell_i z|\le1\). It suffices for each target row \(m\) to express \(\rho mA\) as a combination of source rows with sum of absolute coefficients at most one. Adjacent signed normals suffice for a bounded polygon with interior in dimension two.

## Why it works

**CHECKED.** Pull the target inequality back, apply the triangle inequality and induct. The signed normals span the polar polygon by convex hull. A ray meets an edge, explaining the two-row witness. The following tail calculation keeps the certificate finite. For \(c=\pm(C+t)\), \(C\ge1,\ t\ge0\), take half-widths
\[
 (+): (F\alpha^t,G\beta^t),\qquad (-): (U\beta^t,V\alpha^t),
 \quad \alpha\ge1,\quad 0<\beta\le1
\]
with positive \(F,G,U,V\). For the positive tail allow \((f,g/2)\) at \(c+1\) or \((g,(g-f)/2)\) at \(-c\). For the negative tail allow \((f,(g+\epsilon f)/2)\) at \(c+1,\ |\epsilon|\le1\). Sufficient inequalities are
\[
 \rho\le\alpha,\quad \rho/2\le\beta,\quad \rho G\le U,\quad
 \rho(F+G)/2\le V,\quad \rho\beta\le1,\quad
 \rho\alpha(U+V)/2\le V .
\]
The first four follow by comparing the two positive images componentwise. In the negative tail divide by the widths at \(t-1\) and use \((\beta/\alpha)^t\le1\). Check crossings with the core separately. The tail contribution to the stopping supremum is at most \(\max(G,U/a)\), even though a width diverges.

## Limits

An overestimate can invalidate the certificate with no bad trajectory. The minimum in the stopping test is generally maximized away from vertices, so checking just vertices there is unsound. Use a linear program per quadrant. The source's sharper compiled-only count in one case is excluded. I checked neither its large strip list nor optimality.

## Tried on

- **Yang–Mills (2026-12-22) · ARGUED, open.** Try a signed pair of scale observables, for example pressure defect and a mixed derivative after a block step. Require genuine closed transition inclusions, including nonlinear residuals. First look for an admissible recurring matrix product with spectral radius at least one on the relevant span. That kills strict contraction for this enclosure. Also test the abelian version. A finite core alone provides no uniform tail or Wilson closure.
- **Finiteness questions for joint spectral radius · ARGUED.** A finite polytope at the candidate rate supplies the upper half of an equality certificate if a word attains the matching rate. No existence claim.
