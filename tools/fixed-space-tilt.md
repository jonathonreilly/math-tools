---
name: Constancy by a tilted maximum on a fixed space
does: Turn invariance inequalities for contractions into constancy on a projected sphere.
use_when: Every nonzero vector belongs to a finite dimensional common fixed space respected by compression.
kind: rigidity
field: Banach space geometry
status: proved
checked: Codex checked the derivative, the rank drop and the final strict convexity argument by hand.
source: https://hexagonmath.org/2612.07520v1 §§4–6, Lemma 4.1 and Propositions 5.2 and 6.1
found: 2026-12-27
---

## Statement

**PROVED** in the paper's ultrapower setting. **CHECKED** The following sufficient hypotheses isolate the argument. Let Y be a real reflexive smooth strictly convex Banach space, R a linear projection with ‖R‖, ‖I−R‖ ≤ 1 and nonzero kernel. For a family of linear contractions Q, let E(x) be the intersection of Fix Q over those fixing x. Assume E(0) = 0, E(x) is finite dimensional for x ≠ 0, E(u) = E(x) for nonzero u in E(x), E(x) lies in ran R when x does, and R E(x) ⊆ E(Rx). If a real Fréchet differentiable Ψ satisfies Ψ(Qy) ≤ Ψ(y) for every Q,y, it is constant on the unit sphere of ran R, with the same value at every unit vector in ker R (when ran R ≠ 0).

## Why it works

**CHECKED** Fix unit a in ran R and v in ker R. On the unit sphere of E(a) ⊕ ℝv maximize |(1+t)(Ψ(w)−Ψ(v))|, where t is the v-coordinate. Both poles give zero. At a positive maximum Rw ≠ 0 and, writing J = D(‖·‖²/2), f = (1+t)DΨ(w)−λJ(w) restricts to (Ψ(v)−Ψ(w))dt for a multiplier λ. Thus f ≠ 0 and f annihilates E(a). Each Q fixing w fixes f under its adjoint by differentiation of the two nonnegative differences. Uniqueness of the norming point gives u = J⁻¹f in E(w). Hence Ru ∈ E(Rw) = E(a) and Rw ∈ E(Ru). But f(u−Ru) = ‖u‖², so contractivity of I−R and strict convexity force Ru = 0, impossible. Evaluate at a.

**PROVED** To obtain these hypotheses the paper takes the weak-limit projection R on an ultrapower, and contractions with rank(I−Q) ≤ k, the minimal positive defect rank on the original space. Killing a nonzero vector in ker R loses at least one defect direction on compression, forcing identity there. On a Euclidean (k+2)-plane, the kernels of directional projections applied to a vector form a subspace of codimension ≤ k. Perturb a minimal kernel D as a graph into D⊥. Evaluation at a unit e in D injects E(e) into D⊥. Two directions with squared cosine s give (5.2), forcing linearity by bounded additivity.

## Limits

**ARGUED** The projection and fixed-space assumptions carry the difficulty. Finite rank alone on a different space does not supply them. The Euclidean-plane construction and the subsequent Hilbert-space characterization were not independently verified.

## Tried on

- Yang–Mills (2026-12-27) — ARGUED, no direct use. If Ψ is a transfer quadratic form, constancy would force a scalar compression. Two distinct Rayleigh quotients on the proposed subspace kill this application.
- Mazur’s rotation problem (2026-12-27) — ARGUED, open direction. Seek the same finite fixed spaces without a finite defect contraction. First test whether the proposed family has E(x) infinite dimensional.
