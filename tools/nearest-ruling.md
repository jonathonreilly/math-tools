---
name: Choose a ruling by rounding a degree ratio
does: Certify birational nonrectifiability of a polynomial plane embedding from its two degrees.
use_when: A parametrized affine line has one branch at infinity and neither degree divides the other.
kind: rigidity
field: Birational geometry
status: proved
checked: Codex checked the boundary valuation and nearest-integer inequalities by hand.
source: https://arxiv.org/pdf/2612.41177v1, §§3.1–3.3 and 4.1, pp. 6–19, especially Propositions 3.11 and 4.6
found: 2026-12-26
---

## Statement

PROVED. Over an algebraically closed field let \(t\mapsto(u(t),v(t))\) be a closed embedding of the affine line in the plane. Write \(a=\deg u>b=\deg v\ge1\), with \(b\nmid a\). No birational self-map of the plane taking the curve birationally to its image sends it to a straight line. In the plane use degree \(d=\deg C/3\). On the Hirzebruch surface \(\mathbb F_n\) use \(d=C\cdot f/2\) for ruling fibre \(f\). Refine \(d\) lexicographically by the decreasing list of singular multiplicities, including infinitely near points, shorter prefixes first. A minimum is attained in the plane for \(a/b<3/2\), otherwise on \(\mathbb F_n\) with \(n\) a nearest integer to \(a/b\).

## Why it works

CHECKED at infinity \(s=1/t\). In the plane the two orders are \(a,a-b\), giving multiplicity \(a-b<a/3\) in the first case. In the ruled chart with base \(v\), use \(1/v\) and either \(u/v^n\) or its reciprocal so both vanish. Their orders are \(b,|a-nb|\), hence multiplicity at most \(b/2=d\). All other affine points are smooth. For \(n=1\) in the second case equality \(a/b=3/2\) gives intersection \(a-b=d\) with the negative section.

By Lemma 3.4 no single allowed link lowers this pair. The essential global input is Proposition 3.8. Two adjacent links at a local high point with \(d>1/2\) and at least one strict side can be replaced by an automorphism preserving the ruling where applicable, or a path with all interior degrees strictly lower. Induct on the largest such degree and its number of occurrences, including ties. Proposition 3.11 thus promotes local minimality to global here, since \(d\ge1\). A line would have \(d=1/3\).

## Limits

CITED surface factorization (Theorem 2.11). I checked the inequalities and the role of plateaus, not all two-link replacements. A parametrization of degree greater than one onto its image can multiply both orders. Divisible degrees require preliminary reduction. This test does not classify higher-dimensional embeddings.

## Tried on

- Yang–Mills (2026-12-26) ARGUED, no use seen. An analogous local descent for blocking would need a replacement theorem preserving the exact law. The source applies this geometry to families of counterexamples to Zariski cancellation in positive characteristic.
