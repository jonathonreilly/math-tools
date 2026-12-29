---
name: Packing affine cycle types under a length budget
does: Bound the number of distinct period factors and the degree of an lcm majorant by summing control costs.
use_when: Isolated cycle weights are affine in one parameter and many cycles repeat the same pair.
kind: counting
field: Automata theory
status: proved
checked: CHECKED by Codex by integrating over unit squares and translating the positive-slope squares.
source: https://arxiv.org/abs/2612.39773 Theorem 8 and Appendix B p. 23, counting factors
found: 2026-12-26
---

## Statement

PROVED. Let \(M\ge1\) be integral. For distinct integer pairs \((a,b)\) with \(a\ge0\), \(b>0\) if \(a=0\), assume total cost \(\sum (2a+\lceil |b|/M\rceil)\le N\). If there are \(q\) pairs and \(z\) of positive slope \(a\), put \(F(t)=\tfrac{2t}{3}\sqrt{2t/M}\). Then
\[
 \max(q,F(q),3z-1,z+F(z))\le N.
\]
For integer \(k\ge1\) the lcm of the nonzero \(|ak+b|\) is bounded by \((NM)^q(1+k)^z\) for \(N\ge1\).

## Why it works

CHECKED. With \(v=\lceil|b|/M\rceil\), assign a unit square with lower left corner \((2a,v-1)\) if \(b>0\), otherwise \((2a-1,v)\). Parity distinguishes sign classes. Multiplicity is at most \(M\), including \(v=0\). The integral of \(x+y\) on each is its cost. At density cap \(M\) the cheapest area fills \(x+y\le\sqrt{2q/M}\) in the first quadrant, giving \(F(q)\). Positive-slope squares can move left one unit, saving \(z\). Only \((1,0)\) can have positive slope at cost two. Bound the lcm by the product after deduplication.

## Limits

An assigned disjoint resource budget is required. Counting overlapping graph cycles against the same controls is invalid. The reduction to such cycles and the matching automata constructions were not audited.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED · No evident use for Wilson multiplicities, where repeats must be counted.
