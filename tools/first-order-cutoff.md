---
name: A first-order block estimate for cutoff bias
does: Control the small eigenvalue error of a truncated square by tails of both singular vectors.
use_when: The compressed square has a boundary leakage term and the large-mode denominators in perturbation theory are unproved.
kind: comparison
field: Spectral approximation of Weyl operators
status: conditional
checked: CHECKED block identity and the conditional Ritz argument below by hand. The cited wall law and eigenfunction decay were not verified.
source: https://hexagonmath.org/2612.09674v1 §7, Order of truncation, and §9, Scope and status
found: 2026-12-29
---

## Statement

PROVED in the paper. For $D=D_0+V$ with Fourier diagonal $D_0$, bounded $V$, finite Fourier cutoff $P$ and $Q=I-P$,
$$PD^*DP-(PDP)^*(PDP)=(QVP)^*(QVP)\ge0$$
on the cutoff space, using the quadratic form for $D^*D$. ARGUED by the paper, with numerical support only for the remainder, that truncating first removes a leading wall term of order $K^{-3}$.

CHECKED conditional refinement here. Let $D_0$ be diagonal with entries tending to infinity in modulus, $P=P_K$ increasing to $I$ through finite Fourier cutoffs, and $D$ fixed. Let $\lambda>0$ be an isolated simple eigenvalue of $D^*D$ with normalized eigenvector $\psi$ and $\chi=D\psi/\sqrt\lambda$. Suppose
$$\|Q\psi\|+\|Q\chi\|=O(K^{-5/2}),\qquad
\|D_0Q\psi\|+\|D_0^*Q\chi\|=O(K^{-3/2}).$$
Then exactly one eigenvalue of $(PDP)^*(PDP)$ is near $\lambda$ for large $K$ (in a sufficiently small fixed interval), and it differs by $O(K^{-4})$.

## Why it works

Work with $H=\left(\begin{smallmatrix}0&D^*\\D&0\end{smallmatrix}\right)=H_0+B$, $z=(\psi,\chi)/\sqrt2$, $\theta=\sqrt\lambda$, and double $P,Q$ on both slots. Then $(PHP-\theta)Pz=-PBQz$, of size $O(K^{-5/2})$. The Rayleigh error numerator is exactly $\langle Qz,(H-\theta)Qz\rangle$, bounded by $\|Qz\|(\|H_0Qz\|+(\|B\|+|\theta|)\|Qz\|)=O(K^{-4})$.

A nearby Ritz value exists by the residual. Bounded Ritz values have normalized vectors bounded in the graph norm of $H_0$ since $P$ commutes with $H_0$ and $B$ is bounded. Compactness of that embedding gives a strongly convergent subsequence. Testing against finite Fourier vectors gives an exact eigenvector in the limit. Two orthogonal vectors in a closed neighborhood containing just $\theta$ would contradict simplicity. Thus the other Ritz values stay a fixed distance away. Their contribution to the Rayleigh error is at most the squared residual divided by that distance. The nearby component has weight $1-O(K^{-5})$. Squaring its Ritz value proves the claim.

## Limits

This argument alone gives fourth order under the stated tails and needs a fixed spectral separation. For the scalar problem on a fixed rectangular grid, [reflected Fourier pairs](reflected-cutoff.md) derives the tails and gains a further power by cancellation.

## Tried on

- Yang–Mills (2026-12-29) · ARGUED. A useful diagnostic if a Wilson transfer approximation is formed by squaring a compressed half-step. Kill the proposal by bounding the discarded half-step norm on the entire excited subspace. One controlled singular pair cannot bound total multiplicity. Using a uniform isolated excitation as an input would risk assuming the desired conclusion.
