---
name: Entropy contraction from independent boundary records
does: Bounds interior relative entropy by the cost of a larger change of measure divided among many separating boundaries.
use_when: One reference Gibbs law has local sampling certificates that sometimes leave sites unresolved.
kind: local-to-global
field: Gibbs measures and information theory
status: proved
checked: Codex — checked the entropy tilt, failure charges and two iterations in the planar case
source: https://hexagonmath.org/2612.08313v1 §4.1, local sampling and competing Gibbs laws, equation (7)
found: 2026-12-26
---

## Statement

PROVED mechanism. Take positive laws \(\mu,\xi\) on a finite outer region. Suppose the interior laws \(\mu_0,\xi_0\) are obtained from either outer law by the same kernel \(G_i\) reading boundary \(i\), for each \(1\le i\le k\). Write \(D=D(\xi\Vert\mu)\), \(D_0=D(\xi_0\Vert\mu_0)\) in nats. Put \(L=\xi_0/\mu_0\), \(S_i=\log G_i(L)\).

Suppose under \(\mu\) the configuration is coupled to independent records \(R_i\) for the boundaries. Given \(R_i\), all but \(m_i\) boundary sites are fixed. Changing one letter changes \(S_i\) by at most \(J\). Partition all failures into \(c\) groups with counts \(M_a\) such that \(\sum_i m_i\le\sum_a M_a\) and \(\log E e^{M_a}\le b\). Then
\[
 kD_0\le D+Jc(D+b).
\]

## Why it works

CHECKED. Jensen gives \(E_\xi S_i\ge D_0\), while \(E_\mu e^{S_i}=1\). Put \(f_i(R_i)\) equal to the minimum over compatible boundaries. Then \(0\le S_i-f_i\le Jm_i\), and independence gives \(E_\mu\exp(\sum f_i)\le1\). Tilt the whole coupling by \(\xi/\mu\), paying exactly \(D\). The entropy variational inequality applied once to the sum and once per failure group gives the result. Individual likelihood ratios need no uniform upper bound.

PROVED application. On the plane, \(k=n^{10}\) square boundaries spaced \(2n+1\) apart give independent radius-\(n\) sampling records. Edge positions modulo \(2n+1\) and four faces give \(c=4(2n+1)\). Exponentially rare failures give \(b\le1\) by independence within each group. For fixed \(J\) and large \(n\), \(n^7D_0\le D+1\). Two iterations cost outer radius \(O(n^{11})\), so a linear surface bound forces \(D_0=0\) on each fixed interior.

## Limits

The reference law alone needs the coupling. Ordinary correlation decay does not give it. Constants here may depend strongly on temperature. I did not check all stages of the paper’s controller.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED, worth testing. Compare a conditional law given the opposite slice with the unconditioned one, via nested pairs of time slices. [The transfer calculation](../work/2026-12-26/b02/transfer.md) gives a precise entropy target and an obstruction to using exact independent raw slices. A uniform estimate on the errors of local records is open. The [bounded test](opposite-shell.md) caps each first-group failure charge at two.
