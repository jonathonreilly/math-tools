---
name: Dimension from an eigenvalue on a multiplicity graph
does: Turn two determinant constraints on commuting matrices into a sharp lower bound on their dimension unless their spectra are torsion.
use_when: Generalized eigenspaces have integer overlaps and the two sets of determinants give reciprocal averaging laws.
kind: bound
field: Representation theory and spectral graph theory
status: proved
checked: Codex checked the rescaling, the degree measure and the sharp path case.
source: [Uniform linearity of graph manifold groups](https://github.com/sxhhliu/K3-Topology-Results/blob/22c26b59e80a523c1d779a54f11fe19fc164c2e0/3.37/uniform-linearity.pdf) · §7 Lemma 7.2 and Proposition 7.3 p. 16
found: 2026-12-29
---

## Statement

PROVED. Let two commuting invertible matrices over a field have dimension $d$, eigenvalues $\alpha_i,\beta_j$ over the algebraic closure, and joint generalized multiplicities $w_{ij}$ with row and column sums $r_i,s_j$. Suppose for an integer $n>1$
$$\alpha_i^{(n-1)r_i}=\prod_j\beta_j^{nw_{ij}},\qquad
\beta_j^{(n+1)s_j}=\prod_i\alpha_i^{nw_{ij}}.$$
If any eigenvalue has infinite multiplicative order, $d\ge\pi/\arcsin(1/n)$. In smaller dimension both matrices are quasi-unipotent.

## Why it works

CHECKED. Take a nonzero additive integer character of the finitely generated multiplicative group of eigenvalues. Denote its values by $X_i,Y_j$. On the bipartite multigraph with edge counts $w_{ij}$, the vector with values $\sqrt{n-1}X_i,\sqrt{n+1}Y_j$ has random-walk eigenvalue $\eta=\sqrt{1-n^{-2}}$. Choose a component where it is nonzero.

For any connected loopless undirected multigraph with $D$ edges double each edge into opposite arcs. Along an Euler circuit read the eigenfunction at the $2D$ departures. The sum is zero by degree orthogonality for $\eta\ne1$. The adjacent cyclic product sum divided by the square sum equals $\eta$ because each directed transition occurs once. Fourier expansion on the cycle gives $\eta\le\cos(\pi/D)$. A path of $D$ edges attains this via $\cos(\pi j/D)$ at vertex $j$. Now $D\le d$ gives the claim.

## Limits

The dimension cost comes from integer edge counts. A normalized continuous overlap kernel has no such edge budget. I did not verify all manifold realizations or subsequent field restrictions.

## Tried on

- Yang–Mills (2026-12-29) · ARGUED, failed as a direct cutoff-uniform gap. Even after a finite character truncation with $D$ edges the guaranteed gap $1-\cos(\pi/D)$ tends to zero as $D$ grows. The path shows that an improvement needs structure beyond the count.
