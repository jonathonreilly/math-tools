---
name: Oscillatory cancellation from curvature between cells
does: Bound a paired oscillatory kernel without differentiating the moving ends of its curvature integral.
use_when: A phase derivative has a positive common part on a fixed gap and a rough remainder localized to two small cells.
kind: bound
field: Harmonic analysis
status: proved
checked: Reader checked the tangent derivative, regularized integration by parts and cell count. Full strip approximation and operator summation not audited.
source: https://arxiv.org/pdf/2612.40076v1 §4, Lemmas 4.2 and 4.7–4.8, pp. 12–19
found: 2026-12-26
---

## Statement

PROVED. Let γ be smooth convex on the real line, μ=γ″ dx nonzero. Take the maximal dyadic intervals I satisfying \(|I|^2\mu(3I)\le1\), with concentric enlargement. Fix dyadic N≥1 and ε>0. For s=|I| set
\[
 V_I(x,y)=\mathbf1_I((x+y)/2)\mathbf1_{[Ns,2Ns)\cap(\varepsilon,\infty)}(x-y)
 \frac{e^{2\pi i(x-y)\gamma((x+y)/2)}}{2\pi i(x-y)}.
\]
If t=|J|≤s, G the open gap between I,J (empty for equal cells), the kernel of \(V_IV_J^*\) is bounded in modulus by \(C/[N^2s(1+t^2\mu(G))]\) with absolute C. If G contains k cells of length t then \(1+t^2\mu(G)\ge(k+1)/36\).

## Why it works

CHECKED. For fixed x,z the y interval has length ≤2t and amplitude bounded by \(1/(N^2st)\), positive increasing up to a constant. Differentiate the difference phase divided by 2π. Between midpoints m,m′ it gives \(\int_{m'}^m(a-y)d\mu(a)\) by subtracting tangent heights. Its sign σ is fixed. The endpoint cells cost ≤4N/t by the stopping rule. Use
\(p=N/t+\int_G(a-y)d\mu(a)\)
instead of the absolute derivative. Then \(p\gtrsim(N/t)(1+t^2\mu(G))\) and the discrepancy is ≤4N/t. Integrate the derivative of the exponential against amplitude divided by p. This quotient is increasing so its variation and endpoints cost at most a constant times its maximum. The discrepancy term costs at most that maximum times 8N, yielding the result. For the count, the failed parent gives μ(9J)>1/(4t²). Discard four cells at either end, then 9-fold enlargements stay in G with overlap at most nine.

## Limits

Absolute kernels lose the gain already for a parabola. Sign-changing curvature can cancel across the fixed gap. The paired bound alone does not sum all scales.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED, untested for signed character integrals. Reject a proposed phase as soon as the tangent differences change sign across the gap or the endpoint cost grows with representation cutoff. The positive Wilson action itself supplies no oscillation.
