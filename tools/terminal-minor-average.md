---
name: Averaging terminal contractions by exterior powers
does: Replace an orbit of spanning-tree counts by one elementary symmetric polynomial of a resistance matrix.
use_when: A random replacement identifies blocks of sites of prescribed sizes in an unknown network.
kind: counting
field: Spanning trees and electrical networks
status: proved
checked: CHECKED here, the forest coefficient, the trace normalization and the two-site limit.
source: https://arxiv.org/pdf/2612.39953 §4.2, (8)–(9), Lemma 4.2 and §5.1 (12)–(13), pp. 13–17
found: 2026-12-26
---

## Statement

**PROVED.** Let \(F\) be a finite connected bridgeless graph with \(n\ge2\) distinct terminals and spanning-tree count \(B(F)\). On the Euclidean space \(V=\mathbf1^\perp\subset\mathbb R^n\) take the quadratic form \(\Omega\) of the inverse grounded graph Laplacian on currents supported on the terminals (delete the grounded coordinate after embedding the currents). For a partition \(\pi\) with \(j=n-|\pi|\), average over uniformly permuting the terminals. With loops ignored in tree counts,
\[
 \mathbb E_\sigma B(F/\sigma\pi)
 =B(F)\frac{\prod_{P\in\pi}|P|}{\binom{n-1}{j}}e_j(\Omega).
\]
Here \(e_j\) is the elementary symmetric function of the eigenvalues. Add a new hub and one two-edge path to each terminal, using distinct new internal vertices. In a uniform spanning tree, the number of fully included paths minus one has the law of a sum of independent Bernoulli variables with parameters \(\lambda_i/(2+\lambda_i)\), where \(\lambda_i\) are those eigenvalues.

## Why it works

**CHECKED.** Add a formal weighted tree on each block, incidence columns \(C\). In the matrix-tree determinant, taking the coefficient using every added edge selects exactly the contracted trees. Factoring the original Laplacian gives \(B(F)\det(C^t\Omega C)\). The squared length of the wedge of the columns is \(\det(C^t C)=\prod_P|P|\) by counting row deletions in each tree. Average its rank-one operator on \(\bigwedge^j V\). **CITED** irreducibility of exterior powers of the standard symmetric-group representation gives scalar trace divided by dimension (the paper also gives a direct coordinate proof). Pair with \(\bigwedge^j\Omega\).

**PROVED.** Selecting \(j+1\) complete arms identifies their endpoints and every remaining intermediate vertex has two attachment choices. Thus the generating polynomial before normalization is \(n2^{n-1}B(F)\det(I+z\Omega/2)\). At two sites \(2\lambda_1\) is the effective resistance, as the incidence vector has squared length two.

## Limits

**ARGUED.** Averaging is over every permutation. With different terminal types the exterior-power representation can split. I did not verify the computer-generated mixed-type rows. The Bernoulli variables describe the count, not independence of the original paths.

## Tried on

- **Yang–Mills (2026-12-26), ARGUED, untested.** Test a Gaussian boundary approximation after removing constant gauge modes. Compare the permutation orbit of a small face with full symmetrization. Missing permutations or nonquadratic boundary terms prevent using the scalar identity directly.
