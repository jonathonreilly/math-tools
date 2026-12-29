---
name: Equivariant shuffling of separated windows
does: Approximate products of local frequencies without changing statistics along subgroup orbits.
use_when: A finite model consists of many copies of one regular orbit and observations may be coarsened.
kind: counting
field: Ergodic theory
status: proved
checked: CHECKED by Codex by coupling with independent draws and counting collisions
source: https://hexagonmath.org/2612.09563v1 pp. 9, 12 and 14–16, Proposition 4.4 and Lemmas 5.2, 7.1
found: 2026-12-28
---

## Statement

**PROVED** (finite form). Let \(V=G/N\) with \(N\) normal of finite index, \(H\le G\), and \(o=[G:HN]\). Choose \(y_1,\ldots,y_r\) with \(y_i^{-1}y_j\notin HN\) for \(i\ne j\), arbitrary subsets \(Y_i\subseteq V\), and \(0\le t\le1\). For a uniform permutation \(\sigma\) of \(V\) commuting with the left \(H\)-action put
\[
 F=|V|^{-1}\sum_v\prod_i 1_{Y_i}(\sigma(y_i^{-1}v)),\qquad
 p=\prod_i(|Y_i|/|V|).
\]
Then \(E(F-t)^2\le(p-t)^2+7r^2/o\). For multiple tests sum these bounds and divide by squared tolerance to bound the probability any test fails.

## Why it works

**CHECKED.** Each orbit is a copy of the regular \(H/(H\cap N)\)-set. Permute copies and choose independent right translations. A tuple in distinct orbits becomes uniform conditioned on distinct orbits. Removing that condition costs at most \(r^2/o\) for a single window and \(4r^2/o\) for a double window. Among pairs of basepoints at most \(r^2/o\) share any orbit across windows. Expanding the square costs \(4+1+2=7\).

For counting after coordinatewise coarsening choose one lift per distinct input image. If half the permutations work for every lift, there are at least half as many output images, since each permutation is invertible on images.

## Limits

No independence within one orbit. Fixed-window control need not survive exponentially many tests. I did not rederive the partition approximation or mean ergodic steps.

## Tried on

- **ARGUED** Yang–Mills (2026-12-28) — No direct estimate. Permuting whole parallel slices preserves their internal counts, but can change plaquette weights across every seam. Reject unless the actual action variation is controlled at order one.
