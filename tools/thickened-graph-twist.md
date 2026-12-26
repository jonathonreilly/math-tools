---
name: Moving positivity onto an exceptional fiber
does: Interpolate points by very free rational curves on a smooth open variety from one very free curve.
use_when: Increasing the degree on a main component leaves exceptional components obstructed and boundary avoidance is essential.
kind: construction
field: Algebraic geometry
status: proved
checked: Codex by hand, contact division, tangent twist on the main curve and degree accounting
source: https://arxiv.org/pdf/2612.40710v1, Thm. 1.1, Prop. 2.3, Lemmas 3.1–3.5 and proof on pp. 8–9
found: 2026-12-26
---

## Statement

PROVED. Let U be a smooth quasi-projective variety over an algebraically closed field of any characteristic and h from the projective line to U with ample pullback tangent bundle. For any r≥1 distinct source points p_i and any target points y_i in U, possibly repeated, there is a map g into U taking p_i to y_i with every summand of g*TU of degree at least 2r−1.

## Why it works

PROVED. Take a projective compactification with effective Cartier boundary D, and x=h(0) away from the targets in positive dimension. Resolve pointed families on a blown-up ruled surface with central fiber B+J, B a projective line and J exceptional with multiplicities. Proposition 2.3 supplies a local map φ near J and the marked sections, constant x on B there, off the boundary away from J. Use the Nash blowup for the locally free differential quotient Q. Blow up the graph over A=mA* supported on J, with −A* ample there. For m large it kills the kernel of the differential quotient by multiplication by the ideal of A.

CHECKED. Choose ν on B with zero divisor (J+A)|B by placing all poles at another point. Matching h∘ν to φ to order J+A means division of graph differences by an equation for A still leaves order J. Thus the lifts glue. The vertical tangent on B becomes ν*(h*TU(−[0]))⊗O_B(J), globally generated even for inseparable ν. On J it is the pulled-back dual of Q twisted by −A. Serre vanishing there, including twists by −B and twice the marks, and the restriction sequence give H¹=0 on the central fiber. Deform with marks fixed. The boundary pullback on the local model is exceptional Δ disjoint from B, so Δ·J=Δ·(B+J)=0. The deformed curve meets U and has effective boundary of degree zero. Semicontinuity of the twice-marked vanishing gives the splitting bound.

## Limits

Setwise agreement at the nodes is insufficient. Example 3.2 has a double contact. The étale family construction and smoothness of the Nash chart in Lemma 3.3 were not independently proved here.

## Tried on

- Yang–Mills (2026-12-26). ARGUED. No direct use. Complex curve deformation does not control a positive real measure. Untested.
- Weak approximation for rationally connected fibrations (2026-12-26). ARGUED. Test whether bad fibers admit the same degree-zero boundary and local graph lift. The constant-family argument does not ensure either.
