---
name: Rotation obstruction at a triple point
does: Rule out pointed three-arm principal graphs by one divisibility test after the norm test passes.
use_when: A tower acquires one new direction at a branch and very few at the next depth.
kind: rigidity
field: Subfactor theory
status: proved
checked: CHECKED by Codex on standard roots and by the phase calculation below. The lattice phase constraint is CITED.
source: https://github.com/formal-math-library/quantum-topology/blob/4934c65b02a1a91fbdcd7ddc4a69bfd1e335ccbf/wiki/papers/ade-subfactors-index-below-4.html §§3, 5–6, AC 3.15 using AC 3.11
found: 2026-12-28
---

## Statement

**CITED** §6 (AC 3.11), applied in **PROVED** Theorem B. Let \(N\subset M\) be type \(\mathrm{II}_1\) factors. Suppose the Jones index is \(4\cos^2(\pi/h)\) with integer \(h\ge3\). Suppose the principal graph (simple bimodules from the basic construction, edges recording multiplicities, rooted at the trivial bimodule) is a simple tripod with arm lengths \(p,q,1\) in edges, \(p,q\ge1\), rooted at the tip of the first arm. If \(p+3<h\), then
\[
h\mid (p+1)(p+2).
\]
The fork obstruction itself does not use hyperfiniteness.

## Why it works

**CITED**. Count dimensions in the relative commutants by based return walks. At the branch a one-dimensional excess over the Jones projection algebra carries a scalar rotation. The small next space constrains that scalar up to inversion. This adds a periodicity test invisible to the adjacency norm. The [background proof of AC 3.11](https://github.com/formal-math-library/quantum-topology/blob/4934c65b02a1a91fbdcd7ddc4a69bfd1e335ccbf/wiki/papers/ade-subfactors-index-below-4-background.html#B426ef536) identifies the phase up to inversion with \(z^{2(p+2)}\), \(z=e^{i\pi/h}\), by a capless vector and the next walk count. The tower side relation imposes \(\omega^{p+1}=1\).

**CHECKED**. For a phase \(\exp(\pm2\pi i(p+2)/h)\), imposing that its \((p+1)\)-st power is one gives exactly the displayed arithmetic. This calculation alone does not identify the phase. For the long-rooted \(D_n\), \(n\ge5\), substitute \(p=n-3,h=2(n-1)\) and cancel \(n-1\). This forces even \(n\). On the long-rooted \(E_7\), \(18\nmid20\), while \(E_6,E_8\) give equality of divisor and dividend.

## Limits

A necessary test only. Rerooting changes \(p\) and may change whether the third arm is a spare arm of length one. The other roots in the classification require additional arguments. Do not apply this rule at index four.

## Tried on

- **ARGUED · Yang–Mills (2026-12-28).** No direct use. A transfer spectrum need not supply a Jones tower or this excess dimension. The first multiplicity count would have to establish both.
