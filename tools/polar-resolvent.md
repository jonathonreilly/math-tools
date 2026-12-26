---
name: Resolvent extraction of a framed moment equation
does: Replace a differential operator with finite polar support by a pair of matrices and a framing covector, even at colliding points.
use_when: Taking residues at individual eigenvalues would require splitting a nonreduced support polynomial.
kind: algebraic
field: Hodge moduli and Calogero–Moser spaces
status: proved
checked: Codex checked the local pushout, coefficient recurrence and commutator sign, including lambda zero.
source: https://arxiv.org/pdf/2612.40665#page=81 §6.4, Lemma 6.29, Proposition 6.30, (6.75) and §6.5 (6.98)–(6.99)
found: 2026-12-26
---

## Statement

**PROVED** in a support chart. Let \(A\) be a commutative complex algebra, \(R=A[z]\), \(V\) finite projective over \(A\) of constant rank \(d\ge1\), \(zv=Xv\), \(P=\det(zI-X)\). Fix \(\iota\in V,\ \lambda\in A\). Write
\[
 B=(V\oplus P^{-1}R)/\{(f(X)\iota,-f): f\in R\},
\]
with inclusions/maps \(\kappa,\rho\) of the two summands, \(P^{-1}R=\{h/P:h\in R\}\). Suppress the differential \(dz\). An \(A\)-linear map \(\delta:V\to B\) obeys
\(\delta(fv)=f\delta(v)+\lambda\kappa(f'(X)v)\)
exactly when it has the unique form
\[
 \delta(v)=-\kappa(Yv)-\rho(j(zI-X)^{-1}v),
 \qquad [X,Y]+\iota j=\lambda I
\]
for \(Y\in\operatorname{End}_A(V),\ j\in V^\vee\), with \([X,Y]=XY-YX\).

## Why it works

**CHECKED.** Project \(-\delta\) to the polar quotient \(P^{-1}R/R\). This is \(R\)-linear, so its proper fraction representatives satisfy \(c(Xv)=zc(v)\bmod R\). If \(j(v)\) is the coefficient of \(z^{-1}\) at infinity, the coefficient of \(z^{-l-1}\) must be \(j(X^lv)\). The monic denominator makes the Laurent expansion injective, giving the resolvent without choosing eigenvalues. Its exact defect is \(c(Xv)-zc(v)=-j(v)\). Subtraction leaves a unique regular vector since \(\kappa\) is injective. Applying the Leibniz identity to \(z\) gives the displayed sign and implies it for all polynomials by induction.

## Limits

The rank-\(n\) reconstruction also needs \(\sum_{k=0}^{n-1} A[X]Y^k\iota=V\). The paper reconstructs a lattice of relations using \(T_0=P^{-1}\), \(T_{k+1}=-D_{\lambda,z}T_k-c(Y^k\iota)T_0\) in the algebra of operators with \([D_{\lambda,z},f]=\lambda f'\). The local matrix equation by itself does not prove the global equivalence or compatibility of symplectic forms. The full descent proof was not checked.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED, failed as a spectral separation estimate. At \(\lambda=0\), \(Y=0,\ j=0\) permit arbitrary \(X\), including coalescing eigenvalues even with cyclic \(\iota\). Resolvent bookkeeping gives no bound on spectral spacing.
- Quantum geometric Langlands (2026-12-26) — untested local input for quantizing separation of variables with colliding support.
