---
name: Metric-independent harmonic forms by averaging primitives
does: Fix a harmonic representative simultaneously for a family of metrics by examining invariant forms one degree lower.
use_when: The same compact connected symmetry acts isometrically throughout a metric deformation.
kind: rigidity
field: Differential geometry
status: proved
checked: CHECKED the averaging and Hodge uniqueness argument and the invariant two-form count by hand.
source: https://arxiv.org/pdf/2612.39827v1 Proposition 4.1, Lemma 4.2 and Appendix C.1, printed pp. 30–31
found: 2026-12-26
---

## Statement

PROVED in this setting, abstracted from the argument. Let a compact connected Lie group act smoothly on a compact oriented boundaryless manifold $M$. If every invariant $(p-1)$-form is closed, $p\ge1$, each invariant closed $p$-form is harmonic for **every** invariant Riemannian metric. In particular on $SU(3)$ with left $SU(3)$ and right block $U(2)$ action, every invariant closed three-form is a multiple of the Cartan form $H(X,Y,Z)=\langle X,[Y,Z]\rangle$ for a fixed bi-invariant inner product, and this form remains harmonic.

## Why it works

CITED Hodge theorem. Isometries preserve harmonic forms, and connectedness makes their action on cohomology trivial. The harmonic representative is therefore invariant. Its difference from the proposed form is exact. Average a primitive over the group. The averaged primitive still differentiates to that difference, yet by hypothesis its derivative vanishes.

CHECKED. In the example the real tangent representation splits into a central line, the adjoint three-space and a complex plane of complex dimension two with nonzero central weight. Mixed invariant two-forms vanish. On the adjoint summand the exterior square is adjoint, and on the complex summand only the invariant Kähler form survives up to scale. It is proportional to the differential of the central dual one-form since the bracket of off-diagonal blocks has nonzero central projection. Thus all invariant two-forms are closed. CITED $b_3(SU(3))=1$ and the Cartan generator.

## Limits

A nonclosed invariant primitive would give a nonzero invariant exact form, impossible for a harmonic representative. No independent classification of the polynomial vacuum curve or stability analysis.

## Tried on

- Yang–Mills mass gap (2026-12-26) — ARGUED. For a gauge configuration manifold test the invariant differential in the preceding degree first. Even a fixed harmonic sector supplies no positive lower bound on its orthogonal complement. No direct use for the Wilson estimate.
