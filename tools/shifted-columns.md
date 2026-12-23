---
name: Checking and pruning shifts by column heights
does: Checks a shifted merger exactly and locates never-active gates using integer height tuples.
use_when: Boolean columns stay sorted and a whole comparison layer has a common row offset.
kind: computation-to-proof
field: Sorting networks
status: proved
checked: CHECKED the shift by hand and the 18-step height map in Lean 4.37.1 with kernel reduction.
source: https://hexagonmath.org/2612.05752v1 §§4–5, heights lemma, shift lemma and step table
found: 2026-12-22
---

## Statement

PROVED. Number wires in row-major order and columns from zero. For two sorted Boolean columns $i<j$ of lengths $m_i\in\{m_j,m_j+1\}$, let $x,y$ be their zero-prefix lengths. Compare every existing pair $(r+q,i),(r,j)$ with integer $q\ge0$, sending the smaller bit to the earlier wire. The columns remain sorted. For $q>0$ the new heights are $(\min(x,y+q),\max(y,x-q))$, with exchanges precisely for $y\le r<x-q$. For $q=0$ they are $(\max(x,y),\min(x,y))$, exchanging for $x\le r<y$.

## Why it works

CHECKED. The exchanging rows move a suffix of one zero prefix directly onto the other prefix. The length condition prevents clipping. Propagate every reachable tuple and take the union of its exchange intervals per step. Gates outside the union are identities on reachable inputs. Remove them inductively and reschedule while preserving each wire's order.

For columns of lengths $(13,12,12,12)$ after row and column sorts the initial heights are all $13\ge a\ge b\ge c\ge d\ge0$ with $b\le12$. Filling these prefixes realizes each tuple. With $z=a+b+c+d$ the target is $\lfloor(z+3-i)/4\rfloor$ in column $i$. [Local Lean proof](../work/ColumnCheck.lean) checks the paper's 18 logical shifts on this entire domain, grouped by $a$. [Kernel output](../work/column-final.log) reports propext, Classical.choice and Quot.sound for allHeights.

## Limits

ARGUED. This formal check covers the logical height map. The hand equivalence to bit exchanges, printed gate pruning, depth schedule, prefixes and other widths are outside the Lean theorem. Missing a reachable tuple invalidates pruning.

## Tried on

- Yang–Mills (2026-12-22). ARGUED. No direct use. Test any proposed count projection on two equal-count shapes with different next transitions. A difference precludes exact propagation.
- Minimum sorting depth (2026-12-22). CHECKED for the indicated merge map only. A depth claim still needs the per-wire schedule check.
