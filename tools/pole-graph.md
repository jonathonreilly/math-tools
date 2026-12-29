---
name: Continuing a cluster of poles as a graph
does: Extends matrix data through moving or coalescing simple poles while retaining the total multiplicity.
use_when: Individual eigenvalue labels branch but the residue factors keep full rank.
kind: algebraic
field: Complex analysis and lattice correlations
status: proved
checked: Codex verified the plane dimension, determinant order and stability under splitting. Spectral counts are inputs.
source: https://doi.org/10.5281/zenodo.25646182 §3.1–3.3, pp. 4–5, especially (3.2)
found: 2026-12-27
---

## Statement

**PROVED** Locally let \(H,U,V,Q\) be holomorphic matrices of sizes \(N\times N,N\times d,d\times N,d\times d\). Suppose \(U\) is injective and \(V\) surjective throughout, and \(\det Q\) is not identically zero. The graph of \(H+UQ^{-1}V\) extends as a holomorphic \(N\)-plane in \(\mathbb C^{2N}\), given by
\[
\{(v,Hv+Ua): Vv=Qa\}.
\]
The determinant of projection onto the first factor, in any local holomorphic frame, is \(\det Q\) times a holomorphic unit. In particular \(Q=qI_d\) gives order \(d\) across a smooth coordinate \(q=0\). Locally uniform convergence of all four blocks to data of the same ranks implies locally uniform convergence of the planes even at split poles.

## Why it works

**CHECKED** Take a holomorphic right inverse \(R\) of \(V\) via a fixed invertible minor. Parameterize by \(v=w+RQa,\ w\in\ker V\). If the output pair vanishes, \(Ua=0\), hence \(a=w=0\). The first projection in the basis \((\ker V,R)\) is block diagonal with blocks \(I,Q\). The minor and the frame remain valid under small perturbations. A rank-\(d\) residue along \(q=0\) factors by a minor there. Extend the factors constantly in the normal variable and absorb the divisible difference in \(H\).

**PROVED** For the angular application the paper places all nearby planes over a common holomorphic complement, continues the small matrix differences from coordinate strips by Fourier inversion, and only then takes the meromorphic quotient. **CITED** Cartan's theorem B supplies the complement.

## Limits

**CHECKED** If a residue loses rank, uniform graph convergence can fail. For \(F_n(z)=1/(nz)\) all graphs are vertical at zero while the limiting regular graph is horizontal. Real-axis convergence alone is inadequate. I did not verify the upstream particle counts or all uniform tail estimates.

## Tried on

- **ARGUED** Yang–Mills (2026-12-27), no direct gap use. To continue a putative glueball multiplet first test full rank of the matrix of probe overlaps through degeneracies. No such isolated band is given.
