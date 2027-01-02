---
name: Heat bath on a Voronoi partition
does: Compares the continuous Wilson heat bath with a finite nearest-neighbor chain of thermal cell labels.
use_when: A finite comparison is useful but a uniform error in the action over the entire product cell is impossible.
kind: comparison
field: Lattice gauge theory
status: proved
checked: Codex checked the response estimate, coloring and the resulting variance constants.
source: https://doi.org/10.5281/zenodo.25555620 Lemmas 1–2, Theorems 3–4
found: 2027-01-01
---

## Statement

PROVED. In dimension $d\ge2$, SU(2) Wilson theory at $\beta\ge1$ on any finite set of live links of the integer lattice or a periodic lattice of side at least three, all other links arbitrary and fixed, write $\mathcal H$ for the sum of single-link conditional variance forms. On each unit 3-sphere take a maximal $r$-separated net, $r=1/(22\sqrt{(d-1)\beta})$, and Voronoi labels with exact joint law $\pi$. There are at most $41r^{-3}$ labels per link. Let $G$ condition on all labels. For configurations differing only on one label with centers at geodesic distance at most $3r$ add the squared function difference times $\pi_i\pi_j/(\pi_i+\pi_j)$ once per unordered pair to $\mathcal D$. Then
\[
 \|f-Gf\|_2^2\le2\mathcal H[f],\qquad
 \mathcal D[Gf]\le1372\mathcal H[f].
\]
Thus the continuum gap is at least $(2+1372/\operatorname{gap}\mathcal D)^{-1}$, and at most the gap of full one-label redraw by testing label functions. Rectangular periods at least three obey the same incidence and packing estimates.

## Why it works

CHECKED. Geodesic packing by radius $r/2$ bounds the degree by $7^3-1$, hence 343 edge colors suffice. Within a product of cells with one adjacent pair merged, each diameter is at most $5r$. Each mixed log oscillation is at most $\delta=25\beta r^2$ for neighboring links and zero otherwise by multilinearity. The density ratio and symmetrized two-copy variance bound give pair correlation $\rho\le(e^\delta-1)/\sqrt2$. Put $\kappa=\rho/(1-\rho)$ on neighbors, zero elsewhere. Its row sum is at most $750/3088<1/4$ using $e^\delta\le1/(1-\delta)$ and $\sqrt2\ge7/5$.

Write $h_i$ for the redraw residual within this restricted law and $A=\sum h_i$, $a_i=\|h_i g\|$. The two-projection inequality gives $a_i^2\le\langle h_i g,Ag\rangle+a_i\sum_j\kappa_{ij}(a_i+a_j)$ for real $g$. Sum to get $A^2\ge A/2$. Taking $Ag=E[f\mid x_e]-Ef$ and iterating the same inequalities gives
\[
 \operatorname{Var}(E[f\mid x_e])\le (8/3)\sum_i[(I-4\kappa/3)^{-1}]_{ie}\|h_i f\|^2.
\]
Indeed $a_i\le(4/3)\|Ag\|[(I-4\kappa/3)^{-1}]_{ie}$ and one uses $\|Ag\|^2=\langle f,Ag\rangle$. The inverse has row and column sums at most $3/2$. Condition on the pair label up to exchange in a matching and average over all other labels. The variance between the two cells costs at most the displayed variance, with the exact harmonic weight after averaging. Sum over $e$ before multiplying by 343. The unmerged bound follows from $A^2\ge A/2$ and averaging.

## Limits

The label probabilities are integrals. Replacing them by center weights can cause extensive error. The discrete chain can still have exponentially many states. There is no automatic gauge symmetry of the chosen partition.

## Tried on

- Wilson box (2027-01-01), CHECKED. For a centered energy density $u$, $\mathcal H[u]\le\min(36,6/\beta^2)/V$. Its variance is at most the squared projection of $Gu$ through rate $a$ of the label generator plus $(2+1372/a)\mathcal H[u]$. The scalar tested at rate of order $1/V$ is explicit. No bound for its low part was obtained.
