---
name: Nodal length from four ray families
does: Bounds a level length by integrated variation of the normalized gradient without an analytic extension.
use_when: Ray intersections are accessible but no single direction is transverse.
kind: bound
field: Geometric analysis
status: proved
checked: CHECKED here by the weighted projection identity, Rolle and polar integration
source: https://arxiv.org/pdf/2612.41436v1 §2, proof of Lemma 2.1, pp. 4–7, equations (2.3)–(2.6)
found: 2026-12-26
---

## Statement

PROVED geometric step, CHECKED explicit constants. Let \(w\in W^{2,p}_{loc}(B_2;\mathbf R)\) in the plane, \(p>2\), have only finitely many critical points in \(B_1\). Away from them set \(\nu=\nabla w/|\nabla w|\). Then
\[
 \mathcal H^1(\{w=0\}\cap B_1)\le48\pi+24\int_{B_1}|D\nu|.
\]
Use arclength measure on the unit circle and the Euclidean matrix norm.

## Why it works

From \(z=\pm2e_1,\pm2e_2\) consider \(\pi_z(y)=(y-z)/|y-z|\). The weighted average of \(|\nu\cdot\pi_z|^2\) with weights \(|y-z|^2\) is \(((\nu\cdot y)^2+2)/(|y|^2+4)>1/4\). Thus one projection of the regular zero curve has tangential Jacobian at least \(1/6\). Count only crossings with \(|\nu\cdot\pi_z|\ge1/2\). Almost every ray misses the critical points and admits absolutely continuous gradient on compact subsegments. Between successive counted zeros Rolle forces the directional derivative through zero. The variation of the unit gradient costs at least one per interval, also for any finite selection. Integrate the count by the area formula. Each fan costs \(2\pi+\int |D\nu|/|y-z|\) before the factor six, and the denominator is at least one.

## Limits

A large critical set needs its own length and slicing control. The estimate may be vacuous for divergent variation. The paper first divides by a positive solution and then controls this variation using the resulting planar equation.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED, no use seen. The Wilson defect is a scalar difference, with no identified level curves whose length controls it.
