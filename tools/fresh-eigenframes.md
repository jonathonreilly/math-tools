---
name: Cavity coupling by fresh eigenframes
does: Couples two Haar interactions of different sizes while moving only a fixed-dimensional subspace and retaining conditional Gaussian limits.
use_when: Adding coordinates to an invariant matrix destroys the old spectrum under ordinary compression.
kind: construction
field: Spin glasses and random matrices
status: proved
checked: CHECKED by Codex by dimension counting, conditional rotation invariance and projection covariance. No uniform exponential-moment claim.
source: https://github.com/openai/math/blob/25d68c071b/preprints/All-temperature-pressure-for-orthogonally-invariant-Ising-spin-glasses-September-25-2026/paper.pdf §6, coupling of interactions and fresh frames
found: 2026-12-22
---

## Statement

**PROVED.** Fix \(m\) real eigenvalue labels \(\lambda_a\) with positive rational proportions \(\rho_a\) summing to one. Keep labels separate even for ties. Fix \(n\) with \(s_a=n\rho_a\) integral. Along a progression let \(\sum k_a(N)=N,\ k_a(N)/N\to\rho_a,\ k_a(N+n)=k_a(N)+s_a\). Couple Haar orthogonal decompositions with these ranks at sizes \(N,N+n\) and their interactions \(J=\sum_a\lambda_a P_a\).

For sufficiently large \(N\) the interactions agree off a space consisting of \(d=(m-1)n\) orthonormal axes in the old coordinates and the \(n\) new coordinates. Write \(y\) for the old spin's projections on the axes, \(\epsilon\) for new spins. The exact increment of the exponent \(\sigma^T J\sigma/2\) is
\[
 \tfrac12 y^T(A_N-A_0)y+y^TL_N\epsilon+\tfrac12\epsilon^TC_N\epsilon .
\]
Here \(A_0\) lists \(n-s_a\) copies of each label. The full block \([A_N,L_N\,;\,L_N^T,C_N]\) converges in probability to \(\bigoplus_a\lambda_a I_n\) conjugated by an orthogonal matrix with final column blocks \(\sqrt{\rho_a}I_n\) and a fixed complementary frame.

Given the old projectors, the special axes in each group are independent uniform frames across groups. For a fixed finite collection of old spin vectors of norm \(\sqrt N\), drawn independently of these frames conditional on the projectors, put \(Q^a_{ij}=\sigma_i^TP_a\sigma_j/N\). Along any joint overlap limit the projected vectors over replicas converge jointly with the overlaps to independent centered Gaussian vectors per axis conditional on the limiting overlaps, with covariance \(Q^a/\rho_a\). All fixed positive moments are uniformly bounded.

## Why it works

**PROVED, CHECKED.** Start with the bigger decomposition. Let \(E\) embed new coordinates and \(M_a=E^TP_a^+E\). The frames \(P_a^+E M_a^{-1/2}\) are mutually orthogonal and span \(mn\) dimensions almost surely. In these coordinates \(E\) is the stacked \(M_a^{1/2}\). Complete the stack continuously near its limit, for example by projecting the target complement and orthonormalizing. The complement lies in the old space. Retain the other \(k_a(N+n)-n\) axes in group \(a\) and add \(n-s_a\) special ones, restoring exactly \(k_a(N)\). Conditional rotations of the old coordinates give Haar law, then within-group rotations give the frame law.

An unnormalized Gaussian axis with covariance \(P_a/k_a(N)\) gives exactly \(NQ^a/k_a(N)\). The fixed frame's Gram correction tends to the identity. Sphere moments control the tails for each fixed power.

## Limits

Fixed \(m,n\), macroscopic groups and conditional freshness matter. Reusing perturbations that reveal the selected axes can bias the projections. Polynomial moments do not justify passage through an unbounded quadratic exponential. The paper first restricts the cavity tests, then removes the cutoffs.

## Tried on

- **Yang–Mills (2026-12-22) · ARGUED, failed for a direct transplant.** Doubling a torus changes a growing interface. Its Wilson action has no free Haar frame in each transfer eigenspace conditional on the old spin law. Check whether rotating two boundary modes preserves the interaction with all remaining plaquettes. A single changed mixed term defeats the required symmetry.
- **Finite-rank perturbations of invariant spin glasses · ARGUED.** Separate genuinely macroscopic groups first. A rank-one spike fails the frame central limit argument.
