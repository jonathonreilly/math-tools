---
name: Antisymmetric port cofactors for detecting oriented cycles
does: Extract the handed part of a loop from two off-diagonal resolvent entries even with diagonal losses.
use_when: Transposition reverses hopping phases but every relatively real one-port measurement is blind.
kind: algebraic
field: Non-Hermitian spectral theory
status: proved
checked: CHECKED by Codex by separate path expansion for both minors and the transposition identity
source: https://hexagonmath.org/2612.09484v1 Theorems 4.1, 5.1–5.2 and 6.1, pp. 4–9
found: 2026-12-29
---

## Statement

PROVED. Put \(A=zI-H,\ C=\operatorname{adj}A\). A profile w real up to a common phase gives \(w^*f(H)w=w^*f(H^\top)w\) for polynomials, exponentials and resolvents where defined. For the following finite networks take ports 0,1 with arbitrary diagonal entries, no direct link, and real symmetric couplings \(v_1,v_2\) only to the specified sites. Dark sites have diagonal d, unlisted bonds vanish, J,a,b and j are real, and reverse hoppings are conjugates.

* Triangle, sites 1,2 addressed, \(H_{12}=H_{31}=J,\ H_{23}=a+ib\) within the dark block. Then \(C_{01}-C_{10}=-2iv_1v_2Jb\).
* Square, sites 1,3 addressed, perimeter J except \(H_{34}=a+ib\), both diagonals j. Then \(C_{01}-C_{10}=-2iv_1v_2Jb(z-d+j)\).

Divide by \(\det A\) only off the spectrum.

## Why it works

Transpose preserves powers and inverses, including with complex diagonal terms. Expand both minors through the degree-one ports. Paths avoiding the oriented bond cancel. In the triangle the remaining two-step route contributes \(J(a-ib)\) versus \(J(a+ib)\). In the square the two-step route leaves the unused site factor \(z-d\) and the route through the other diagonal adds j. All port self-energies disappear from the numerator. If the measured resolvent is \((zI-H_0-\Sigma)^{-1}\) with known port-supported self-energy and measured port block G, the corresponding block without the loss is \(G(I+\Sigma_{\rm ports} G)^{-1}\) where defined, by the resolvent identity.

## Limits

The square can be blind at \(z=d-j\). A complex relative probe phase or a non-transpose reversal changes the first assertion. Numerical performance and the paper's Lean artifacts were not replayed.

## Tried on

- Yang–Mills (2026-12-29) — ARGUED. Failed as a direct probe of untwisted pressure. Transposition leaves the entire characteristic polynomial unchanged. Two marked probes can detect orientation but their antisymmetric difference supplies no sign for a trace.
