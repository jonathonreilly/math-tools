---
name: Jordan closure from an isospectral pencil
does: Force all rational coefficient directions and their Jordan products into any maximal theta-matching family.
use_when: A discrete spectrum varies linearly before sorting and a duality takes the parameter to its inverse.
kind: rigidity
field: Spectral geometry of flat tori
status: proved
checked: Codex checked the finite-shell stabilization, inversion derivatives and change of base by hand. No audit of the arithmetic counts.
source: https://doi.org/10.5281/zenodo.25654755 Main PDF §§4–7 pp. 4–7, Lemmas 4–5, §14 pp. 19–20
found: 2026-12-26
---

## Statement

PROVED. For real positive definite $n\times n$ symmetric $Q$, $n\ge5$, set $\Theta_Q(t)=\sum_{z\in\mathbb Z^n}e^{-\pi t z^TQz}$. A family is a real linear subspace of pairs containing a positive pair with equal theta functions for every positive pair and all $t>0$. Let $W(Q)$ be the real span of the rational coefficient matrices of $Q$ in any rational basis of the span of its entries. Choose a rational positive definite $G\in W(Q)$. Enlarge $W(Q)$ linearly under $H\mapsto HG^{-1}H$ until stable, writing $J(Q)$ for the result.

Every inclusion-maximal family through $(Q,Q')$ is a rational linear graph, its domain contains $J(Q)$, and it identifies $J(Q)$ with $J(Q')$. The closure is independent of base. If its dimension exceeds $(n-3)(n-2)/2+4$, all theta partners are integrally isometric to $Q$ (paper's separate classification).

## Why it works

CHECKED. Freeze the two lists of vectors on each equal-length shell. Each matching yields rational linear equations. Intersect the finite unions of matching spaces shell by shell. These descending unions stabilize since once a component is cut it splits into finitely many smaller-dimensional ones. The finitely many controlling shells remain isolated locally by a common eigenvalue lower bound. A one-sided kernel direction would move each length continuously within a discrete set and so vanish by polarization. A generic point off all nonidentity matching hyperplanes yields one simultaneous bijection.

CITED Poisson summation recovers determinant and sends equal pairs to equal inverse pairs. The inverses of an open patch lie in one of finitely many nearby linear graphs. Clearing determinants extends that graph constraint throughout the family. Repeat in reverse and use maximality. Differentiation at a positive pair $G$ now identifies the inverse graph's tangent as $G^{-1}\mathcal R G^{-1}$, and the second derivative gives $HG^{-1}H\in\mathcal R$, all operations componentwise. Rationality forces $W(Q)$ into the domain. Base independence follows from polynomial inversion of $Y=G^{-1}G'$ and $XY^{-1}X=2X\circ(X\circ Y^{-1})-X^2\circ Y^{-1}$ for $X\circ Y=(XY+YX)/2$.

## Limits

Exact rational relations between entries are required. Closure takes at most $n(n+1)/2$ strict enlargements. The threshold also needs the paper's projection-block classification. There primitive projections linked by an off-diagonal block have equal rank $d$, since the two block squares are scalar. A connected group of $k$ such projections has dimension at most $k+d\binom k2$. The surviving high-dimensional shapes still require sign and coset analysis. The closure calculation alone does not rule them out.

## Tried on

- Inverse spectral problem for flat tori (2026-12-26) — PROVED uniqueness above the threshold. At equality use the binary projection test separately.
- Yang–Mills (2026-12-26) — ARGUED, no direct use. Two periodic partition values do not give a full length multiset, and no inverse-coupling duality on the same Wilson family was established.
