---
name: Bounded isotropy with an unbounded central index
does: Build circle orbits whose classes are central on a double cover and inverted downstairs.
use_when: An argument treats a normalized circle as if every deck transformation commuted with it.
kind: counterexample
field: Transformation groups
status: proved
checked: Assistant checked the two effective weights, the square of a reversing element and the index
source: https://arxiv.org/pdf/2612.37002 §2 pp. 4–6, §5, Prop. 7.1 and (7.1) pp. 18–19
found: 2026-12-29
---

## Statement

PROVED (the \(L_{1,2}\) subfamily). Let \(G=\mathrm{Sp}(1)\) and take
\(P=(G^2\times S^1)/T^2\), where \((\alpha,\beta)\) acts on the right by
\[
 (q_1,q_2,z)\mapsto(q_1e^{i\alpha},q_2e^{i\beta},ze^{-i(\alpha+2\beta)}).
\]
Let \(G\) act by simultaneous left multiplication on the quaternionic entries. For \(n\ge2,\ 3\nmid n\), \(A=e^{j\pi/n}, B=i\) generate a freely acting binary dihedral group \(\Gamma_n\) of order \(4n\). The quotient has fundamental group \(\Gamma_n\). On \(P/\langle A\rangle\) the residual circle \(T_j/\langle A\rangle\) has stabilizers of order at most 3. A principal orbit represents \(A\) up to orientation on the final quotient. Its cyclic subgroup has index 2, whereas its intersection with the center has index \(n\) in that subgroup.

## Why it works

CHECKED. A finite-order element of angle \(\theta\) can be conjugated independently in the two factors to angles \(\pm\theta\). Phase compatibility requires order dividing 3 or 1. Hence the group is free and the stabilizer bound persists on dividing by the free cyclic subgroup. The bundle boundary map \((a,b)\mapsto a+2b\) is onto, so \(P\) is simply connected. No reversing element preserves a circle orbit, since composing it with a rotation would give a fixed point while its square is \(-1\), acting by phase reversal. The principal loop runs through angle \(\pi/n\). Now \(BAB^{-1}=A^{-1}\), so among powers of \(A\) only \(1,A^n\) are central.

## Limits

ARGUED. This obstructs a centrality inference. The curvature implication in Cor. 1.4 assumes strict positivity of the invariant deformation. I have not certified that assumption or the paper's ancillary formal checks.

## Tried on

- Yang–Mills (2026-12-29) — ARGUED, a check on an Abelian projection. Transport a chosen torus direction around a loop with Weyl inversion. An argument needing a globally oriented torus generator fails unless that holonomy is excluded. This alone gives no suppression estimate.
