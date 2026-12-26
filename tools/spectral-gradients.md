---
name: Reconstruct a compact semisimple algebra from level gradients
does: Recover the adjoint algebra as a linear kernel on finitely many regular spectral samples.
use_when: Exact characteristic functions of linear combinations are known but matrix representatives are hidden.
kind: rigidity
field: Quantum inverse problems
status: proved
checked: Codex checked projection to the measured span, finite rank and the spin-one sample.
source: https://arxiv.org/abs/2612.40167 Supplement §§I–III pp. 6–9, Lemma S2 and Propositions S3–S6
found: 2026-12-26
---

## Statement

PROVED. Let $X(\xi)=\sum_{j=1}^n \xi_j X_j$ for real-linearly independent Hermitian matrices on a finite-dimensional complex space. Assume the span is closed under $-i[X,Y]$, compact semisimple and acts irreducibly. Exact $\operatorname{Tr}(\rho e^{iX(\xi)})$ near zero, for any density matrix $\rho$, determines the Lie algebra up to isomorphism. In any nonempty open region with the maximal number of distinct levels $\lambda_\mu$, stack rows
\[
 M_{(\xi,\mu),(j,k)}=\partial_j\lambda_\mu(\xi)\,\xi_k.
\]
Some finite choice has rank $n^2-n$. At that rank the kernel, read as matrices $A_{jk}$ with commutator bracket, is exactly the adjoint algebra.

## Why it works

PROVED. Ray data recover visible frequencies by uniqueness of finite exponential sums. A missing spectral projection has positive average weight over conjugations by irreducibility and analytic weight, hence is visible on arbitrarily close rotated rays. On a maximal-level patch multiplicities are locally fixed. The gradient equations say the characteristic polynomial has zero derivative along $A\xi$, a polynomial identity extending globally.

CHECKED. For an isospectral flow each diagonal eigenspace block of $X(A\xi)$ vanishes. Divide off-diagonal blocks by eigenvalue differences to write a commutator. Trace orthogonality and closure allow its generator to be projected into the measured span. CITED Dixmier's theorem supplies polynomial coefficients for this tangent vector field on the complexified semisimple algebra. Only constants survive degree one. The centre is zero, so the kernel has dimension $n$ and finite rows span its annihilator. For levels $0,\pm|\xi|$ in three variables, axes and pair sums force precisely skew matrices.

## Limits

Requires exact levels or exact analytic data. No noise margin, no recovery of a distinguished sign of each simple bracket from spectra alone. I did not reprove the invariant-polynomial theorem.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED, open diagnostic for S3(b). At finite truncation test whether a proposed set of observables closes under commutation and separates all energy sectors before inferring a full theory from scalar data. A missing commutator kills this criterion. The lattice operator algebra need not be finite-dimensional and this argument gives no gap.
