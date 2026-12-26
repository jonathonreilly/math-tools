---
name: A marked rank-one determinant test
does: Force a rank-one expansion to have exactly the ambient number of positions using constrained character variations.
use_when: A singular rank-one correction survives product-one changes of the other coefficients.
kind: rigidity
field: Abelian varieties and the Schottky problem
status: proved
checked: CHECKED by Codex by deriving the character collision condition and multiplicity
source: https://hexagonmath.org/2612.08309v1 §4, determinant with one marked position
found: 2026-12-26
---

## Statement

PROVED, algebraic part of the character case. Let \(N\ge2\), \(u_j\in\mathbb C^N,\ c_j\in\mathbb C\), \(D=\sum_{j=1}^m c_j u_ju_j^t\) invertible. Fix \(e\ge2\) and exclude \((e,m)=(2,2N)\). Suppose for each \(i\) there is a fixed row \(h_i^t\) such that
\[
 \det\left(c_i u_iu_i^t-u_i h_i^t+\sum_{j\ne i}\omega_j c_j u_ju_j^t\right)=0
\]
for all \(e\)-th roots \(\omega_j\) with product one. Then \(m=N\). The row may absorb a scalar. A way to verify singularity on an invertible sheet \(D_\omega\) is \(h_i^tD_\omega^{-1}u_i=1\).

## Why it works

Expand by Cauchy–Binet. Each unmarked coefficient appears at most once, and the two marked terms share a left vector. Terms have degree \(N\) or \(N-1\) in the unmarked variables. CHECKED. Two subset characters agree on product-one tuples only when their incidence vectors differ by a constant modulo \(e\), by varying a pair inversely. The two sizes are positive. A proper nested pair cannot differ everywhere. Nonnested pairs require both signs to coincide modulo \(e\), thus \(e=2\) and complementary subsets of \(m-1=2N-1\) positions. Outside that case the entire degree-\(N\) part must vanish separately. Evaluate it at all ones and sum over the mark. Each maximal minor appears \(m-N\) times, so \((m-N)\det D=0\).

## Limits

For signs and \(m=2N\) the degrees can alias. This does not show the conclusion false. The source uses extra geometry for that case. Independent zero-mean block actions instead allow a product of identity-minus-average operators to isolate a single nonzero minor. I did not check the monodromy lifts or integration to a Jacobian.

## Tried on

- Yang–Mills (2026-12-26) — Center signs suggest a test, but the fixed singular correction for every twist is missing. No direct use.
- Schottky problem — Tests whether a moving family of signed Gauss sheets can have excess positions before reconstructing the curve.
