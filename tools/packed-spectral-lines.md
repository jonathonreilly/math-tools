---
name: Survival of local spectral lines by patch replacement
does: Force every locally isolable transition into every weak bulk limit at fixed temperature.
use_when: Finite static labels can disconnect a region and the response is additive for separated factors.
kind: local-to-global
field: Quantum statistical mechanics
status: proved
checked: CHECKED by Codex · checked the cost of replacement, sequential removal and both weak-limit directions
source: https://hexagonmath.org/2612.09608v1 · Isolated Finite Regions, patch replacement, packed line bound and optical no-go theorem
found: 2026-12-29
---

## Statement

PROVED (sufficient hypotheses extracted). On an \(n\times n\) square take all arrays of a finite nonempty alphabet \(A\) with weights proportional to \(\mathrm{Tr}\,e^{-\beta H_\tau}\), \(\beta>0\). Matrices act on a common finite space. Changing a square of side \(b\) costs at most \(2b^2r^2\) in Hamiltonian norm. Let the bulk measure be the average nonnegative spectral response divided by \(n^2\). Suppose prescribing one word in any such square isolates a response of mass \(w>0\) at \(x>0\). Precisely, zeroing its active profile subtracts that mass for every outside profile that still leaves the patch active, and the remaining response stays nonnegative. Then for every \(n\ge b\), and in every weak limit, the mass at \(x\) is at least
\[
 \frac{w}{4b^2 |A|^{b^2}\exp(2\beta b^2r^2)}.
\]

## Why it works

CHECKED. Overwrite the square. Each image has at most \(|A|^{b^2}\) preimages and eigenvalue comparison bounds their weight ratios. Pack \(\lfloor n/b\rfloor^2\) disjoint squares. Remove successful patches successively in the same configuration, then average. No event independence needed. A singleton is closed, so the lower bound survives. If every finite positive line can be isolated, weak limits have positive-frequency support equal to the relative closure of those lines, using the open-set inequality off the closure.

## Limits

There can still be a continuous part. The paper separately dominates its dimer spectra by a summable mixture of finite fragments up to vanishing error. I did not verify the cold Majorana form factors. Approximate isolation need not preserve atoms.

## Tried on

- Yang–Mills (2026-12-29) · ARGUED · Failed as a uniform Wilson argument. Pinning an exact continuous label has zero Haar probability and even the finite cost above decays with inverse temperature. This diagnostic concerns response atoms, not a vacuum gap.
