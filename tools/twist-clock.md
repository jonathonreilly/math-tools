---
name: Calibrating a twisted transfer at two lengths
does: Eliminate an unknown normalization to control the entire excited trace at longer times.
use_when: A defect changes a Perron root after rotation, but the original orientation compares two short lengths.
kind: decay-and-gaps
field: Ising transfer matrices
status: proved
checked: CHECKED by Codex by dividing the two estimates and bounding the residual power sum
source: https://hexagonmath.org/2612.07019v1 §2, twisting one cycle
found: 2026-12-26
---

## Statement

PROVED. Let \(A(s)=1+\sum_i x_i^s\) with \(0\le x_i\le1\), \(L>0\), \(A(L)<\infty\). Suppose \(a>0,\ 0\le\delta<1\) and \(|a^sA(s)-1|\le\delta\) at \(s=L,2L\). Then
\[
 (1-\delta)/(1+\delta)\le a^L\le1+\delta,\qquad
 A(s)-1\le\left[\frac{3\delta+\delta^2}{1-\delta}\right]^{s/L}\quad(s\ge L).
\]

## Why it works

CHECKED. The ratio of the two observations is \(a^L A(2L)/A(L)\le a^L\). This gives the lower bound. Divide the first observation by that bound and subtract the vacuum. Finally \(\sum_i(x_i^L)^p\le(\sum_i x_i^L)^p\) for \(p=s/L\ge1\). In the paper a temporal spin flip becomes a spatial seam under rotation. The rotated transfer is still a positive diagonal congruence of the positive inter-row matrix. The unknown \(a\) is the relative leading eigenvalue in matched time units.

## Limits

ARGUED. One length allows any \(A(L)\) by rescaling. The residual estimate decays only if the bracket is below one. It requires positive powers after rotating, even if signed traces are used before rotation. I did not verify the quoted untwisted input or the scattering theorem.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED. Worth testing for neutral-sector comparisons. Rotate a center twist and check positivity and both short-length ratios at the same coupling. Reject if either comparison already needs small full-trace excitation. The paper uses that information for Ising. This gives no independent entrance as it stands.
