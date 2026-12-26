---
name: Projected error from occasional gradient comparisons
does: Get blockwise convergence to moving targets even if intermediate updates merely pass a convex loss test.
use_when: Projection distorts a learned update and a full gradient is only occasionally affordable.
kind: comparison
field: Constrained optimization
status: proved
checked: Reader checked the normal cone term and block recursion. PET-specific curvature assumptions and test results not checked.
source: https://arxiv.org/pdf/2612.40072v1 §III.C–D, Theorems III.3 and III.7, Appendix A, Lemmas A.1–A.3
found: 2026-12-26
---

## Statement

PROVED, single problem specialization. In Euclidean space let C be nonempty closed convex, f convex on C and C² nearby, x* a minimizer over C. Start a block at x∈C with \(\mu I\preceq\nabla^2 f\preceq L I,\ 0<\mu\le L\) on [x*,x]. Keep target h∈C fixed throughout. Update y to \(P_C z\) with
\(\ell(z)=\tfrac12(\|z-h\|^2-\mathrm{dist}(z,C)^2)\le\ell(y)\).
Require the first proposal also to satisfy \(\ell(z)\le\ell(x-t\nabla f(x))\), \(t=2/(\mu+L)\). Every resulting iterate v in the block obeys, with e=‖h−x*‖,
\[
 \|v-x^*\|\le \frac{L-\mu}{L+\mu}\|x-x^*\|+2e+\sqrt{2t\|\nabla f(x^*)\|e}.
\]

## Why it works

CHECKED. Projection gives \(2\ell(z)\ge\|P_Cz-h\|^2\), and ℓ is convex since its gradient is the monotone map \(P_Cz-h\). Write the benchmark as w+ν with \(\nu=-t\nabla f(x^*)\) normal at x*. Expand both squares at p=P_C(w+ν). Drop \(-\|w-p\|^2\) and use \(\langle\nu,p-x^*\rangle\le0\). The remaining upper bound for 2ℓ is \(\|w-h\|^2+2\|\nu\|e\). The segment Hessian contracts w−x* by the displayed ratio. Chain the descent tests and apply the triangle inequality.

## Limits

Uniform linear convergence per iteration with exact targets needs bounded block length and uniform conditioning. Without a vanishing normal there is a square-root cost in the target error.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED, no direct gap use. A numerical search for dual witnesses can use projected training, but descent on a finite training set cannot certify an inequality over every exterior.
