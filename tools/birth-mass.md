---
name: Bounding new mass by a contracting row moment
does: Pay for labels entering a growing table by sorting their lift indices separately from their weights.
use_when: State labels change with resolution, old masses only decrease and some new labels have large multiplicity.
kind: multiscale
field: Discrete dynamics
status: proved
checked: CHECKED by Codex by deriving the spacing and layer-cake bounds and recomputing the moment ratio
source: https://hexagonmath.org/2612.09500v1 §§2.5–3.3 pp. 8–11, Lemmas 2.5, 3.1, 3.3 and Theorem 3.4
found: 2026-12-29
---

## Statement

PROVED for Collatz records. CHECKED abstract upper bound. At level n use \(3^n\) rows with nonnegative jumps b. Each nonzero child has a unique parent and a distinct index \(a\ge1\) within that parent. Its jump is \(2^{-a}W_a\), with \(3b_{\rm parent}\ge W_1\ge W_2\ge\cdots\ge0\), zero for absent children. For a given parent each new child has a positive integer lift j with \(v_2(c+dj)=a-1\) for common integers c,d with d odd. Its entering mass is at most \(W_a/(2\cdot3^{n+1}j)\). All entering masses are accounted for this way. Set \(D_n=(3^{-n}\sum b^{3/2})^{2/3}\) and let B denote total entering mass. Then
\[
 B_{n+1}\le(227/200)D_{n+1},\qquad
 D_{n+1}\le qD_n,\qquad q=\left(\frac{\sqrt3}{2\sqrt2-1}\right)^{2/3}<1.
\]
If a nonnegative finite-mass array on a common countable label set can grow only by these births and surviving masses never increase, the total future entering mass is at most \((227/200)qD_n/(1-q)\) and the array converges in \(\ell^1\).

## Why it works

Sort any k new lifts increasingly. Among the first i at least two valuations are \(\ge i-2\) for \(i\ge2\). Their difference is divisible by \(2^{i-2}\), so \(j_i\ge1+2^{i-2}\). Consequently \(\sum_{i\le k}1/j_i\le(227/100)(1-2^{-k})\): bound the infinite series by \(1+1/2+1/3+1/5+1/9+1/8\), subtract the tail at least \((8/3)2^{-k}\) for \(k\ge2\), and check k=1 directly. Each superlevel set of W is a prefix of length l and has at most l new lifts. Integrating gives \(\sum_{\rm new}W_a/j_a\le(227/100)\sum 2^{-a}W_a\). Average and use Hölder. The normalized sum of child jumps to power 3/2 contracts by \(\frac13\sum (3/2^a)^{3/2}\). Total losses never exceed initial mass plus births.

## Limits

Distinct child indices and monotone weights do different jobs. The paper gets the latter by transporting a competing last division between congruent rows. It obtains a stronger factor using empty rows. I did not check the identification of every limiting component.

## Tried on

- Yang–Mills (2026-12-29) — ARGUED. Untested. To handle new representation labels at each scale, first bound the sum of the 3/2 powers of their relative weights including all multiplicities, normalized by the growth in parent count. A ratio at least one or recurrent growth of old masses kills this mechanism. No analogue of the lift spacing is known here.
