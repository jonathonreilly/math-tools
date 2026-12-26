---
name: Canceling two terminal masses by recoverable outer cuts
does: Normalize a rare two-end event without a separate estimate of either endpoint partition sum.
use_when: A bad path can be split at an extremum while an ordinary path can be recognized by its two outermost renewal cuts.
kind: comparison
field: Random paths and statistical mechanics
status: proved
checked: Codex checked the recovery rule, cancellation and height-window optimization. The joint avoidance and reserved-increment estimate is an input from the paper.
source: 237.10 two-end input and recoverable denominator https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Renewal-and-changes-of-law-for-critical-honeycomb-walks-September-26-2026/build/sections/thermal.tex#L29-L157
found: 2026-12-22
---

## Statement

**PROVED** For oriented planar honeycomb walks modulo translation, both starting vertex types, weight \(z=(2+\sqrt2)^{-1/2}e^{-1/N}\) per vertex, let \(Z\) be total mass, \(V\) absolute vertical displacement in bands, and \(L\) vertex count. Let \(q=1-\mathbb E e^{-L(I)/N}\) under the critical irreducible bridge law (probability \((2+\sqrt2)^{-L(I)/2}\) per irreducible \(I\)). Let \(U\) be the mass from a bottom port to any vertex strictly above its row, staying above it, with no positive row boundary crossed exactly once. Then
\[
 Z\ge(q^{-1}-1)U^2,\qquad
 Z\{L\le N^2,V\le r\}\le C_\epsilon N^\epsilon (1+r)^{3/4}U^2
\]
for each \(\epsilon>0,\ 1\le r\le N^2\), all large \(N\). Thus that probability is \(O_\epsilon(N^\epsilon q(1+r)^{3/4})\). With \(q=N^{-9/16+o(1)}\) it tends to zero at \(r=N^{3/4-\delta}\) for fixed \(0<\delta<3/4\).

## Why it works

**CHECKED** For the denominator take any nonempty list of irreducibles, with a reversed terminal end below it and a terminal end above. The first and last once-crossed lines recover the joints, fixing translation. The list sums to \(\sum_{k\ge1}(1-q)^k\). For the numerator split at a minimum, converting the two arms into neighboring launches by bounded local changes. Remove and freeze the two terminal remainders up to translation. Their endpoint heights shift the permitted height interval but do not change its width.

**PROVED** The technical input is a joint estimate for disjoint bridges in dyadic height and piece-count bins \(H_i,k_i\). Set \(K_i=H_i^{3/4},\ a_i=\min(k_i,K_i),\ M=\max a_i\). The bound up to \(N^{o(1)}\) is
\[
 \frac{a_1^2a_2^2}{K_1K_2\min a_i}
 \min(1,(1+r)M^{-4/3}).
\]
Reserve a group of increments on the maximizing side, unused for avoidance and the height-tail test. Its height alone must land in the shifted interval. Its horizontal displacement remains free. **CHECKED** The first factor is at most \(M\). Split at \(M=(1+r)^{3/4}\) and absorb the logarithmic number of bins. A one-arm term uses \(\sum_{h\lesssim1+r}B_h\lesssim(1+r)^{3/4}\) and \(U\ge z\). Restoring the same \(U^2\) cancels it exactly in the bound.

## Limits

An injection of one arm is insufficient if the numerator pays two terminal masses. The argument is thermal. Conditioning on an exact length couples both ends to the middle. To remove the large-length truncation one also needs an absolute count bound.

## Tried on

- Yang–Mills (2026-12-22) — ARGUED, untested. A useful version would retain the same unknown boundary factors in both a defect numerator and a recoverable lower bound on the denominator. Check whether a cut really resets the boundary state and whether selecting the first and last such cut loses area-dependent entropy. Ordinary Wilson evolution has no identified regeneration cut.
