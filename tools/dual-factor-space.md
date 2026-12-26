---
name: Finite active space from a residual covariance
does: Bound all optimal factor ranks and describe every minimizer using a single residual second moment.
use_when: A random function in a kernel space has a trace penalty and is observed on a random finite design.
kind: bound
field: Functional statistics
status: proved
checked: CHECKED the saturation argument, dimension estimate and perturbation test by hand.
source: https://arxiv.org/pdf/2612.39817v1 §§2–3, Theorem 3.7, Lemmas A.1–A.2, proof of Theorem 5.1 step 4
found: 2026-12-26
---

## Statement

PROVED. Let $H$ be the separable real reproducing kernel Hilbert space of a measurable positive semidefinite kernel $k$. Take random finite $M\ge1$, design $x=(x_i)_{1:M}$, responses $r\in\mathbb R^M$ and $\kappa=M^{-1}\sum k(x_i,x_i)$ with $\mathbb E[(1+\kappa)\|r\|^2/M]<\infty$. For random $h\in L^2(\Omega;H)$ set $C_h=\mathbb E(h\otimes h)$. Minimize
$$\mathbb E[\|r-h(x)\|^2/M]+2\lambda\operatorname{tr}\sqrt{C_h},\qquad\lambda>0,$$
where division by $M$ is inside the expectation. A minimizer exists and all share the fitted vector $\bar r$. Define $\gamma=\sum_i(r_i-\bar r_i) k(\cdot,x_i)/(\lambda M)$, $L=\ker(I-C_\gamma)$. Then $C_\gamma\le I$, and **all** minimizers are $D\gamma$ with deterministic $D\ge0$ on $H$, range in $L$ and $(D\gamma)(x)=\bar r$ almost surely. Their ranks satisfy
$$\operatorname{rank} C_h\le\dim L\le\operatorname{tr} C_\gamma\le\lambda^{-2}\mathbb E[\kappa\|r\|^2/M].$$

## Why it works

The squared loss fixes the fitted vector by strict convexity. The trace-norm subgradient gives contraction of the dual and equality in its pairing with $h$. CHECKED. Write $h=\sum s_j u_j v_j$ with positive singular values and orthonormal directions in $H$ and $L^2$. Each $\mathbb E[v_j\langle\gamma,u_j\rangle]\le1$ must equal one. Thus $\langle\gamma,u_j\rangle=v_j$ and $u_j\in L$, giving $D=\sqrt{C_h}$. Conversely diagonalize $D$ on $L$ to recover equality. Count unit eigenvalues by trace, apply Cauchy–Schwarz to the kernel sum and use the pointwise ridge residual contraction from (9).

## Limits

The bound can grow as $\lambda^{-2}$. A second moment perturbation of operator norm $\epsilon$ puts each new unit eigenvector within $\sqrt{\epsilon/\delta}$ of $L$ if $C_\gamma\le1-\delta$ on $L^\perp$, by its Rayleigh quotient. This requires a spectral separation. I did not check the full ergodic convergence theorem.

## Tried on

- Yang–Mills mass gap (2026-12-26) — ARGUED. Diagnose slice compression by asking whether residual trace stays bounded at the requested tolerance. Adding arbitrarily many eigenvalues below the detection threshold leaves rank selection unchanged while their sum grows. Without a separate discarded-trace bound this fails for the pressure.
