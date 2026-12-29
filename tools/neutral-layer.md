---
name: Neutral truncation and fractional refill in disjoint boxes
does: Bound a layer comparison by the excess or missing mass instead of the total mass.
use_when: A localized trial must have prescribed total mass and its transition error is too large.
kind: comparison
field: Mathematical physics
status: proved
checked: CHECKED by Codex by factoring the layer loss and packing 18 boxes. Lean 4.36.0 checked numerical inequalities for the packing and the normalized branch bounds.
source: https://doi.org/10.5281/zenodo.25652498 §§4–5, Lemmas 4.1–4.4 and 5.1, pp. 7–9. The 18-box refinement and constant 80 are derived here.
found: 2026-12-26
---

## Statement

**PROVED** (near branch). Let $m(u)=\mu(B_u)$ for a nonnegative density of mass $N\ge Z>0$ in $\mathbb R^3$, $m(a)=Z$, $0<w\le a/2$. Use a continuous radial cutoff equal to one up to $b$ and zero beyond $b+w$, obtained by translating a fixed nonincreasing profile. Choose $b\in[a-w,a]$ so the squared-cutoff density has mass $Z$ and write $M(u)$ for its cumulative mass. Then
\[
\frac12\int_0^\infty\frac{(Z-m(u))^2-(Z-M(u))^2}{u^2}\,du
\ge \frac{(m(5a)-Z)^2}{10a}-\frac{2Z(N-Z)w}{a^2}.
\]
**PROVED** (refill component). Let $Z$ be an integer with $Z^{1/14}\ge50$, $r>0$. A retained positive contraction supported in $|x|\le1.01r$ with trace $M\le Z$ can be increased to trace $Z$ by orthogonal shell modes supported in $|x|<1.2r$ for additional kinetic cost at most $154Z^{2/3}(Z-M)/r^2$ in units $-\Delta/2$.

**CHECKED, stronger refill.** For $Z^{1/14}\ge37$ the coefficient 154 can be replaced by 22 with the same radii, allowing the entire three-dimensional shell. The retained operator acts on spatial $L^2$ with an optional spin factor, is supported in the stated ball on both kernel indices and has finite kinetic energy. Use one spin direction if needed.

## Why it works

**CHECKED.** Slide the cutoff using continuity. The cumulative removed mass is in $[0,N-Z]$. Thus the difference of squares costs at most $2Z(N-Z)$ on the transition, zero inside and nothing adverse beyond. Use $1/b-1/(b+w)\le2w/a^2$, then integrate the gain for $u\ge5a$.

In the box $(1.01,1.11)\times(-.3,.3)^2$ scaled by $r$, use Dirichlet indices up to $m,6m,6m$ with $m=\lceil .31 Z^{1/3}\rceil\le .32 Z^{1/3}$. The outer corner has squared radius $1.4121r^2$. There are $36m^3\ge Z$ states of kinetic cost at most $3\pi^2(10m/r)^2/2\le154Z^{2/3}/r^2$. Occupy $Z$ of them at fraction $(Z-M)/Z$.

**CHECKED, packing.** Put $x=Z^{1/42}$. Keep that box and take its images along all six signed coordinate directions. Add twelve more with longitudinal unit vector $(\pm e_i\pm e_j)/\sqrt2$ for $i<j$, a perpendicular coordinate in that plane and the third coordinate as the two transverse axes. In each diagonal box exactly two coordinates have absolute value above $.3r$, with the assigned signs, since $(1.01-.3)/\sqrt2>.3$. Each axis box has exactly one such coordinate. The eighteen interiors are disjoint and the radial bounds are unchanged. Boundary contacts have measure zero. Zero-extended Dirichlet modes lie in the form domain.

Use $m=\lceil59x^{14}/500\rceil\le3x^{14}/25$ since $x^{14}\ge500$. The count is $18\cdot36m^3\ge Z$ and the kinetic energy per mode is at most $15(10m/r)^2\le22x^{28}/r^2$. The same fractional filling proves the result. A restricted set of available directions could prevent this saving.

## Limits

Orthogonality and fractional occupation are essential. This is the comparison cost only. The [radial comparison](radial-trial.md) supplies the variational step for the enlarged trial. Localization kinetic loss and the paper's exterior estimate must also be controlled.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED. Untested. A positive trace decomposition common to both volumes might charge only discarded weight. Check first whether the comparison is order preserving after normalization. Distinct probability measures cannot be ordered by domination at equal mass.
- Ionization conjecture (2026-12-26) · ARGUED, open. Combined with the inward layer recurrence this gives a conditional excess bound $80Z^{6/7}$ in coverage.md, under the cited state and exterior estimates and the small-charge and near bounds. The exponent is unchanged. Loss of admissibility for the enlarged trial family would invalidate this use.
