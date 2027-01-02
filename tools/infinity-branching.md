---
name: Adding infinity to remove hook traces
does: Use one extra permutation symmetry to reduce a twisted long-cycle trace to the sign summand.
use_when: An alternating hook sum is hard to evaluate but the weight extends to projective configurations.
kind: algebraic
field: Arithmetic geometry and representation theory
status: proved
checked: CHECKED by hand the rescaling powers and the degree-seven branching exclusions. Cohomology and Frobenius formulas not independently rebuilt.
source: https://hexagonmath.org/2612.09451v1 Lemma 10 and proof of Thms 3–4, pp. 4–5
found: 2026-12-29
---

## Statement

PROVED, extracted representation step. Let \(d\ge3\) be odd and \(H\) a finite-dimensional representation of \(S_{d+1}\) over an algebraically closed characteristic-zero field. Let \(F\) commute with this action. Suppose the restriction to \(S_d\) has neither trivial nor sign-twisted standard constituent. For each partition \((a,2,1^b)\) of \(d+1\) with \(a\ge2\), suppose at least one removable-box child is absent from the restriction. Then for a \(d\)-cycle \(\tau\) fixing the extra letter,
\[
 \operatorname{Tr}(\tau F\mid H)=\operatorname{Tr}(F\mid\operatorname{Hom}_{S_d}(\mathrm{sgn},H)).
\]

## Why it works

CITED branching and Murnaghan–Nakayama. Only the row, column and listed near-hooks can have nonzero character on \((d,1)\). Branching excludes the row and near-hooks. The sign can come only from the column, since \((2,1^{d-1})\) would also yield the missing twisted standard. The cycle is even. CHECKED for \(d=7\), the forbidden children for \(a=6,5,4,3,2\) are respectively \((6,1),(5,2),(4,2,1),(3,1^4),(2,1^5)\).

PROVED in the application. For \(d+1\) distinct projective points with lifts \(v_i\), use \(\Delta=\prod_{i<j}\det(v_i,v_j)^2\). A single lift rescaling contributes power \(2d\), a common matrix contributes determinant power \(d(d+1)\). These are \(d\)-th powers so the order-\(d\) character is unchanged. Putting the extra point at infinity recovers the original discriminant and makes the extra symmetry visible.

## Limits

A class-function coincidence on the subgroup does not itself give an extension commuting with F. The clean exclusion fails in higher degrees. The sheaf descent and trace-formula inputs have not been audited.

## Tried on

- Yang–Mills (2026-12-29) — ARGUED, no use seen for the pressure defect. A permutation symmetry of duplicated cells would have to act on their interactions too.
- Thakur’s question B (2026-12-29) — PROVED for the specified character orders at 5 and 7. The paper leaves a trace relation at 11.
