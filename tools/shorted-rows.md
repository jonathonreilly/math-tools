---
name: A common bound for projected positive matrices
does: Control all projected rows by a shorted parallel sum which is also bounded by the observed aggregate.
use_when: Rare conditional states are individually dominated before compression but tests only see a weighted mixture.
kind: comparison
field: Operator inequalities and quantum control
status: proved
checked: CHECKED by Codex by completing the square and restricting all inverses to the actual support
source: https://doi.org/10.5281/zenodo.25655941 §§7.2–7.3, equations (57)–(63), pp. 11–12
found: 2026-12-26
---

## Statement

PROVED (finite-dimensional form). Take finite families of matrices 0≤B_ij≤ρ on a common Hilbert space, orthogonal projections P_i, γ>0, and A_i=Σ_j p_ij B_ij with p_ij≥p>0. Set B′_ij=P_i B_ij P_i, A′_i=P_i A_i P_i, L_ij=(I−P_i)B_ij(I−P_i) and
\[
ρ'=(1+γ)ρ+(1+1/γ)\sum_{ij}L_{ij}.
\]
There exist τ_i supported in ran P_i with
\[
 B'_{ij}\le(1+γ)τ_i,\qquad τ_i\le ρ',\qquad τ_i\le A'_i/(γp).
\]
Moreover tr(ρ′−ρ)≤γ trρ+(1+1/γ)Σ_i tr((I−P_i)A_i)/p.

## Why it works

CHECKED. Apply the two-term square inequality to √B P=√B−√B(I−P) to get B′≤ρ′. Set C_i=Σ_j B′_ij. On S=supp C_i use the largest positive operator D≤ρ′ supported there. Its form on v∈S is inf over z⊥S of ⟨v+z,ρ′(v+z)⟩, a squared distance. Each B′≤D and D is positive definite on S since the rows sum to C_i. For S≠0 take τ_i=(D^{-1}+γC_i^{-1})^{-1} there, zero elsewhere. Its form is the infimum over x+y=v of D[x]+C_i[y]/γ. Replacing both matrices by any one B′ lowers this to B′[v]/(1+γ). Taking a zero summand gives each upper bound. The leakage trace estimate follows by summing the mixture inequality.

## Limits

Compression need not preserve domination by ρ. The leakage and inverse minimum weight are real costs. The statement controls each row separately. It does not assert Στ_i≤ρ′. I did not verify the source's estimates of bin probabilities.

## Tried on

- Yang–Mills (2026-12-26), ARGUED. A possible test for invariant transfer blocks grouped by a finite coarse measurement. Compare the trace discarded outside the testing subspaces to the smallest retained bin probability before applying the bound. If the quotient grows under refinement the estimate cannot pay for the discarded states. No such control established.
