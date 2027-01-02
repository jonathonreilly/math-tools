---
name: Linear-error control for lacunary rank recurrences
does: Recover a lacunary generating function from two recurrences with linearly growing residuals.
use_when: An iteration jumps to exponentially larger exponents but pays a geometric discount.
kind: bound
field: Fractional graph ranks
status: proved
checked: Codex summed the residuals and checked the critical discount obstruction.
source: https://hexagonmath.org/2612.09426v1 §6 summation with growing exponents, lines 615–646
found: 2026-12-29
---

## Statement

**PROVED.** Let integers \(c>b\ge2\), \(0<z<1\), and bounded real sequences f,a indexed by \(h\ge0\) satisfy
\[
 |f(h+1)-zf(h)|,\quad |ca(h)-f(h)-a(bh+1)|\ \le K(h+1)\eta
\]
with both errors so bounded. Then for \(h_i=(b^i-1)/(b-1)\),
\[
 ca(0)=f(0)\sum_{i\ge0}c^{-i}z^{h_i}+O_{b,c,z}(K\eta).
\]

## Why it works

**CHECKED.** The first recursion gives error ≤ \(K h\eta/(1-z)\) after replacing f(h) by \(z^hf(0)\). Iterate the second at \(h_{i+1}=bh_i+1\). The tail after n steps is bounded by \(c^{1-n}\sup|a|\). The errors sum against \(\sum_i c^{-i}(h_i+1)<\infty\). The paper changes a power rank by restricting to a final image so that h steps become bh+1 original steps.

## Limits

At c=b the error majorant contributes order one per iterate. No uniform conclusion follows from this summation there. A common bound on errors at every h is required. The matrix presentation producing them is not part of this numerical lemma.

## Tried on

- Yang–Mills (2026-12-29) — ARGUED · Open as a test for a blocking recursion. First calculate error growth under physical length doubling. A volume loss growing as \(2^{4i}\) exactly consumes a discount \(16^{-i}\), hence fails this test without further cancellation.
