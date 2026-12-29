---
name: Counting projection loss by consecutive fibre pairs
does: Force an odd projected cardinality by arranging one surviving interval type modulo two.
use_when: Counting all colliding pairs gives the wrong parity in fibres of size three or more.
kind: counting
field: Discrete geometry
status: proved
checked: CHECKED the identity and rotating support argument by hand. The separate planar classification and Lean files were not replayed.
source: https://github.com/lfalive/math-papers/blob/25dc1ff66065e4825174b8f8cdf7b82e1fd06e08/paper/odd-projections/paper.pdf §§8–9, (10), Lemma 9, pp. 11–12
found: 2026-12-28
---

## Statement

PROVED. For finite nonempty $A,K\subset\mathbb R$, give each $k<l$ in $K$ the record $d=l-k,\ T=(K\cap(k,l))-k$ with multiplicity $m(d,T)$. For all real $r$,
\[
|A||K|-|A+rK|=\sum_{d,T}m(d,T)\#\{x\in A:x-rd\in A,\ x-rt\notin A\ (t\in T)\}.
\]
For any finite nonempty planar $P$, a nonzero scalar projection of $P\times K$ has odd image size if some $0<c<d$ has every shorter record even, $m(d,\varnothing)$ odd, and $c$ in every nonempty $T$ of odd multiplicity at $d$. In particular it suffices that all consecutive gaps lie in $[s,2s]$ for some $s>0$.

## Why it works

CHECKED. Order a fibre by height. Its loss is exactly its number of adjacent pairs. For the projection rotate a unit direction through a half circle. A fixed initially minimizing point ends maximizing. By continuity at some direction its projection is $U-(c/d)(U-L)$ between the current extremes of $A$, the projected base. Odd $|A|$ suffices immediately. Otherwise set $r=(U-L)/d>0$. Longer records cannot contribute, and at length $d$ only $x=U$ works, killed by any record containing $c$. For the gap corollary odd $|K|$ is immediate. Otherwise choose the shortest consecutive length of odd multiplicity. A nonempty intervening record up to that length requires exactly two gaps of length $s$, so choose $c=d/2$.

## Limits

ARGUED. The identity uses distinct points, with duplicate base projections identified first. The rotation needs a planar base and the corollary needs equal layers.

## Tried on

- Yang–Mills (2026-12-28). ARGUED · No direct use. Signed multiplicities in Wilson expansions are not projection cardinalities.
- Seoane-Sepúlveda’s odd projection question (2026-12-28) · PROVED for these stacks. Unequal layers can destroy cancellation between repeated records.
