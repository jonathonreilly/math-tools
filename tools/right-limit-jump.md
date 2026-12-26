---
name: Local jump exclusion on the support of a right limit
does: Forces Taylor coefficients to vanish under pointwise partial-sum bounds on an arbitrary closed singular set.
use_when: Analytic continuation is known off an exceptional set with no measure bound.
kind: decay-and-gaps
field: Complex and harmonic analysis
status: proved
checked: Codex — checked the distance-disc multiplier, graph traces and order of the two limits
source: https://hexagonmath.org/2612.08320v1 §§2–3, trace and local lemmas
found: 2026-12-26
---

## Statement

PROVED. Let \(f(z)=\sum_{n\ge0}a_nz^n\) be holomorphic on the unit disc and continue holomorphically through every point of the circle outside a closed set \(E\). Suppose for each \(\zeta\in E\) separately,
\(\sup_N|\sum_{n=0}^N a_n\zeta^n|<\infty\).
Then \(a_n\to0\). No uniformity or null-set assumption on \(E\) is required.

## Why it works

PROVED. If \(E\ne\varnothing\), differences give bounded coefficients. Otherwise Cauchy suffices. If decay fails, extract \(a_{n_j+k}\to b_k\) for all integer \(k\), \(b_0\ne0\). The distribution \(B\) of coefficients \(b_k\) is supported on \(K\subset E\) by testing the shifted boundary series on regular arcs. Its nonnegative and negative series \(F,P\) give the inside and negative outside Cauchy transform. Apply Baire to **\(K\)**. Some closed subset with common bound \(M\) agrees locally with \(K\).

CHECKED. In log coordinates \(z=e^{iw},w=x+iy\), let \(d(x)\) be angular distance to this subset. Abel summation bounds each shifted half by \(2M(1+d/|y|)\) on its side. For the joined limiting transform \(G\), in a gap use the disc of radius \(r=d(x)/2\) about \(x\) inside the local arc. On its boundary \(1-(w-x)^2/r^2\) has modulus \(2|y|/r\). The product is bounded by \(16M\), and on the central vertical line the factor has modulus at least one. This controls the jump uniformly across gaps.

On the graphs \(y=\pm d(x)\) use bounded weak traces. Primitives converge uniformly up to the graph since a vertical shift costs at most \(4M\) times its height. Differentiate weakly and divide by \(1\pm i d'\). On \(K\) locally the two shifted traces sum to the original trace times \(e^{-inx}\). Take traces first, then the subsequence. Riemann–Lebesgue kills the sum there. In gaps analytic continuation kills it, with the uniform bound allowing integration. The radial jump recovers \(B\), contradicting support.

## Limits

CHECKED. No exponential rate. \(a_n=1/(n+1)^2\) has absolute boundary convergence and radius one. I did not check the paper’s auxiliary counterexamples.

## Tried on

- Yang–Mills (2026-12-26) — CHECKED, failed as a gap criterion. The same example equals \(\int_0^1 t^n(-\log t)\,dt\), a positive transfer moment with support reaching one. A uniform analytic collar would be extra input.
