---
name: Relative translations at chronological mergers
does: Count one collision Jacobian per independent merger and retain all later recollision tests without extra dimensions.
use_when: A dynamical diagram has both fresh translations and contacts within previously joined groups.
kind: counting
field: Kinetic theory
status: proved
checked: CHECKED by Codex by differentiating a translated straight flight and recounting the scaling powers.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Hard-sphere-fluctuations-on-the-regular-Boltzmann-lifespan-September-23-2026/paper.pdf §5.3, merger Jacobian and activity scaling (06-sharp-asymptotics.tex, lines 150–244)
found: 2026-12-22
---

## Statement

PROVED for a fixed finite history in three dimensions. Fix birth velocities and origins up to independent translation of each of $m$ lines, the incoming straight segments, contact order, and elastic or unchanged update at each contact. Initial proximity links form a forest of $p$ mergers with offsets in balls of radius $C\varepsilon$. Groups translate freely before joining. Suppose the final graph has $c$ components. On transversal branches with distinct event times use one absolute translation per component, the $p$ offsets, and $m-c-p$ time–normal pairs. Each dynamic merger has positional volume element
$$
 \varepsilon^2 [(v-v_*)\cdot\omega]_+\,dt\,d\omega,\qquad \omega\in S^2 .
$$
Later contacts inside one group are indicators with the prescribed velocity substitutions. The map has multiplicity at most one on the specified incoming branch. For $h$ distinguished lines, activity $\mu^{m-h}$ and $\mu=\varepsilon^{-2}$, the resulting power including initial offset volumes is $\mu^{c-h}\varepsilon^p$.

## Why it works

After the earlier mergers, the only new variable at a join is $X-X_*=-d(t)-\varepsilon\omega$ for known relative flight $d$ with derivative $v-v_*$. Two sphere tangents and the time derivative give the displayed determinant. Earlier dependencies lie below the diagonal. For internal flight $r(t)$ the measure $\delta(|r|-\varepsilon)[-\dot r\cdot r/\varepsilon]_+dt$ counts at most one incoming crossing. This proves the indicator rule and excludes counting an exit. CHECKED. The net power is $-2(m-h)+2(m-c-p)+3p=2(h-c)+p$.

## Limits

Reject nonexistent branches. A redundant scattering still determines later velocities. Grazing, ties, periodic images, summing all histories and their velocity tails need separate control. CITED in the paper for other parts of its argument are dynamical estimates of Deng, Hani and Ma. The local determinant does not verify those inputs.

## Tried on

- Yang–Mills (2026-12-22) — ARGUED, no direct flight variables. The bookkeeping warns against assigning an independent small volume to every constraint around a closed surface. Test a proposed count on the last face of a cube. Transport to a common base point makes the ordered boundary holonomies dependent, so six fresh constraints fail.
