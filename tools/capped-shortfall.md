---
name: Capped shortfall and the invariant remainder
does: Split a normalized sum of scale defects into terminal dilates and an invariant part and rule out positive drift for interval defects.
use_when: Dyadic telescoping gives a positive limit but locally finite convergence may lose mass on constant-speed profiles.
kind: multiscale
field: Ergodic theory
status: proved
checked: Author of this entry checked the local subtraction, quadratic domination and band integrals by hand.
source: §6 local tests https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Positive-Metric-Entropy-for-the-Standard-Map-at-Large-Parameters-September-23-2026/build/sections/scales.tex#L295-L356 | §6 positive decomposition https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Positive-Metric-Entropy-for-the-Standard-Map-at-Large-Parameters-September-23-2026/build/sections/scales.tex#L513-L571 | §8 limiting balance https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Positive-Metric-Entropy-for-the-Standard-Map-at-Large-Parameters-September-23-2026/build/sections/geometry.tex#L293-L464 | §8 invariant part https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Positive-Metric-Entropy-for-the-Standard-Map-at-Large-Parameters-September-23-2026/build/sections/geometry.tex#L567-L694
found: 2026-12-22
---

## Statement

**PROVED, abstracted two-ray step.** Work on the space of continuous semimetrics \(d\) on \(\mathbb R\) with \(0\le d(s,t)\le |s-t|\), using local uniform convergence and omitting \(w|s-t|\), \(0\le w\le1\). Set \(Sd(s,t)=d(2s,2t)/2\). For positive locally finite measures with \(S_*\mu=\mu+\nu\),
\[
 \mu=\mu_\infty+\sum_{j\ge1}(S^{-j})_*\nu
\]
with positive (possibly zero) \(S\)-invariant remainder. If both inputs are invariant under dyadic rational translations, so is the remainder.

Assume those translation symmetries and that \(\mu_\infty\) is supported on shapes with a measurably assigned interval equivariant under these translations and the change of scale (the interval for \(Sd\) is half the interval for \(d\)), written \([a,b]\) of length \(l>0\). All interior secants have speed at most \(c<1\), both exterior rays separately have speed one, and \(t-d(z,z+t)\le C_*l\) for every \(t>0,z\in\mathbb R\). Put \(h_t(z)=1-d(z,z+t)/t\). Let \(\Phi:[0,1]\to[0,1]\) be smooth, one on \([1-c,1]\), equal to \(\alpha u\) near zero, \(2\alpha C_*<1\). If
\[
 G=\Phi(h_2(0))-\tfrac12(\Phi(h_1(0))+\Phi(h_1(1)))\in L^1(\mu_\infty),
\]
then \(\int G\,d\mu_\infty\le-(1-2\alpha C_*)I\le0\), where \(I=\mu_\infty\{1\le l<2,0\le a<1\}\).

## Why it works

**CHECKED.** Iterate backwards. Each partial series is dominated by \(\mu\), so subtract its limit on relatively compact sets. Pushing forward shifts the series by one and leaves the difference invariant. Restrict to \(1\le l<2\), obtaining \(\mu_*\). The left endpoint has finite intensity on bounded intervals by subdividing into quarter-length bins. Each bin forces two fixed secants with different speeds, a closed constraint away from the omitted shapes in the compact full space. Translation invariance gives atomless endpoints.

Dilation invariance and absolute integrability give \(\int G=\sum_{j\in\mathbb Z}(F_{j+1}-F_j)\) on the invariant part, \(F_j=\int\Phi(h_{2^j}(0))\,d\mu_*\). At fine scales the limit is the mass covering zero in the interior, at least \(I\), by domination on \(-2\le a\le1\). At large \(t=2^j\), only \(-2\le a\le t\) contributes, and the integral is at most \(2\alpha C_*(t+2)I/t\).

**PROVED.** To establish integrability in applications use \(J=h_2(0)-(u+v)/2\), \(V=(u-v)^2\), \(u=h_1(0),v=h_1(1)\). Then \(|G|\le\|\Phi'\|_\infty J+\|\Phi''\|_\infty V/8\). The two budgets telescope in expectation using \(V/4\le(u^2+v^2)/2-h_2(0)^2+2J\).

## Limits

**ARGUED.** The decomposition alone gives no sign. The paper separately excludes leakage onto slow, intermediate and unit-speed affine profiles by flatness, transverse graph estimates and [cancellation truncation](cut-cancellation.md). It also proves the terminal term strictly smaller than the observed terminal budget by persistence of an interior slow interval. I did not reprove the entire support classification or its analytic inputs.

## Tried on

- ARGUED · Yang–Mills (2026-12-22) — Open. Model a failure along scales by normalized measures of shortfalls in a bounded contraction rate. First test whether two separated slow regions can coexist across a fast bridge and whether translation in scale is valid along the chosen Wilson trajectory. The paper's stationarity is in orbit time. If no such law or crossing bound exists, the sign argument has no input.
