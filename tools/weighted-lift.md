---
name: A fourth-root bound for a weighted right inverse
does: Combine a cheap unweighted lift with a second coercive form estimate to reduce the norm loss under a change of metric.
use_when: A bounded tilt makes a primitive expensive but the weighted adjoint energy still controls the original norm.
kind: decay-and-gaps
field: Spectral theory of Hilbert complexes
status: proved
checked: CHECKED by Codex by a direct dual pairing and a sharp two-state obstruction to unconditional improvement.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/The-abelianity-conjecture-for-special-compact-Kahler-manifolds-September-23-2026/build/sections/spectral.tex#L374-L497 (§3, weighted inverse on the diagonal cover)
found: 2026-12-26
---

## Statement

**PROVED (operator form of §3).** Let \(d:H_0\to H_1\) be closed and densely defined, with closed range \(V\). Equip both spaces with equivalent Hilbert norms \( \|x\|^2\le\|x\|_h^2\le R\|x\|^2\), \(1\le R<\infty\). Let \(d_h^*\) be the weighted adjoint. Suppose

1. each \(y\in V\) has a lift \(dx=y\) with \(\|x\|\le\|y\|/\sqrt{\delta_0}\),
2. for every \(y\in V\cap\operatorname{dom}d_h^*\),
\[
 \|d_h^*y\|_h^2+B\|y\|_h^2\ge\delta_1\|y\|^2,
 \qquad B\ge0,\quad \delta_0,\delta_1>0 .
\]

Put \(A=\delta_0\delta_1/R\). The weighted gap of \(dd_h^*\) on \(V\) is at least \(g=2A/(\sqrt{B^2+4A}+B)\). Minimal weighted lifts cost at most
\[
 g^{-1/2}\le A^{-1/4}+\sqrt{B/A}.
\]
The manuscript uses \(R=e^b,\ \delta_0=\delta_1=\delta,\ B=C_1t\), then dualizes the complex to use the reciprocal weight.

## Why it works

**PROVED.** On a lower spectral band of endpoint \(\mu\), the minimal weighted lift has squared norm at least \(\|y\|_h^2/\mu\). Compare with the unweighted lift and insert in the second inequality.

**CHECKED (different derivation).** No band projection is needed. For \(y\ne0\), set \(q=\|d_h^*y\|_h^2/\|y\|_h^2\), \(s=\|y\|^2/\|y\|_h^2\). Pair \(dx=y\) with \(y\) in the weighted metric. Cauchy–Schwarz gives \(1\le Rqs/\delta_0\), while \(q+B\ge\delta_1s\). Thus \(q(q+B)\ge A\) pointwise. Solve the quadratic and use the closed-range identity for the minimal inverse. The estimate for \(g^{-1/2}\) follows from \(\sqrt{B^2+4A}\le B+2\sqrt A\).

## Limits

**CITED.** In the source, Bochner–Kodaira in top holomorphic degree, a linear Hodge star and curvature bounded below supply (2). The later metric star for Serre duality is different. I did not verify complete-domain approximation or the paper's nonlinear potential estimates. The fourth-root regime requires \(B\lesssim\sqrt A\). The original lift alone gives only \(\sqrt{R/\delta_0}\). Uniformly scaling both norms changes no gap.

## Tried on

- **CHECKED · Multiplicities (2026-12-26).** The scalar product step is in [Checks.lean](../work/Checks.lean). For a trace one must control all ranks. [transfer-form](transfer-form.md) gives a conditional version using a quadratic form on the state after one step, including a failed test with the microscopic link Laplacian.

- **ARGUED · Yang–Mills (2026-12-26).** Test a comparison of *one physical time block* of the ground-state transformed transfer operator on gauge-invariant functions. Use a reversible reference transition \(P\), \(df(x,y)=f(y)-f(x)\) with squared edge norm integrated against \(\pi(dx)P(x,dy)/2\). Then \(d^*d=I-P\). The new vertex and conductance measures must give the actual block Dirichlet form, with a common rescaling putting both ratios in \([1,R]\). Check (2) on gradients of slow class functions first. It needs new model-specific control. A gap for the unknown block cannot be the reference input. Open.
- **CHECKED · Failure test (2026-12-26).** Start with uniform refresh on two states. Keep conductances on distinct states, multiply vertex mass by \(R\) and fill the diagonal with holding probability. On the single gradient mode \(s=1,\ q=1/R,\ \delta_0=1\). For \(\delta_1=1\) this forces \(B\ge1-1/R\). Even a reversible positive transition can lose the full square root. No multiplicity or pressure bound follows from this comparison alone.
