---
name: A fixed state space for arbitrarily long operator words
does: Encode total spectral energy and a word coefficient in a single state with fixed marginals.
use_when: One has completely positive shifts and a uniqueness identity at zero energy but no rate uniform in word length.
kind: local-to-global
field: Modular theory
status: proved
checked: Codex checked the positivity recursion and compact cutoff argument by hand.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Expected-amenable-subalgebras-preserving-core-commutants-September-23-2026/Expected-amenable-subalgebras-preserving-core-commutants-September-23-2026.pdf §§2, 4–5, spectral shifts and iterated kernel
found: 2026-12-22
---

## Statement

PROVED in the paper's setting. Here is the kernel with its inputs exposed. Work in $L^2(M,\varphi)=\mathcal H$ for a faithful normal state, vector $\Omega$, left and right actions $\lambda,\rho$, modular log $X_M$. Let $N,B\subset M$ be unital modular-invariant von Neumann algebras with state-preserving expectations such that $E_B|_N$ and $E_N|_B$ are the scalar state. Put $H=\overline{N\Omega}$, $K=\overline{B\Omega}$, $e_N=P_H$, $X=X_M|_H$. Let $\gamma_s$ be a state-preserving continuous action on $B$, implemented on $K$ by $W_s=e^{isY}$. Assume unital completely positive maps $\theta_s$ on $\mathcal B(\mathcal H)$ fix $e_N,\rho(M)$ pointwise, send $\lambda(x)$ to $\lambda(\gamma_s E_B(x))$ and $f(X_M)$ to $f(X_M-s)$ for $f\in C_0(\mathbb R)$.

Take $U=L^*R$ where $L(x\Omega\otimes a\Omega)=ax\Omega$, $R(x\Omega\otimes a\Omega)=xa\Omega$ for $x\in N,a\in B$. The scalar restrictions make both maps isometries. For $n\ge1$ and real $d_0,\ldots,d_n$, take $S_n=\sum_{j=1}^n X_j$, $d=\sum d_j$, $C=W_{d_n}U_n W_{d_{n-1}}\cdots W_{d_1}U_1W_{d_0}$ with $U_j$ acting on slot $j$ and the common $K$, as in [repeated spectral tests](repeated-spectral-tests.md). Every unit $\xi\in H^{\otimes n}$ gives a state $\Phi$ on the **same** $\mathcal B(\mathcal H)$ with both marginals $\varphi$, $\Phi(e_N)=1$, and
\[
 \Phi(f(X_M))=\langle f(S_n+d)\xi,\xi\rangle,\qquad
 \Phi(\lambda(b^*)\rho(a_+))=\langle C(\xi\otimes a\Omega),\xi\otimes b\Omega\rangle
\]
for $b\in B$ and modular-analytic $a\in B$, $\Omega a_+=a\Omega$, $a_+=\sigma_{i/2}(a)$.

## Why it works

Compute a kernel on input and test tensors with labels $x_j,y_j\in N$. Start $T_n=\theta_{-d_n}(T)$ and recurse $T_{j-1}=\theta_{-d_{j-1}}(y_j^*T_jx_j)$. Evaluate at $\Omega$. CHECKED. Finite matrices stay positive by diagonal sandwich and complete positivity. The identity yields the tensor Gram matrix, so the kernel extends boundedly. The right action and $e_N$ pass through by the multiplicative domain. The left marginal reduces by the two scalar restrictions. Running the mixed test backwards gives precisely the adjoints of the word factors.

The shift rule extends to exponentials by multiplying first by $C_0$ cutoffs with dense ranges. The recurrence then gives $e^{it(S_n+d)}$. To recover continuous functions despite possible nonnormality, use a dense family of tensors whose labels shift spectral support by at most $L_j$ (smooth compact frequency filters). At radius $R>\sum|d_j|+\sum L_j$ the outside spectral projection has zero diagonal kernel, since the zero interval shrinks by at most these transfers and still contains zero at $\Omega$. Positivity handles cross terms. Approximate by exponentials on that compact interval only.

## Limits

CITED additional input in §2 for the relative bicentralizer. At energy zero the mixed states agree with the vector state on $B$ times its right action. This gives uniformity by weak-star compactness after recentering the final shift. The kernel alone implies no uniqueness. The existence of the required shifts was not independently checked.

## Tried on

- Yang–Mills (2026-12-22) — ARGUED, no direct application yet. Try a common state space for slab products only if the two boundary marginals survive every gluing exactly. Compute a two-slab marginal first. A dependence on boundary data defeats this implementation.
