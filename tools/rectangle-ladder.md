---
name: Orientation recovery from overlapping spectral rectangles
does: Recover a spacing ladder after up to twice its size minus three erasures in a companion spectrum.
use_when: Additive rectangles survive in one full list and a second partial list can break the reversal symmetry.
kind: rigidity
field: Inverse spectral problems
status: proved
checked: Path reconstruction, pigeonhole threshold and rotated-word shapes by Codex (hand check)
source: https://hexagonmath.org/2612.09511v1 §4, rectangle and one-complete-list loss theorems
found: 2026-12-29
---

## Statement

PROVED. For $n\ge3$ let $e_1<\cdots<e_n$ and observe multisets of $u_j-e_i$ ($1\le j\le n$) and $v_j-e_i$ ($0\le j\le n+1$), both for $1\le i\le n$, $|i-j|\le1$. Assume the original complete lists are separated, meaning equal absolute pair differences between lists must use a common upper index within each list. Keep one list complete with strictly increasing core upper energies $w_1,\ldots,w_n$ in every realization. Require its entries distinct and its only four-element equal pair sums to come from the $n-1$ consecutive two-by-two squares. Then deleting at most $2n-3$ arbitrary occurrences from the other list still determines $e$ up to translation among such ordered realizations.

## Why it works

CHECKED. The four entries in each square must occur in any candidate, since the same number of squares is forced. Their intersection graph is a path. In either orientation the intersections give the interior diagonal values $z_i=w_i-e_i$. The endpoints use the remaining middle value in the respective square. If $l_i$ is its minimum, $z_i-l_i=e_{i+1}-e_i$. The opposite orientation gives the reversed upper gaps because $z_{i+1}-l_i=w_{i+1}-w_i$.

The damaged list has at least $n+1$ survivors for $n$ labels or $n+3$ for $n+2$ labels. A proposed reversed solution puts two survivors in one block. Their distance is then a difference of two core $w$ values one or two places apart. Those upper labels share a lower index in the intact list, violating original separation.

## Limits

PROVED obstruction. With one erasure in **each** list and $n\ge4$, start with distinct positive gaps $(a_1,\ldots,a_m)$, $m=n-1$. Erase the highest line in the first triple on both sides. Rotating the word to $(a_2,\ldots,a_m,a_1)$ and erasing the lowest in the last triple gives the same intact pairs and doubles of lengths $a_1,a_2,a_m$. CHECKED these shapes. The source arranges upper-level order by small generic shifts of their maxima. I did not verify all sharpness or experimental cases.

## Tried on

- Yang–Mills (2026-12-29), ARGUED. No direct use seen. A banded selection rule with exactly one complete transition list is absent.
