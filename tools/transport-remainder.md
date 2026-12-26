---
name: Choosing transport density to retain an additive remainder
does: Lift an off-diagonal minors bound to a sharp mixed-volume inequality by transporting a density that includes the remainder.
use_when: A pointwise determinant estimate loses a positive summand on integration and one Hessian is still free.
kind: bound
field: Convex geometry and optimal transport
status: proved
checked: CHECKED the minors calculation and density normalization by hand. Smooth transport existence and gradient-image results are cited inputs.
source: https://arxiv.org/pdf/2612.40030 §3.3, Theorem 3.3 and Lemma 3.4, pp. 7–10
found: 2026-12-26
---

## Statement

PROVED. For full-dimensional convex bodies $K,L,M\subset\mathbb R^n$, $1\le j<n$, put $C=\binom nj$, write $V$ for mixed volume normalized to give volume on the diagonal, and use brackets for repetitions. Then
$$C V(K[n-j],L[j])V(K[j],M[n-j])
\ge |K|\left(V(L[j],M[n-j])+(C-1)|L|^{j/n}|M|^{1-j/n}\right).$$
The same inequality holds for positive definite real symmetric matrices with volume replaced by determinant and $V$ by its symmetric polarization $D$. Homothetic bodies show sharpness.

## Why it works

CHECKED. Normalize the first matrix to identity by congruence and the others to determinant one by scaling. Diagonalize the second. Index its principal minors $a_S$ by $j$-sets and the third's complementary minors by $b_S$. Coefficient comparison reduces the matrix claim to $\sum_{S\ne T}a_S b_T\ge C(C-1)$. The product of all $a_S$ is one. For a Cholesky factor of the third matrix each minor dominates the squared product of corresponding diagonal entries by Cauchy–Binet. Their product is at least one. Each factor occurs $C-1$ times, so AM–GM suffices.

Scale the bodies to volume one. CITED convex gradient transport to uniform interiors gives Hessians $H_L,H_M$ with common determinant a smooth positive probability density $\rho$. Mixed discriminants integrate to mixed volumes by the gradient-image theorem for Minkowski sums and coefficient comparison. Choose the third transport **after** the first two, with
$$\det H_K=\frac{D(H_L[j],H_M[n-j])+(C-1)\rho}{V(L[j],M[n-j])+C-1}.$$
CHECKED this has integral one. The matrix bound now contains a constant times $(\det H_K)^2$. Take square roots and integrate, using Cauchy–Schwarz on the product side. Rescale.

## Limits

The powers of volumes depend on $j$. Discarding the off-diagonal terms or transporting the uncorrected density loses the stated remainder. For $n=2$ equality need not mean all three bodies are homothetic.

## Tried on

- Yang–Mills (2026-12-26). ARGUED. A candidate comparison of two blocked Hessians fails directly on gauge zero modes and indefinite directions. First test positivity on a gauge quotient for the whole integration domain. A small-field check alone cannot license the transport.
