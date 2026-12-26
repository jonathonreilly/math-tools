---
name: Recovering a decay subspace by testing both variables
does: Identify a mode modulo lower terms from two expansions of the same kernel on a subsequence.
use_when: One-sided subtraction leaves products whose other factor is too irregular to estimate.
kind: decay-and-gaps
field: Dynamical rigidity
status: proved
checked: CHECKED by hand the finite-dimensional separation, cost dependence and reverse inclusion. No verification of the geometric expansion.
source: https://hexagonmath.org/2612.08108v2 §§3.6, 4.1–4.3, especially the bounded functionals and last comparison
found: 2026-12-26
---

## Statement

PROVED in the orbit setting. CHECKED abstraction. On an unbounded sequence of integers let the same real kernel on $Y\times Z_n$ have two descriptions, unprimed and primed,
$$T_n=P(y)^t A_n Q_n(z)+H_n(y,z)+R_n(y,z),\qquad \|R_n\|_\infty\le C e^{-(\lambda+\delta)n},\quad\delta>0.$$
In both, $H_n$ is a finite sum of products $f(y)g(z)$ with $f\in I$ or $g\in J_n$, for common finite-dimensional spaces $I,J_n$. The fixed finite list $P$ is independent modulo $I$. For each coordinate $j$ there is a functional $k_{n,j}$ formed of point evaluations with sum of absolute coefficients at most $B_n$, killing $J_n$ and sending the vector $Q_n$ to $e_j$. The list lengths are fixed within each representation. For every fixed $v\ne0$ assume
$$B_n e^{-(\lambda+\delta)n}=o(\|A_n^t v\|).$$
Require these conditions separately for the primed description. Then the spans of $P$ and $P'$ in functions modulo $I$ coincide, including their dimensions. A polynomially growing cost is allowed for modes of size $e^{-\lambda n+o(n)}$.

## Why it works

CHECKED. If some $P'$ component is outside $I+\mathrm{span}(P)$, take a fixed combination $\ell$ of evaluations killing that space with $v'=\ell(P')\ne0$. Such evaluations span the dual on a finite-dimensional space of functions because their common kernel is zero. Apply $\ell\otimes k'_{n,j}$ to the identity. Every product in both $H$ terms dies, even if its other factor is huge. Each entry of $(A'_n)^t v'$ is bounded by $2C\|\ell\|_1 B'_n e^{-(\lambda+\delta)n}$, a contradiction. Reverse the roles.

PROVED. For orbit returns the paper selects a compact positive-measure set with continuous data and constant ranks. Invert a nonzero evaluation minor locally and take a finite cover. Ergodic returns supply the common subsequence. This lets the argument run successively through Lyapunov weights.

## Limits

ARGUED. Equality up to the same remainder works. A component invisible at every right test invalidates the hypothesis. A coefficient cost of order $e^{\delta n}$ can hide a whole leading mode. This identifies subspaces, with a change of basis still free.

## Tried on

- Yang–Mills mass gap (2026-12-26) · ARGUED, open. For a proposed identity between two families of cylinder kernels, quotient vacuum and known slower products on both boundaries. First compute the least singular value of a right-boundary overlap matrix after quotienting, at fixed physical separation as the cutoff falls. A zero from a missing symmetry sector, or an inverse norm consuming the remainder, kills this route. No such all-field identity follows from a scalar correlator.
- Higher-dimensional marked length spectrum rigidity (2026-12-26) · PROVED in the paper for the regularity step. ARGUED, open for the remaining geometric comparison.
