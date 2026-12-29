---
name: Simultaneous decoupling of block representatives
does: Choose one pre-exposure round controlling each variable’s largest mutual information with representatives of other blocks.
use_when: A sum over all representative pairs would erase the entropy gain and fresh indices must themselves be controlled.
kind: concentration
field: Entropy methods
status: proved
checked: Codex derived the bound from total correlation with the finite absorption factor.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Sharp-Logarithmic-Exponents-for-Fixed-Off-Diagonal-Ramsey-Numbers-September-24-2026/paper.pdf (§5, representative exposure) https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Sharp-Logarithmic-Exponents-for-Fixed-Off-Diagonal-Ramsey-Numbers-September-24-2026/build/sections/04-marking.tex#L241-L348
found: 2026-12-28
---

## Statement

PROVED, written with explicit finite factors. Let \(F_i\) be finite variables with given initial information. The initial expected total correlation (sum of conditional marginal entropies minus joint conditional entropy) is at most \(B\). In each of \(T\ge1\) rounds choose one uniform unused index independently in each of several disjoint blocks, then reveal their values. Given the past, index draws are independent of hidden data. Each block has at least \(m\ge2\) unused indices before every draw. Extra indices can remain unselected.

For current unused set \(U\), fresh indices \(E\) and pre-round history \(h\), let \(M_i\) be the maximum of \(I_h(F_i;F_j)\) over \(j\in E\) outside \(i\)'s own block, empty maximum zero. Some deterministic round satisfies both
\[
 \mathbb E\sum_{i\in U}M_i\le B/[T(1-1/m)],\qquad
 \mathbb E\sum_{i\in E}M_i\le B/[T(m-1)].
\]
If each variable always has entropy at most \(J\) and initially \(\mathbb E[|U|J-H_h(F_U)]\le B\), the corresponding bounds for deficits \(J-H_h(F_i)\) are \(B,B/m\) at that same round.

## Why it works

CHECKED. The expected drop in total correlation given \(h,E\) equals
\(\mathrm{TC}_h(F_E)+\sum_{i\notin E,\,i\in U} I_h(F_i;F_E)\).
This pays every unchosen maximum. Each chosen index has selection probability at most \(1/m\) independent of its own maximum because that maximum excludes its block. Thus at most \(1/m\) of the expected total was omitted. Absorb and telescope, choosing the round by expectations alone. The expected deficit potential drops by \(|E|J-H_h(F_E)\ge0\).

## Limits

The maximum uses the fixed conditional law before any fresh values. Including the own draw can charge self-information. Conditioning afterward on a rare successful subtree can bias the whole comparison. No independent verification of the full decoder iteration.

## Tried on

- Yang–Mills (2026-12-28) — ARGUED, untested. Try finite gauge-invariant labels in separated blocks with a shared coarse conditioning. First bound total correlation per retained physical block. Reject a normalization that charges all ultraviolet boundary links, or if the slow mode is measurable from the revealed history itself.
- Off-diagonal Ramsey numbers (2026-12-28) — PROVED use. The exposure round makes many conditional endpoint supports nearly independent while controlling even the selected representatives before their values are seen.
