---
name: Locked bins and word shuffles
does: Encode an exact grouping constraint by opening and closing an exact number of independent bins per time window.
use_when: A geometric reduction admits pieces in unintended orders and a local counting proof is preferable to motion enumeration.
kind: construction
field: Complexity of packing puzzles
status: proved
checked: CHECKED by Codex — proved the word equivalence in both directions and checked the role of the no-clear prefix.
source: https://hexagonmath.org/2612.05726v1 — §§3–6, especially exact fill, bucket word and windows
found: 2026-12-22
---

## Statement

PROVED (word part of the reduction). For $3s$ positive integer demands $a_i$ and target $T$ the word $(J^3 O^T L^3)^s T_{\rm end}^{6s}$ is a shuffle, preserving the order of each word, of the $3s$ words $J O^{a_i} L T_{\rm end}^2$ if and only if the demands partition into triples summing to $T$. Letters are distinct and $T_{\rm end}$ denotes one terminal symbol. The same argument works with $k$ openings and $k$ closings for groups of $k$.

## Why it works

CHECKED. At a window boundary no bin is open, initially by definition. Three opening letters select distinct bins. Only they can consume fillers. All three must close, so they consume exactly their demands. Induction gives the partition. Conversely fill each chosen triple in full in its window and append all terminal letters.

To realize this combinatorially, reserve an inaccessible hole in each clearable layer until a special later key arrives. Total prefix area then forces exact fill of separated bins. In the paper a channel whose full-width filling disconnects the part behind it enforces order. A shape that would deviate needs a second scarce closer, while the ends require one per bin.

## Limits

The geometric implication requires that moves cannot jump between vacant components and that all earlier holes really stay inaccessible. The word argument alone gives no legal move sequence. I did not replay the six-column movement checks.

## Tried on

- Yang–Mills (2026-12-22) · ARGUED. No use seen in Yang–Mills. This targets reductions for width-constrained reconfiguration and packing.
