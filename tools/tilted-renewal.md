---
name: Local renewal lower bounds without regular variation
does: Turn bounded power tails and a Laplace deficit into a lower bound at every sufficiently large compatible integer.
use_when: A fixed coefficient is needed and the normalized tail may oscillate.
kind: bound
field: Probability and renewal theory
status: proved
checked: Codex checked the annulus, the count window, Fourier scales and change of measure by hand. No independent check of the walk-to-increment inputs.
source: 237.10 bounded-factor tails and one length https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Renewal-and-changes-of-law-for-critical-honeycomb-walks-September-26-2026/build/sections/exact.tex#L1-L104 · 237.10 joint increment estimates https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Renewal-and-changes-of-law-for-critical-honeycomb-walks-September-26-2026/build/sections/renewal.tex#L61-L116
found: 2026-12-22
---

## Statement

**PROVED** Let \(X_i\) be iid positive integers of span one (the differences of support points generate \(\mathbb Z\)). Suppose for fixed \(0<a<1\),
\[
 \Pr(X>x)\le Cx^{-a},\qquad
 c u^a\le1-\mathbb E e^{-uX}\le C u^a
\]
for large \(x\) and small \(u>0\). Write \(S_k=\sum_{i\le k}X_i\). For every sufficiently large integer \(m\),
\[
 \Pr(\exists k\ge1:S_k=m)=\sum_{k\ge1}\Pr(S_k=m)\ge c' m^{a-1}.
\]
Moreover \(\sup_j\Pr(S_k=j)\lesssim k^{-1/a}\). For even bridge lengths use \(X=L/2,\ a=9/16\).

## Why it works

**CHECKED** Test the deficit at \(A/x\). The parts \(X>x\) and \(X\le x/M\) cost \(Cx^{-a}\) and \(CAM^{a-1}x^{-a}\). Choose \(A\) then \(M\) large, leaving mass \(\gtrsim x^{-a}\) in \((x/M,x]\). The characteristic function squared uses two copies, one bounded and one in such an annulus, giving decay \(e^{-c|\theta|^a}\) near zero.

**PROVED** Tilt by \(e^{-uX}/Z(u)\) with \(u=A/m\) and a sufficiently large fixed \(A\). Mean and variance satisfy \(\mu\asymp u^{a-1}\), \(v\asymp u^{a-2}\), centered absolute third moment \(O(u^{a-3})\). Keep \(|m-k\mu|\le\sqrt{kv}/10\). **CHECKED** There are \(\gtrsim_A m^a\) such integers, with \(ku^a\asymp A,\ \sigma=\sqrt{kv}\asymp_A m\). Inversion up to \(\omega/\sigma\) gives a Gaussian lower bound of order \(1/\sigma\) with relative error \(O_\omega(A^{-1/2})\). Above this up to \(u\) use \(e^{-cvk\theta^2}\), then \(e^{-ck|\theta|^a}\) to a small fixed angle by the annulus at \(1/|\theta|\). The latter integral relative to \(1/\sigma\) is \(O(\sqrt A e^{-c'A})\). Span one handles the rest. Fix \(\omega\) before \(A\). Removing the tilt multiplies by \(e^{um}Z(u)^k\ge e^{-O(A)}\). Sum the disjoint hits.

## Limits

A lower bound does not identify an asymptotic constant. The paper needs \(a>1/2\) for a separate upper estimate on hits with unusually few summands. A logarithmic deficit loss needs another argument.

## Tried on

- Yang–Mills (2026-12-22) — ARGUED, no direct use. A positive return process of independent slab increments would be needed first. A heavy-tailed scalar renewal lower bound would itself describe slow returns rather than certify a gap.
