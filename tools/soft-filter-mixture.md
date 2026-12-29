---
name: Reweighting separable comparisons by the observed likelihood
does: Combines branchwise trace estimates into one separable operator before a mixture of commuting filters, without a factor for the number of branches.
use_when: There is a common record with local spectral cutoffs and each branch is well approximated only after filtering.
kind: comparison
field: Quantum information
status: proved
checked: Codex checked the likelihood cancellation and projection error by hand.
source: https://doi.org/10.5281/zenodo.25648073 §8.5, pp. 7–8, final step of Theorem 8.1(D3).
found: 2026-12-26
---

## Statement

PROVED (finite-record form of the comparison step). On a finite tensor product let \(A_a\) be commuting Hermitians, each a sum of single-factor terms. Let \(\pi\) be a finite probability vector, \(Q=\sum_a\pi_a e^{A_a}\), \(\omega_y\ge0,\ \rho=\sum_y\omega_y,\ \operatorname{Tr}\rho e^{A_a}=1\). Assume separable positive \(\sigma_{a,y}\) with
\[
 \sum_y\|\sigma_{a,y}-e^{A_a/2}\omega_y e^{A_a/2}\|_1\le\eta
\]
for each \(a\). For product projections \(P_y\) commuting with every \(A_a\), require \(\|(A_a-h_{ay}I)P_y\|\le\delta\) for real \(h_{ay}\) and \(\sum_y\operatorname{Tr}[(I-P_y)\sqrt Q\omega_y\sqrt Q]\le t\). Then some separable positive \(S\) satisfies
\(\|\sqrt Q(\rho-S)\sqrt Q\|_1\le e^{2\delta}\eta+2\sqrt t\).

## Why it works

CHECKED. Set \(H_y=\sum_a\pi_a e^{h_{ay}}\). Sum the local congruences \(e^{-A_a/2}P_y\sigma_{a,y}P_y e^{-A_a/2}\) with weights \(\pi_a e^{h_{ay}}/H_y\) over all \(a,y\). They are separable. After weighting, the squared operator norm of the multiplier is at most \(e^{2\delta}H_y e^{-h_{ay}}\), canceling the dangerous ratio. The true terms collapse to the projected mixture. For each positive weighted block \(B\), factor through \(\sqrt B\) on the two sides of \(B-PBP\) to get cost at most \(2\sqrt{\operatorname{Tr} B\,\operatorname{Tr}(I-P)B}\), then sum by Cauchy–Schwarz.

## Limits

The record must come from the same unfiltered ensemble. Distinct good decompositions for different tests do not suffice. PROVED in §8 under additional line-field budgets using sequential Gaussian measurements on a purification. CITED there are single-filter locality estimates from a companion paper, which I did not check. The argument does not cover general joint filters.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED, untested. For a positive mixture of cut weights try recording boundary observables before choosing the cut. Reject if the necessary \(\delta\) grows with seam area while the error decays only with distance. No source of the requisite comparisons seen.
- Thermal triviality of noncommuting two-dimensional spin systems (2026-12-26) — PROVED for this comparison under the stated hypotheses. ARGUED, open for the general corner weights. Test factorization of the inverse filters first.
