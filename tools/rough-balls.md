---
name: Directional packing of exceptional faces
does: Cap rough faces simultaneously in growing lattice balls at a prescribed polynomial error.
use_when: Joint tails are known only on sets of faces sharing a direction.
kind: concentration
field: Lattice gauge theory
status: conditional
checked: Scan author checked the sliding ball bound from the cited joint moment
source: [Friday snapshot](https://github.com/edwinboston1-svg/Clay-Complete-Yang-Mills-III/blob/142930541d48a479a1df930b7ddf43562e6b7e211f77184eed89e69a724716e3/Aperanton/SparseWilson4D.lean) [radius and cap](https://github.com/edwinboston1-svg/Clay-Complete-Yang-Mills-III/blob/142930541d48a479a1df930b7ddf43562e6b7e211f77184eed89e69a724716e3/Aperanton/SparseWilson4D.lean#L185-L262) [2026-12-19 L159–176](https://github.com/jonathonreilly/qubit-lattice-axiom-framework/blob/claude/ym4d-hard-route/.claude/science/physics-loops/ym4d-hard-route-20261030/library/prior/arxiv-scan-2026-12-19-astra63.md#L159-L176) [2026-12-19 L188](https://github.com/jonathonreilly/qubit-lattice-axiom-framework/blob/claude/ym4d-hard-route/.claude/science/physics-loops/ym4d-hard-route-20261030/library/prior/arxiv-scan-2026-12-19-astra63.md#L188)
found: 2026-12-19
---

## Statement

On a homogeneous four-dimensional SU(2) lattice torus of side $n=P/a$ let rough mean $1-\operatorname{tr}U_p/2>\delta\in(0,2)$. For integer $r\ge1$ and $\beta\ge0$, suppose any $r$ distinct faces sharing a direction are jointly rough with probability at most $(H_\beta e^{-\delta\beta})^r$, $H_\beta=3\pi^3 e^{1/2}(1+\beta)^{3/2}/8$. The probability of $2r$ rough faces based in some sup ball of radius $R$ is at most $4n^4[6(2R+1)^4 H_\beta e^{-\delta\beta}]^r$. If $\liminf\beta/\log n>\gamma>0$, choose $R=\lfloor n^\xi\rfloor$, $0<\xi<\min(1,\gamma\delta/4)$ and $r>(4+A)/(\gamma\delta-4\xi)$ to get $o(n^{-A})$ for $A>0$.

## Why it works

Each face uses two directions, forcing at least $r$ incidences of one direction. Union over centers and witnesses. The tail factor eventually decreases in $\beta$.

## Limits

The coupling normalization belongs to the joint input. The physical radius shrinks. Sparsity supplies no common gauge chart.

## Tried on

- Yang–Mills mass gap (2026-12-19): Failed at fixed physical radius on the cited running trajectory. Independent conditional hemisphere trials with success at least $m_0e^{-9\beta}$ make the count diverge. Mesoscopic restriction survives.
