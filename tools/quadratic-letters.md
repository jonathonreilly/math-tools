---
name: Quadratic elimination for odd logarithmic letters
does: Extract a candidate anti-invariant differential from the last quadratic after elimination.
use_when: An algebraic differential system has a known radical and known rational singular factors but its logarithms are missing.
kind: algebraic
field: Multiloop integrals
status: proved
checked: Codex differentiated the ratio and checked the cut resultant by substitution
source: https://arxiv.org/pdf/2612.40217v1 §III pp. 13–15, equations (41)–(51)
found: 2026-12-26
---

## Statement

CITED · The paper credits the elimination strategy to earlier work [70]. PROVED · Its cut calculation uses the following identity. Over a characteristic-zero rational function field suppose \(az^2+bz+c\) has \(ac\ne0,\ b^2-4ac=k^2\Delta\ne0\) with \(\Delta\) nonsquare. Write \(r=k\sqrt{\Delta}\). The conjugate roots have product \(c/a\). Their ratio in one order is \(\Omega=(b+r)/(b-r)\), with
\[
d\log\Omega=\frac{2b\,dr-2r\,db}{4ac}.
\]
Its form changes sign under conjugation. When \(a,c\) factor over the known rational alphabet, try this ratio in the odd part of a logarithmic basis. Work away from zeros and poles.

## Why it works

CHECKED · Subtract the two logarithmic derivatives and use the discriminant. For the paper's cut, put \(s=q^2+v_{23}-v_{45}\). At the linear root \(u=2m_t^2+v_{12}-v_{45}\) the second polynomial reduces to \(-v_{45}(\rho^2-s\rho+m_t^2v_{45})\). The norm denominator for the monic factor is \(4m_t^2v_{45}\). This produces the letter for entry (20,7) up to inversion without integrating the differential equation.

## Limits

ARGUED · A candidate can have zero coefficient. Test span by differentiating and solving for constant coefficients. Single-prime fitting and extra point evaluations in the paper give evidence for its assembled matrices. I did not certify those matrices, completeness, or branch choices.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED · No direct use for the Wilson pressure. A finite perturbative integral may admit this reduction, but it has no uniform control of the remainder or the volume limit.
