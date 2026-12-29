---
name: The rank threshold for Gaussian overlap in a random plane
does: Decide exactly when the equal-volume ball maximizes an averaged many-point intersection.
use_when: Several correlated displacements live in one shared random subspace, making the joint density singular.
kind: comparison
field: Rearrangement and spectral geometry
status: proved
checked: Codex checked the rotation swap and derived the counterexample exponent by volume scaling
source: https://mathpreprints.org/LTHJV.NZZDV/v1.pdf Theorem 3.1, pp. 4–5
found: 2026-12-26
---

## Statement

PROVED. Let \(U\subset\mathbb R^d\) be open with finite positive volume. Take \(x\) uniform in \(U\), independently a Haar random \(p\)-plane, and, conditional on the plane, centered jointly Gaussian vectors \(Z_1,\ldots,Z_r\) in it, independent of \(x\), with covariance blocks \(Q_{ij}I_p\) in orthonormal coordinates. Here \(1\le p\le d,\ r\ge1\), \(Q\) real symmetric positive semidefinite. Set \(J(U)=P(x+Z_i\in U\ \forall i)\). For \(p<d\), \(J(U)\le J(B)\) for the equal-volume ball for **all** such sets iff \(\operatorname{rank}Q\le d\). For \(p=d\) it holds at every rank.

## Why it works

PROVED. At admissible rank factor \(Q\) as the Gram matrix of \(a_i\in\mathbb R^d\). Write \(P\) for the random projection and \(G\) for an independent square standard Gaussian matrix. The displacements are \(PGa_i\). CHECKED. Both \(PG\) and \(GP\) have bi-orthogonally invariant laws by simultaneous conjugation of the projection and rotation of \(G\). Transposition gives the same singular values in law. Averaging any test over both orthogonal groups gives the same expectation. Swap the **whole matrix** before conditioning on \(P\). Now \(GPa_i\) are scalar combinations of independent full-dimensional Gaussian columns. CITED Brascamp–Lieb–Luttinger rearranges the copies of \(1_U\) together while preserving the Gaussian factors. At \(p=d\) start with as many columns as needed.

CHECKED converse scaling. Take \(h=\operatorname{rank}Q>d,\ k=d-p\). At covariance \(sQ\) multiply the probability by \(s^{ph/2}\) and let \(s\to\infty\). On bounded regions the \(h\) independent-coordinate displacement density after scaling tends to a positive constant. The unit ball gives a bounded result. Take an ellipsoid with \(p\) axes \(L\), others \(b=L^{-p/k}\). Planes of slope \(O(b/L)\) cost \((b/L)^{pk}\), offsets cost \(b^k\), and the initial position plus \(h\) free displacements in a small fixed fraction of the long section give \(L^{p(h+1)}\). Their product grows as \(L^{p(h-d)}\). Shrink that fraction to accommodate the finitely many dependent vectors. Choose \(L\) then \(s\) large and scale both domains by \(s^{-1/2}\).

## Limits

The swap is unconditional. It does not justify rearrangement on each plane. A sampled Brownian bridge at distinct interior times has full time rank. In particular one cannot take arbitrarily many samples at fixed \(d\). The later Airy estimates were not checked.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED No direct use seen. A Gaussian approximation to the gauge field is shared with an abelian comparison and does not account for interacting holonomies.
- Dirichlet Pólya conjecture (2026-12-26) · ARGUED open beyond the paper's ranges. The first test for any discretization is the rank of its sampled covariance.
