---
name: Random polynomial multipliers and common denominators
does: Test many fixed rows with one random combination and bound the chance of long agreement without a common low-degree denominator.
use_when: Counting agreement sets individually wastes probability and accepting rational fits is useful.
kind: local-to-global
field: Algebraic coding theory
status: proved
checked: CHECKED by Codex by dual interpolation, rank counting and the finite-divisor argument. The general grouped-seed extension was not checked.
source: https://github.com/anthropics/crypto-notes/blob/a9d52cd52f439085d5bcb306a8c318cd258878e9/notes/000012-pq-zcash/notes/short-proofs/reed-solomon-polynomial-multipliers.md#2-the-basic-theorem §§2–3 Theorem 1, §6 counterexamples and §10 scope
found: 2026-12-22
---

## Statement

**PROVED**, Theorem 1. Let \(B\subseteq K\) be finite fields, \(Q=|K|\), \(\Omega=\bar K\), and \(D\subseteq B\) have \(n\) points. Fix \(w,k\ge1,r\ge0,\rho=r+1,N=k+r,A_0=N+\rho\), and \(A_0\le A\le n\). Fix words \(U_1,\ldots,U_w:D\to B\) and offset \(U_0:D\to K\) before sampling. Draw \(z_i\in K[X]_{<\rho}\) either

- with all coefficients independently uniform, \(\eta=1/Q\), or
- in a fixed basis \(b_0,\ldots,b_r\) as \(z_i=\sum_j \xi_j\alpha_j^{i-1} b_j\), with all \(2\rho\) seeds independent uniform in \(K\), \(\eta=w/Q\).

Except with probability at most
\[
 \eta^\rho\binom{n}{A_0}\Big/\binom{A-\rho}{N},
\]
the following holds simultaneously for every set \(S\) of at least \(A\) points where \(U_0+\sum z_iU_i\) agrees with **some** polynomial of degree \(<N\), allowed to depend on the draw. Each \(\Omega\)-linear combination \(V\) of the rows admits a nonzero \(H\in\Omega[X]_{\le r}\) with \(HV\) polynomial of degree \(<N\) on \(S\). For independent coefficients, a Lagrange basis at distinct nodes in \(K\), or \(A\ge k+3r\), there is one such \(H\) over \(B\) for all rows, with numerators over \(B\) and unique rational functions.

## Why it works

On \(T\) of size \(A_0\) put \(Z=\prod_{x\in T}(X-x)\), \(\Lambda_i(f)=\sum_{x\in T} f(x)U_i(x)/Z'(x)\). The checks indexed by \(f\) of degree \(<\rho\) take the leading interpolation coefficient of a product. They kill degrees \(<N\) and span the dual checks by dimension. The agreement equations have left sides \(\sum_i\Lambda_i(z_if)\). With independent coefficients a rank defect gives \(f\ne0\) annihilating every multiplier in every row, exactly a common denominator. Otherwise the probability is \(Q^{-\rho}\).

For the second draw condition on the \(\alpha_j\). Consistency costs at most \(Q^{-\rho}\) times the size of the left kernel. For a given \(f\) let \(J\) be the basis indices for which all \(\Lambda_i(b_j f)\), \(i>0\), vanish. Each other index costs at most \((w-1)/Q\) by root counting. If one combination has no denominator, its product pairing is nonsingular, hence imposing \(J\) leaves dimension at most \(\rho-|J|\) by orthogonality, even after extending scalars. Summing over \(J\) gives \((w/Q)^\rho\). For a Lagrange basis, the span indexed by \(J\) is the product vanishing off \(J\) times the space of degrees below \(|J|\). A higher kernel dimension would give a common denominator by [shift growth](shift-growth.md).

On a large bad set the shifts of the vector of rows, or of the offending combination, by \(1,X,\ldots,X^r\) are independent modulo degrees \(<N\). Apply [witness multiplicity](witness-multiplicity.md) with \(\nu=\rho\), then Markov's inequality. This pays for all responses at once.

**CHECKED.** With \(k+3r\) points, clear three denominators to show the rational fit is linear in the combination coefficients. The difference has degree \(<k+3r\) and vanishes there. For each combination take the ideal of multipliers clearing its rational fit to a polynomial **and** giving the correct product at every sample. Its monic generator divides both the original short denominator and the product of the individual row denominators. It remains admissible by degree subtraction. Finitely many divisors therefore suffice. For each of degree \(\le r\), combinations it fits form a linear subspace. An infinite field cannot be covered by finitely many proper subspaces. Descend the resulting common linear system to \(B\) by taking a basis component with nonzero denominator.

## Limits

A zero of \(H\) can conceal an arbitrary sample value. The conclusion is a multiplied equality. On a domain avoiding the roots of a degree \(r\) polynomial \(H\), a row \(1/H\) with zero offset passes whenever \(H\mid z_1\), probability \(Q^{-r}\) for uniform coefficients. Independent seeds matter. Section 6 gives a failure of the common conclusion at \(k+3r-1\) in the general powers setting. No claim here about the subsequent protocols.

## Tried on

- **Yang–Mills (2026-12-22) · ARGUED.** No direct use. Exact finite-field agreement cannot control real partition functions or a near-zero denominator.
- **Reed–Solomon list decoding beyond the Johnson radius · ARGUED.** Try to force shared poles among many competing restrictions. A family with pairwise small agreement intersections defeats the common-set premise.
