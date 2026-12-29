---
name: Forcing a dual to have a basis of complete ultrafilters
does: Uses matrix units and a single summation operator to classify equivariant maps from an unrestricted power into a free module.
use_when: An algebraic dual must retain only finite combinations of evaluations that commute with very large partitions.
kind: algebraic
field: Infinite abelian groups and homotopy theory
status: proved
checked: CHECKED by Codex the null ideal, atomic decomposition, support argument and independence. The paper credits Eda for the underlying method.
source: https://hexagonmath.org/pdf/2612.06486v1 §6.2, PDF pp. 12–13, Lemmas 6.1 and 6.3
found: 2026-12-26
---

## Statement

PROVED. Fix an infinite cardinal \(\mu\), an index set \(T\) of size \(\mu\), a prime \(p\), \(\Lambda=\mathbb Z_{(p)}\) (rational numbers with denominators prime to \(p\)), and the free module \(M=\bigoplus_{t\in T}\Lambda e_t\). Let \(J\) consist of the matrix units \(E_{ij}e_t=\mathbf1_{t=j} e_i\) together with \(\epsilon e_t=e_{t_0}\) for one fixed \(t_0\). For any set \(S\), act pointwise on the full product \(M^S\). Then
\[
 \operatorname{Hom}_{\Lambda,J}(M^S,M)
 =\bigoplus_{\mathcal U}\Lambda\,\mathrm{ev}_{\mathcal U},
\]
where \(\mathcal U\) ranges over ultrafilters on \(S\) closed under intersections of at most \(\mu\) members. Evaluation selects the unique value taken on a member of \(\mathcal U\), which exists since \(|M|=\mu\). In particular only ordinary finite linear combinations of coordinate projections survive if all these ultrafilters are principal.

## Why it works

CHECKED. Matrix units force the output coordinate at \(t\) to be \(\psi(m_t)\) for a single linear map \(\psi:\Lambda^S\to\Lambda\) and input coefficient functions \(m_t\). For every pointwise finite family the output has finite support, and commuting with \(\epsilon\) gives \(\psi(\sum_t m_t)=\sum_t\psi(m_t)\). Apply this in particular to disjoint supports.

Declare a set null if every function supported on it maps to zero. Disjointize at most \(\mu\) null sets, then split an arbitrary function on their union into those pieces. The displayed identity shows that the union is null. There cannot be infinitely many disjoint nonnull sets, since a countable selection with a witnessing function on each would give infinitely many output coordinates.

Split nonnull sets into two nonnull parts whenever possible, starting with \(S\). Infinitely many splits would yield an infinite nested path through the binary splitting tree, hence infinitely many disjoint nonnull siblings. Thus finitely many atoms \(B_i\) remain (none for the zero map). A set \(D\) is in \(\mathcal U_i\) exactly when \(B_i\setminus D\) is null. Atomicity gives an ultrafilter, and closure of the null ideal gives completeness. Every coefficient function is constant on each atom modulo null sets. Consequently
\(\psi=\sum_i\psi(\mathbf1_{B_i})\mathrm{ev}_{\mathcal U_i}\).
Conversely evaluation commutes with all the operators. In any finite list of distinct ultrafilters isolate one by intersecting finitely many sets separating it from each other one. A single basis vector times that indicator proves linear independence.

## Limits

The codomain has finite support, while the domain allows all functions. Replacing either by a different completion requires a new support argument. The summation operator enforces the interchange with a pointwise finite sum. No existence of nonprincipal complete ultrafilters is asserted. See [operator graphs](operator-graphs.md) for passing to ordinary group homomorphisms.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED no direct use. A positive continuum limit requires tightness and consistent local observables. This support rigidity uses a discrete free target and imposes no quantitative estimate on measures.
