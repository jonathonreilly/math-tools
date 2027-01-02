---
name: Identifying sector weights by splitting one factor at a time
does: Turn vanishing overlap at a specified rate into uniqueness of relative mixture weights.
use_when: Each sector has a different number of free centres and a single-probe inversion would require signed nonvanishing.
kind: rigidity
field: Supersymmetric matrix models
status: conditional
checked: Codex checked the triangular elimination and normalization exponents by hand. Localization and contour changes are assumed.
source: https://arxiv.org/pdf/2612.36632v1 §3.2 (3.10)–(3.15) PDF pp. 31–32 and Appendix B.3 PDF pp. 88–90
found: 2026-12-28
---

## Statement

PROVED reduction under the following asymptotic inputs. Fix \(m\ge2\). Let positive semidefinite sector pairings indexed by partitions \(\nu\vdash m\) sum to an inner product depending on \(a\downarrow0\). Assign fixed positive weights \(w_\nu\), obtaining the pairing \((\, ,\,)_w\). Given vectors \(X_\lambda\) indexed by partitions, for each \(\lambda\) with \(\ell<m\) parts select \(\mu\) by splitting one part in two, keeping all other factors. Assume

- the original squared norm of each \(X_\lambda\) is comparable to \(a^{-(\ell-1)/2}\);
- \(a^{(\ell-1)/2}(X_\lambda,X_\mu)\to0\) in the original sum;
- at this scaling the individual mixed contributions with fewer than \(\ell\) parts tend to zero. Those with exactly \(\ell\) parts tend to zero except at \(\nu=\lambda\), where the limit is strictly positive.

Then all selected normalized overlaps \((X_\lambda,X_\mu)_w/(\|X_\lambda\|_w\|X_\mu\|_w)\) are \(o(a^{1/4})\) iff all weights are equal.

## Why it works

CHECKED the product of norms has order \(a^{-(\ell-1)/2-1/4}\), also after reweighting by positivity. Subtract \(w_{(1^m)}\) times the original pairing. Induct downwards in \(\ell\). All finer sectors cancel identically and the limit is just a positive pivot times \(w_\lambda-w_{(1^m)}\). In the paper, at separated rescaled centres a length-\(\ell\) product fills \(\ell\) occupied blocks by a bijection. The split pair can always be recombined, so its assignment count is positive even with repeated parts.

## Limits

Convergence to zero without the stated rate need not identify anything. Neither the pivots nor the comparison constants have a uniform lower bound here as \(m\) grows. The source's flux representation is external to this algebraic implication.

## Tried on

- Yang–Mills (2026-12-28) — ARGUED no direct use. A choice among phase weights cannot by itself exclude low excitations in each phase. The protected pairing does not supply Wilson sector pivots.
