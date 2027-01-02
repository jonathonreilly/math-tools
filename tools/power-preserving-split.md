---
name: Power-preserving interpolation by an exact convolution
does: Deduce arbitrary positive moments from square estimates with the same total formal exponent.
use_when: Rounding the desired power to an integer destroys cancellation between factors.
kind: bound
field: Analytic number theory
status: proved
checked: Codex checked the two exponent identities and closure of the supremum for a bounded simplified family.
source: https://hexagonmath.org/2612.09436v1 heights.tex lines 29–134, with prime.tex and moment.tex for the conditional inputs
found: 2026-12-29
---

## Statement

**PROVED.** The following uniform version of the paper's recursion isolates its algebra. Fix r>0, \(s=r/2\), a bounded complex random variable D and uniformly bounded auxiliary variables \(B_a(v)\) for the real powers used below, on the same probability space. Assume joint measurability in the sample and the integration variable v for each power. For \(\delta=0,1\) assume finite complex measures of total variation ≤L such that
\[
 D^\delta=\int B_{\delta-d}(v)B_d(v)\,d\mu_\delta(v)
\]
for all needed d, with \(D^0=1\). Assume \(\mathbb E|B_b(w)^2 B_{\delta-d}(v)|^2\le A\) uniformly whenever \(0\le x<2,\ b=s-x/2,\ \delta=\lfloor x\rfloor,\ d=s-x+\delta\). With \(m=\lfloor r\rfloor,\ b_0=m-s\), assume also \(\mathbb E|D^{m-1}B_{1-b_0}(v)|^2\le A\) if m≥1, or \(\mathbb E|B_{-b_0}(v)|^2\le A\) if m=0. Then \(\mathbb E|D|^r\le L^2 A\).

## Why it works

**CHECKED.** Let K be the supremum of \(\mathbb E|D|^x|B_b(w)|^2\) over the indicated x,w. Split out \(D^\delta\) under absolute values, putting both old B factors in one Cauchy–Schwarz factor. Its total power is \(2b+\delta-d=s\). The other expectation has \(x'=2(x-\delta)\), \(d=s-x'/2\). Thus \(K\le L\sqrt{AK}\). Starting at r, split one copy of D (the constant one if m=0) with d equal to \(b_0\). The same bound applies since \(m-b_0=s\).

## Limits

For multiplicative series the split follows by Fourier inversion in additive log size, with a common smooth cutoff equal to one through the target support. Opposite formal powers must exist. The original uses polynomial shift weights and rapid tail decay. Its prime block estimates depend on zero hypotheses, not verified here.

## Tried on

- Yang–Mills (2026-12-29) — ARGUED · No current use. Fractional formal inverse powers with uniform square bounds for the two boxes would be an additional nontrivial input.
- Möbius cancellation in short intervals (2026-12-29) — ARGUED · To remove the RH input one needs a substitute for the block majorant, not a different interpolation exponent.
